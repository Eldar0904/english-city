import type { ClassSubmission } from "./demoBackend";

export type SendErrorCode = "not-configured" | "too-large" | "network" | "failed";

/** A send that did not reach the teacher; `code` picks the message shown to the student. */
export class SendError extends Error {
  constructor(public code: SendErrorCode) {
    super(`Could not send to the teacher (${code})`);
  }
}

const extension = (type: string) => (type.includes("mp4") ? "m4a" : type.includes("ogg") ? "ogg" : type.includes("mpeg") ? "mp3" : "webm");

/** Sends a student's writing or recordings to the teacher's Telegram through /api/telegram. */
export async function sendToTeacher(submission: ClassSubmission, endpoint = "/api/telegram") {
  const form = new FormData();
  form.set("student", submission.student);
  form.set("course", submission.course);
  form.set("lesson", submission.lesson);
  form.set("task", submission.task);
  if (submission.text) form.set("text", submission.text);
  submission.recordings.forEach((recording, index) => {
    const score = recording.score === null ? "" : ` (${recording.score}%)`;
    form.append("label", `${index + 1}. ${recording.phrase}${score}`);
    form.append("audio", recording.audio, `recording-${index + 1}.${extension(recording.audio.type)}`);
  });
  let response: Response;
  try {
    response = await fetch(endpoint, { method: "POST", body: form });
  } catch {
    throw new SendError("network");
  }
  if (response.ok) return;
  if (response.status === 503) throw new SendError("not-configured");
  if (response.status === 413) throw new SendError("too-large");
  throw new SendError("failed");
}
