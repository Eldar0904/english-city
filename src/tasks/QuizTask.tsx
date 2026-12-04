import { useState } from "react";
import { Check, RotateCcw, X } from "lucide-react";
import { backend } from "../lib/backend";
import { useI18n } from "../lib/i18n";
import type { QuizCheck, Task, TaskResult } from "../lib/types";
import { errorText } from "../lib/util";
import { Badge, Button, Notice, useToast } from "../ui";

// The browser never has the answers: the server grades the quiz, saves the best
// score and only then returns the key with its explanations.
export function QuizTask({ task, result, onSaved }: { task: Task; result?: TaskResult; onSaved: () => void }) {
  const { t, pick } = useI18n();
  const toast = useToast();
  const questions = task.data.questions ?? [];
  const [answers, setAnswers] = useState<number[]>(() => questions.map(() => -1));
  const [graded, setGraded] = useState<QuizCheck | null>(null);
  const [busy, setBusy] = useState(false);
  const [warn, setWarn] = useState(false);

  const check = async () => {
    if (answers.some((answer) => answer < 0)) {
      setWarn(true);
      return;
    }
    setWarn(false);
    setBusy(true);
    try {
      setGraded(await backend.checkQuiz(task.id, answers));
      onSaved();
    } catch (error) {
      toast(errorText(error), true);
    } finally {
      setBusy(false);
    }
  };

  return (
    <div className="stack">
      {result && !graded && (
        <span className="meta">{t("quiz.best", { score: result.score, total: result.total })}</span>
      )}
      {questions.map((question, qi) => {
        const key = graded?.key[qi];
        return (
          <fieldset key={qi} className="quiz-q" style={{ border: 0, margin: 0, padding: 0 }}>
            <legend className="quiz-title" style={{ padding: 0, marginBottom: 12 }}>
              <span>{qi + 1}.</span>
              <span lang="en" style={{ color: "var(--ink)" }}>
                {question.question}
              </span>
            </legend>
            <div className="quiz-options">
              {question.options.map((option, oi) => {
                const selected = answers[qi] === oi;
                const state = key ? (oi === key.correct ? "correct" : selected ? "wrong" : "") : "";
                return (
                  <button
                    key={oi}
                    type="button"
                    className={`quiz-option ${state}`}
                    aria-pressed={selected}
                    disabled={Boolean(graded) || busy}
                    onClick={() => setAnswers((list) => list.map((value, i) => (i === qi ? oi : value)))}
                  >
                    <span className="quiz-letter">{String.fromCharCode(65 + oi)}</span>
                    <span lang="en">{option}</span>
                    {state && <span className="mark">{state === "correct" ? <Check strokeWidth={2.25} /> : <X strokeWidth={2.25} />}</span>}
                  </button>
                );
              })}
            </div>
            {key && pick(key, "explanation") && <p className="quiz-expl">{pick(key, "explanation")}</p>}
          </fieldset>
        );
      })}
      {warn && <Notice tone="warning">{t("quiz.answerAll")}</Notice>}
      <div className="row">
        {graded ? (
          <>
            <Badge tone={graded.score === graded.total ? "success" : graded.score >= graded.total / 2 ? "warning" : "danger"}>
              {t("quiz.result", { score: graded.score, total: graded.total })}
            </Badge>
            <Button
              icon={RotateCcw}
              onClick={() => {
                setAnswers(questions.map(() => -1));
                setGraded(null);
              }}
            >
              {t("quiz.retry")}
            </Button>
          </>
        ) : (
          <Button variant="primary" loading={busy} onClick={() => void check()}>
            {t("quiz.check")}
          </Button>
        )}
      </div>
    </div>
  );
}
