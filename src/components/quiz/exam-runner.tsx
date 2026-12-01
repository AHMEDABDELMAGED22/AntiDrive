"use client";

import { useEffect, useMemo, useState } from "react";
import { CheckCircle2, Clock, RotateCcw, XCircle } from "lucide-react";
import type { QuizQuestionRecord } from "@/lib/types";

interface Props {
  questions: QuizQuestionRecord[];
  subjectName: string;
}

const MCQ_COUNT = 25;
const ESSAY_COUNT = 3;
const DURATION_SECONDS = 30 * 60;

function pick<T>(items: T[], count: number): T[] {
  const copy = [...items];
  for (let i = copy.length - 1; i > 0; i -= 1) {
    const j = Math.floor(Math.random() * (i + 1));
    [copy[i], copy[j]] = [copy[j], copy[i]];
  }
  return copy.slice(0, Math.min(count, copy.length));
}

function buildExam(questions: QuizQuestionRecord[]) {
  const mcq = pick(
    questions.filter((question) => question.kind === "mcq"),
    MCQ_COUNT
  );
  const essays = pick(
    questions.filter((question) => question.kind === "essay"),
    ESSAY_COUNT
  );
  return [...mcq, ...essays];
}

export function ExamRunner({ questions, subjectName }: Props) {
  const [round, setRound] = useState(0);
  const exam = useMemo(() => buildExam(questions), [questions, round]);
  const [answers, setAnswers] = useState<Record<string, number>>({});
  const [submitted, setSubmitted] = useState(false);
  const [secondsLeft, setSecondsLeft] = useState(DURATION_SECONDS);

  useEffect(() => {
    if (submitted) return;
    const timer = setInterval(() => {
      setSecondsLeft((value) => {
        if (value <= 1) {
          clearInterval(timer);
          setSubmitted(true);
          return 0;
        }
        return value - 1;
      });
    }, 1000);
    return () => clearInterval(timer);
  }, [submitted, round]);

  const mcqQuestions = exam.filter((question) => question.kind === "mcq");
  const essayQuestions = exam.filter((question) => question.kind === "essay");
  const correct = mcqQuestions.filter(
    (question) => question.options && question.options[answers[question.id]] === question.answer
  ).length;

  const minutes = Math.floor(secondsLeft / 60);
  const seconds = secondsLeft % 60;

  if (questions.length === 0) {
    return (
      <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-10 text-center">
        <p className="text-sm text-zinc-400">مفيش أسئلة كفاية لعمل امتحان للمادة دي.</p>
      </div>
    );
  }

  return (
    <div className="space-y-5">
      <div className="flex flex-wrap items-center justify-between gap-3 rounded-xl border border-zinc-800 bg-zinc-900/40 px-4 py-3">
        <div className="text-xs text-zinc-400">
          {subjectName} · {mcqQuestions.length} اختياري + {essayQuestions.length} مقالي
        </div>
        <div className="flex items-center gap-3">
          <span
            className={`inline-flex items-center gap-1.5 font-mono text-sm ${
              secondsLeft < 120 ? "text-red-400" : "text-zinc-300"
            }`}
          >
            <Clock className="h-4 w-4" />
            {String(minutes).padStart(2, "0")}:{String(seconds).padStart(2, "0")}
          </span>
          {submitted ? (
            <button
              type="button"
              onClick={() => {
                setAnswers({});
                setSubmitted(false);
                setSecondsLeft(DURATION_SECONDS);
                setRound((value) => value + 1);
              }}
              className="inline-flex items-center gap-1.5 rounded-lg border border-zinc-800 px-3 py-1.5 text-xs text-zinc-300 hover:border-zinc-700"
            >
              <RotateCcw className="h-3.5 w-3.5" /> امتحان جديد
            </button>
          ) : (
            <button
              type="button"
              onClick={() => setSubmitted(true)}
              className="rounded-lg bg-violet-600 px-3 py-1.5 text-xs font-medium text-white hover:bg-violet-700"
            >
              سلّم
            </button>
          )}
        </div>
      </div>

      {submitted && (
        <div className="rounded-xl border border-violet-500/30 bg-violet-500/10 px-4 py-3 text-sm text-violet-200">
          نتيجتك: {correct} من {mcqQuestions.length} صح. راجع الإجابات تحت.
        </div>
      )}

      <div className="space-y-3">
        {mcqQuestions.map((question, index) => {
          const choice = answers[question.id];
          const isCorrect =
            question.options && choice !== undefined
              ? question.options[choice] === question.answer
              : null;

          return (
            <article key={question.id} className="rounded-xl border border-zinc-800 bg-zinc-900/40 p-4">
              <p className="text-sm text-zinc-100" dir="auto">
                <span className="text-zinc-500 me-2">{index + 1}.</span>
                {question.question}
              </p>

              <div className="mt-3 grid gap-2">
                {(question.options ?? []).map((option, optionIndex) => {
                  const selected = choice === optionIndex;
                  const showCorrect = submitted && option === question.answer;
                  return (
                    <button
                      key={optionIndex}
                      type="button"
                      disabled={submitted}
                      onClick={() =>
                        setAnswers((prev) => ({ ...prev, [question.id]: optionIndex }))
                      }
                      className={`text-start text-sm rounded-lg border px-3 py-2 transition-colors disabled:cursor-default ${
                        showCorrect
                          ? "border-emerald-500/50 bg-emerald-500/10 text-emerald-200"
                          : selected
                            ? "border-violet-500/50 bg-violet-500/10 text-violet-200"
                            : "border-zinc-800 text-zinc-300 hover:border-zinc-700"
                      }`}
                      dir="auto"
                    >
                      {option}
                    </button>
                  );
                })}
              </div>

              {submitted && (
                <div className="mt-3 space-y-1">
                  <p
                    className={`flex items-center gap-2 text-xs ${
                      isCorrect ? "text-emerald-400" : "text-red-400"
                    }`}
                  >
                    {isCorrect ? <CheckCircle2 className="h-4 w-4" /> : <XCircle className="h-4 w-4" />}
                    {isCorrect ? "صح" : `الصح: ${question.answer ?? ""}`}
                  </p>
                  {question.explanation && (
                    <p className="text-xs text-zinc-400 whitespace-pre-wrap" dir="auto">
                      {question.explanation}
                    </p>
                  )}
                </div>
              )}
            </article>
          );
        })}
      </div>

      {essayQuestions.length > 0 && (
        <section className="space-y-3">
          <h2 className="text-sm font-semibold text-white">أسئلة مقالية</h2>
          {essayQuestions.map((question, index) => (
            <article key={question.id} className="rounded-xl border border-zinc-800 bg-zinc-900/40 p-4">
              <p className="text-sm text-zinc-100" dir="auto">
                <span className="text-zinc-500 me-2">{mcqQuestions.length + index + 1}.</span>
                {question.question}
              </p>
              {submitted && question.answer && (
                <p className="mt-3 text-xs text-zinc-300 whitespace-pre-wrap" dir="auto">
                  {question.answer}
                </p>
              )}
            </article>
          ))}
        </section>
      )}
    </div>
  );
}
