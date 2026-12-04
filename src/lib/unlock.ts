// Lesson order rules. The database applies the same rules in can_open_lesson
// and refresh_lesson_completion (see the lesson_order_and_quiz_keys migration),
// so these helpers only decide what to show.
import type { Lesson, Task } from "./types";

type Attempts = { results: { task_id: string }[]; submissions: { task_id: string }[] };

/** A task counts as tried once a quiz is checked, flashcards are finished or work is sent, whatever the score. */
export function taskAttempted(task: Pick<Task, "id" | "kind">, attempts: Attempts) {
  return task.kind === "quiz" || task.kind === "vocabulary"
    ? attempts.results.some((result) => result.task_id === task.id)
    : attempts.submissions.some((submission) => submission.task_id === task.id);
}

/** A lesson with tasks is complete once every task has been tried. Lessons without tasks are completed by hand. */
export function lessonTasksDone(tasks: Pick<Task, "id" | "kind">[], attempts: Attempts) {
  return tasks.length > 0 && tasks.every((task) => taskAttempted(task, attempts));
}

export type LessonLock = "open" | "subscribe" | "previous";

/**
 * Whether a viewer can open a lesson. `lessons` are the course's published lessons.
 * A lesson opens when no earlier lesson exists, or when the viewer has completed a lesson
 * at the previous position or later, so a lesson added later in the middle of a course
 * does not lock lessons a student has already reached.
 */
export function lessonLock(
  lesson: Pick<Lesson, "id" | "sort" | "is_free">,
  lessons: Pick<Lesson, "id" | "sort">[],
  completed: ReadonlySet<string>,
  { hasAccess, isAdmin }: { hasAccess: boolean; isAdmin: boolean },
): LessonLock {
  if (isAdmin) return "open";
  if (!lesson.is_free && !hasAccess) return "subscribe";
  const earlier = lessons.filter((item) => item.sort < lesson.sort);
  if (!earlier.length) return "open";
  const previousSort = Math.max(...earlier.map((item) => item.sort));
  return lessons.some((item) => item.sort >= previousSort && completed.has(item.id)) ? "open" : "previous";
}

/** The published lesson just before this one, for "finish the previous lesson" links. */
export function previousLesson<T extends Pick<Lesson, "id" | "sort">>(lesson: Pick<Lesson, "sort">, lessons: T[]) {
  return lessons.filter((item) => item.sort < lesson.sort).sort((a, b) => b.sort - a.sort)[0];
}
