import type { Backend } from "../lib/backend";

/** Tries every task of a lesson the way a student would, deliberately getting quiz answers wrong. */
export async function tryEveryTask(api: Backend, userId: string, lessonId: string) {
  const view = await api.getLesson(lessonId);
  if (!view?.materials) throw new Error("Lesson is locked");
  for (const task of view.tasks) {
    if (task.kind === "quiz") await api.checkQuiz(task.id, (task.data.questions ?? []).map(() => 99));
    else if (task.kind === "vocabulary") await api.saveTaskResult(userId, task.id, 1, 1);
    else await api.submitTask(userId, { task, answer: { text: "My answer." }, auto_score: null });
  }
  return view;
}
