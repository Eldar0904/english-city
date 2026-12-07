import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { createDemoBackend, type ClassSubmission } from "../lib/demoBackend";
import { SendError, sendToTeacher } from "../lib/telegram";

describe("class mode (no sign-in)", () => {
  beforeEach(() => localStorage.clear());

  it("gives every visitor a student and opens every published lesson", async () => {
    const api = createDemoBackend({ classMode: true });
    const userId = await api.currentUserId();
    expect(userId).toBeTruthy();
    expect((await api.getProfile(userId!)).role).toBe("student");

    const course = await api.getCourse("everyday-english-b1");
    for (const lesson of course!.lessons) expect((await api.getLesson(lesson.id))!.materials).not.toBeNull();

    // The same browser keeps the same student.
    expect(await createDemoBackend({ classMode: true }).currentUserId()).toBe(userId);
  });

  it("sends writing to the teacher with the student's name before saving it", async () => {
    const sent: ClassSubmission[] = [];
    const api = createDemoBackend({ classMode: true, onSubmit: async (s) => void sent.push(s) });
    const userId = (await api.currentUserId())!;
    await api.updateProfile(userId, { full_name: "Aigerim S.", phone: "" });

    const courses = await api.listCourses();
    let task;
    for (const summary of courses) {
      const course = await api.getCourse(summary.slug);
      for (const lesson of course!.lessons) {
        task = (await api.getLesson(lesson.id))!.tasks.find((item) => item.kind === "writing");
        if (task) break;
      }
      if (task) break;
    }
    expect(task).toBeDefined();
    await api.submitTask(userId, { task: task!, answer: { text: "I didn't go to Paris." }, auto_score: null });

    expect(sent).toHaveLength(1);
    expect(sent[0]).toMatchObject({ student: "Aigerim S.", text: "I didn't go to Paris.", recordings: [] });
    expect(sent[0].lesson).not.toBe("");
    expect((await api.getProgress(userId)).submissions.some((s) => s.task_id === task!.id)).toBe(true);
  });

  it("does not save the work when sending fails", async () => {
    const api = createDemoBackend({
      classMode: true,
      onSubmit: async () => {
        throw new SendError("network");
      },
    });
    const userId = (await api.currentUserId())!;
    const course = await api.getCourse("everyday-english-b1");
    const { tasks } = (await api.getLesson(course!.lessons[0].id))!;
    const task = tasks[0];
    await expect(api.submitTask(userId, { task, answer: { text: "Hello" }, auto_score: null })).rejects.toBeInstanceOf(SendError);
    expect((await api.getProgress(userId)).submissions).toHaveLength(0);
  });
});

describe("sending to Telegram (browser side)", () => {
  afterEach(() => vi.unstubAllGlobals());

  it("maps server answers to messages for the student", async () => {
    const submission: ClassSubmission = { student: "A", course: "C", lesson: "L", task: "T", text: "Hi", recordings: [] };
    for (const [status, code] of [
      [503, "not-configured"],
      [413, "too-large"],
      [500, "failed"],
    ] as const) {
      vi.stubGlobal("fetch", vi.fn(async () => new Response("{}", { status })));
      await expect(sendToTeacher(submission)).rejects.toMatchObject({ code });
    }
    vi.stubGlobal("fetch", vi.fn(async () => Promise.reject(new TypeError("offline"))));
    await expect(sendToTeacher(submission)).rejects.toMatchObject({ code: "network" });

    const fetchMock = vi.fn(async (_url: string, _init?: { body?: unknown }) => new Response("{}", { status: 200 }));
    vi.stubGlobal("fetch", fetchMock);
    await sendToTeacher({ ...submission, recordings: [{ phrase: "I went home.", score: 80, audio: new Blob(["x"], { type: "audio/webm" }) }] });
    const body = fetchMock.mock.calls[0][1]!.body as FormData;
    expect(body.get("student")).toBe("A");
    expect(body.getAll("label")).toEqual(["1. I went home. (80%)"]);
    expect((body.get("audio") as File).name).toBe("recording-1.webm");
  });
});
