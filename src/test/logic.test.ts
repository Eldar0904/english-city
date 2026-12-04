import { beforeEach, describe, expect, it } from "vitest";
import { createDemoBackend, DEMO_STUDENT_ID } from "../lib/demoBackend";
import { comparePhrase, words } from "../lib/speech";
import { lessonLock } from "../lib/unlock";
import { parseYouTube } from "../lib/youtube";
import { tryEveryTask } from "./tryTasks";

describe("pronunciation check", () => {
  it("expands contractions and digits", () => {
    expect(words("I'm from Almaty, 30 days!")).toEqual(["i", "am", "from", "almaty", "thirty", "days"]);
  });

  it("marks the words that were not heard", () => {
    const { marks, score } = comparePhrase("I think three is enough.", "I think tree is enough");
    expect(marks.map((m) => m.ok)).toEqual([true, true, false, true, true]);
    expect(score).toBe(80);
  });

  it("accepts a contraction heard as two words", () => {
    expect(comparePhrase("I'm from Almaty.", "I am from Almaty").score).toBe(100);
  });
});

describe("YouTube links", () => {
  it.each([
    ["https://www.youtube.com/watch?v=UNP03fDSj1U", "UNP03fDSj1U", 0],
    ["https://youtu.be/UNP03fDSj1U?t=63", "UNP03fDSj1U", 63],
    ["youtube.com/shorts/UNP03fDSj1U", "UNP03fDSj1U", 0],
    ["https://www.youtube.com/embed/UNP03fDSj1U?start=1m5s", "UNP03fDSj1U", 65],
  ])("parses %s", (url, id, start) => {
    expect(parseYouTube(url)).toEqual({ id, start });
  });

  it("rejects other links", () => {
    expect(parseYouTube("https://vimeo.com/123")).toBeNull();
  });
});

describe("subscription flow (demo store)", () => {
  beforeEach(() => localStorage.clear());

  it("locks paid lessons until the admin approves the Kaspi payment", async () => {
    const api = createDemoBackend();
    await api.demoSignIn("student");
    const course = await api.getCourse("everyday-english-b1");
    const [free, paid] = course!.lessons;
    expect((await api.getLesson(free.id))!.materials).not.toBeNull();
    expect((await api.getLesson(paid.id))!.materials).toBeNull();

    const [plan] = await api.listPlans();
    await api.createPaymentRequest({ plan_id: plan.id, payer_name: "Аружан С.", payer_phone: "+7 701 111 22 33" });
    expect(await api.getAccessUntil(DEMO_STUDENT_ID)).toBeNull();

    await api.demoSignIn("admin");
    const pending = await api.listPayments("pending");
    const mine = pending.find((p) => p.student_id === DEMO_STUDENT_ID && p.plan_id === plan.id)!;
    expect(mine.amount).toBe(plan.price);
    await api.approvePayment(mine.id);
    // The seeded 3-month request is approved too: terms stack.
    await api.approvePayment(pending.find((p) => p.id !== mine.id)!.id);

    const until = new Date((await api.getAccessUntil(DEMO_STUDENT_ID))!).getTime();
    const expected = Date.now() + (plan.days + 90) * 86_400_000;
    expect(Math.abs(until - expected)).toBeLessThan(60_000);

    // Paying unlocks the course, but lessons still open in order.
    await api.demoSignIn("student");
    expect((await api.getLesson(paid.id))!.materials).toBeNull();
    await tryEveryTask(api, DEMO_STUDENT_ID, free.id);
    expect((await api.getLesson(paid.id))!.materials).not.toBeNull();
  });
});

describe("lesson order and quiz answers (demo store)", () => {
  beforeEach(() => localStorage.clear());

  const firstQuizLesson = async (api: ReturnType<typeof createDemoBackend>) => {
    const { lessons } = (await api.getCourse("elementary-a2"))!;
    return { lessons, view: (await api.getLesson(lessons[0].id))! };
  };

  it("never sends quiz answers to students, but shows them to admins", async () => {
    const api = createDemoBackend();
    await api.demoSignIn("student");
    const { view } = await firstQuizLesson(api);
    const quiz = view.tasks.find((task) => task.kind === "quiz")!;
    expect(quiz.data.questions!.length).toBeGreaterThan(0);
    for (const question of quiz.data.questions!) {
      expect(Object.keys(question).sort()).toEqual(["options", "question"]);
    }
    await api.demoSignIn("admin");
    const edit = (await api.getLessonForEdit(view.lesson.id))!;
    const full = edit.tasks.find((task) => task.id === quiz.id)!;
    expect(full.data.questions!.every((question) => typeof question.correct === "number")).toBe(true);
  });

  it("grades a quiz on the server, keeps the best score and returns the key", async () => {
    const api = createDemoBackend();
    await api.demoSignIn("student");
    const { view } = await firstQuizLesson(api);
    const quiz = view.tasks.find((task) => task.kind === "quiz")!;
    const count = quiz.data.questions!.length;
    await expect(api.checkQuiz(quiz.id, [0])).rejects.toThrow("Answer every question");

    const wrong = await api.checkQuiz(quiz.id, Array(count).fill(99));
    expect(wrong).toMatchObject({ score: 0, total: count });
    const right = await api.checkQuiz(quiz.id, wrong.key.map((answer) => answer.correct));
    expect(right.score).toBe(count);
    await api.checkQuiz(quiz.id, Array(count).fill(99));
    const saved = (await api.getProgress(DEMO_STUDENT_ID)).results.find((result) => result.task_id === quiz.id);
    expect(saved).toMatchObject({ score: count, total: count });
    await expect(api.saveTaskResult(DEMO_STUDENT_ID, quiz.id, count, count)).rejects.toThrow();
  });

  it("opens the next lesson once every task is tried, with any quiz score", async () => {
    const api = createDemoBackend();
    await api.demoSignIn("admin");
    await api.grantAccess(DEMO_STUDENT_ID, 30, "test");
    await api.demoSignIn("student");
    const { lessons, view } = await firstQuizLesson(api);
    const [first, second, third] = lessons;
    expect((await api.getLesson(second.id))!.materials).toBeNull();
    await expect(api.completeLesson(DEMO_STUDENT_ID, first.id)).rejects.toThrow();

    // One task short: still locked.
    const [skipped, ...rest] = view.tasks;
    for (const task of rest) {
      if (task.kind === "quiz") await api.checkQuiz(task.id, (task.data.questions ?? []).map(() => 99));
      else if (task.kind === "vocabulary") await api.saveTaskResult(DEMO_STUDENT_ID, task.id, 1, 1);
      else await api.submitTask(DEMO_STUDENT_ID, { task, answer: { text: "x" }, auto_score: null });
    }
    expect(skipped).toBeDefined();
    expect((await api.getLesson(second.id))!.materials).toBeNull();

    await tryEveryTask(api, DEMO_STUDENT_ID, first.id);
    expect((await api.getProgress(DEMO_STUDENT_ID)).completed).toContain(first.id);
    expect((await api.getLesson(second.id))!.materials).not.toBeNull();
    expect((await api.getLesson(third.id))!.materials).toBeNull();
  });
});

describe("lessonLock", () => {
  const lessons = [1, 2, 3, 4].map((sort) => ({ id: `l${sort}`, sort, is_free: sort === 1 }));
  const lock = (index: number, done: string[], hasAccess = true, isAdmin = false) =>
    lessonLock(lessons[index], lessons, new Set(done), { hasAccess, isAdmin });

  it("opens the first lesson, then each lesson after the previous one", () => {
    expect(lock(0, [])).toBe("open");
    expect(lock(1, [])).toBe("previous");
    expect(lock(1, ["l1"])).toBe("open");
    expect(lock(2, ["l1"])).toBe("previous");
  });
  it("keeps lessons a student already reached open when a lesson is added before them", () => {
    expect(lock(2, ["l3"])).toBe("open");
    expect(lock(1, ["l4"])).toBe("open");
  });
  it("asks for a subscription before anything else, and lets admins in", () => {
    expect(lock(1, ["l1"], false)).toBe("subscribe");
    expect(lock(0, [], false)).toBe("open");
    expect(lock(3, [], false, true)).toBe("open");
  });
});

describe("reviews and admin rights (demo store)", () => {
  beforeEach(() => localStorage.clear());

  it("returns a reviewed submission to the student with feedback", async () => {
    const api = createDemoBackend();
    await api.demoSignIn("admin");
    const [submission] = await api.listSubmissions("submitted");
    await api.reviewSubmission(submission.id, { status: "reviewed", score: 90, feedback: "Great story!", feedback_audio_path: "" });
    expect(await api.listSubmissions("submitted")).toHaveLength(0);
    const [reviewed] = await api.listSubmissions("reviewed");
    expect(reviewed).toMatchObject({ score: 90, feedback: "Great story!" });
  });

  it("refuses admin actions to students", async () => {
    const api = createDemoBackend();
    await api.demoSignIn("student");
    await expect(api.listPayments("pending")).rejects.toThrow();
  });
});
