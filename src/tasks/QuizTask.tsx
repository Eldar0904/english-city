import { useState } from "react";
import { Check, RotateCcw, Send, X } from "lucide-react";
import { backend } from "../lib/backend";
import { useAuth } from "../lib/auth";
import { CLASS_MODE } from "../lib/classMode";
import { useI18n } from "../lib/i18n";
import { RichText } from "../lib/richtext";
import type { Task, TaskResult } from "../lib/types";
import { Badge, Button, Notice, useToast } from "../ui";
import { focusStudentName, useSendErrorText } from "./StudentName";

export function QuizTask({ task, result, onSaved }: { task: Task; result?: TaskResult; onSaved: () => void }) {
  const { t, courseText } = useI18n();
  const { profile } = useAuth();
  const toast = useToast();
  const sendErrorText = useSendErrorText();
  const { passage, audio, script, report } = task.data;
  const questions = task.data.questions ?? [];
  const [answers, setAnswers] = useState<number[]>(() => questions.map(() => -1));
  const [checked, setChecked] = useState(false);
  const [warn, setWarn] = useState(false);
  const [audioFailed, setAudioFailed] = useState(false);
  const [sending, setSending] = useState(false);
  const [sent, setSent] = useState(false);

  const score = answers.filter((answer, index) => answer === questions[index].correct).length;

  const check = async () => {
    if (answers.some((answer) => answer < 0)) {
      setWarn(true);
      return;
    }
    setWarn(false);
    setChecked(true);
    setSent(false);
    if (profile) {
      await backend.saveTaskResult(profile.id, task.id, score, questions.length).catch(() => undefined);
      onSaved();
    }
  };

  // A test score goes to the teacher with the questions the student got wrong.
  const sendScore = async () => {
    if (!profile) return;
    if (CLASS_MODE && !profile.full_name.trim()) {
      toast(t("class.nameFirst"), true);
      focusStudentName();
      return;
    }
    const percent = Math.round((score / questions.length) * 100);
    const mistakes = questions
      .map((question, index) => ({ question, index, answer: answers[index] }))
      .filter(({ question, answer }) => answer !== question.correct)
      .map(({ question, index, answer }) => `${index + 1}. ${question.question} — ${question.options[answer]} (correct: ${question.options[question.correct]})`);
    const text = [`Score: ${score}/${questions.length} (${percent}%)`, ...(mistakes.length ? ["", "Mistakes:", ...mistakes] : [])].join("\n");
    setSending(true);
    try {
      await backend.submitTask(profile.id, { task, answer: { text }, auto_score: percent });
      toast(t("quiz.scoreSent"));
      setSent(true);
      onSaved();
    } catch (error) {
      toast(sendErrorText(error), true);
    } finally {
      setSending(false);
    }
  };

  return (
    <div className="stack">
      {passage && (
        <div className="sunken" lang="en">
          <RichText text={passage} />
        </div>
      )}
      {audio && (
        <div className="stack-sm">
          <span className="small muted">{t("quiz.listen")}</span>
          <audio controls preload="metadata" src={audio} style={{ width: "100%" }} onError={() => setAudioFailed(true)} />
          {audioFailed && <Notice tone="warning">{t("quiz.audioError")}</Notice>}
        </div>
      )}
      {result && !checked && (
        <span className="meta">{t("quiz.best", { score: result.score, total: result.total })}</span>
      )}
      {questions.map((question, qi) => (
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
              const state = checked ? (oi === question.correct ? "correct" : selected ? "wrong" : "") : "";
              return (
                <button
                  key={oi}
                  type="button"
                  className={`quiz-option ${state}`}
                  aria-pressed={selected}
                  disabled={checked}
                  onClick={() => setAnswers((list) => list.map((value, i) => (i === qi ? oi : value)))}
                >
                  <span className="quiz-letter">{String.fromCharCode(65 + oi)}</span>
                  <span lang="en">{option}</span>
                  {state && <span className="mark">{state === "correct" ? <Check strokeWidth={2.25} /> : <X strokeWidth={2.25} />}</span>}
                </button>
              );
            })}
          </div>
          {checked && courseText(question, "explanation") && <p className="quiz-expl">{courseText(question, "explanation")}</p>}
        </fieldset>
      ))}
      {checked && script && (
        <details className="sunken">
          <summary className="small">{t("quiz.transcript")}</summary>
          <p lang="en" style={{ whiteSpace: "pre-wrap", marginTop: 8 }}>
            {script}
          </p>
        </details>
      )}
      {warn && <Notice tone="warning">{t("quiz.answerAll")}</Notice>}
      <div className="row">
        {checked ? (
          <>
            <Badge tone={score === questions.length ? "success" : score >= questions.length / 2 ? "warning" : "danger"}>
              {t("quiz.result", { score, total: questions.length })}
            </Badge>
            {report && (
              <Button variant="primary" icon={sent ? Check : Send} loading={sending} disabled={sent} onClick={() => void sendScore()}>
                {t(sent ? "quiz.scoreSent" : "quiz.sendScore")}
              </Button>
            )}
            <Button
              icon={RotateCcw}
              onClick={() => {
                setAnswers(questions.map(() => -1));
                setChecked(false);
              }}
            >
              {t("quiz.retry")}
            </Button>
          </>
        ) : (
          <Button variant="primary" onClick={() => void check()}>
            {t("quiz.check")}
          </Button>
        )}
      </div>
    </div>
  );
}
