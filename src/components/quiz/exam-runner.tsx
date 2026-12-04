"use client";

import { useEffect, useMemo, useState } from "react";
import { CheckCircle2, ChevronLeft, ChevronRight, Clock, RotateCcw, XCircle } from "lucide-react";
import type { QuizQuestionRecord } from "@/lib/types";
import {
  KIND_LABEL,
  gradeWithRubric,
  isChoiceKind,
  isCodeKind,
  type RubricGrade,
} from "@/lib/grading";

interface Props {
  questions: QuizQuestionRecord[];
  subjectName: string;
}

const CHOICE_COUNT = 20;
const FIX_CODE_COUNT = 1;
const WRITE_CODE_COUNT = 1;
const ESSAY_COUNT = 2;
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
  const choice = pick(questions.filter((question) => isChoiceKind(question.kind)), CHOICE_COUNT);
  const fix = pick(questions.filter((question) => question.kind === "fix_code"), FIX_CODE_COUNT);
  const write = pick(questions.filter((question) => question.kind === "write_code"), WRITE_CODE_COUNT);
  const essays = pick(questions.filter((question) => question.kind === "essay"), ESSAY_COUNT);
  return [...choice, ...fix, ...write, ...essays];
}

export function ExamRunner({ questions, subjectName }: Props) {
  const [round, setRound] = useState(0);
  const exam = useMemo(() => buildExam(questions), [questions, round]);
  const [answers, setAnswers] = useState<Record<string, number>>({});
  const [written, setWritten] = useState<Record<string, string>>({});
  const [submitted, setSubmitted] = useState(false);
  const [secondsLeft, setSecondsLeft] = useState(DURATION_SECONDS);
  const [index, setIndex] = useState(0);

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

  const choiceQuestions = exam.filter((question) => isChoiceKind(question.kind));
  const codeQuestions = exam.filter((question) => isCodeKind(question.kind));
  const essayQuestions = exam.filter((question) => question.kind === "essay");

  const correct = choiceQuestions.filter(
    (question) => question.options && question.options[answers[question.id]] === question.answer
  ).length;

  const codeGrades = useMemo(() => {
    const map: Record<string, RubricGrade | null> = {};
    for (const question of codeQuestions) {
      map[question.id] = gradeWithRubric(written[question.id], question.rubric);
    }
    return map;
  }, [codeQuestions, written]);

  const codePassed = codeQuestions.filter((question) => codeGrades[question.id]?.passed).length;
  const autoTotal = choiceQuestions.length + codeQuestions.length;
  const autoScore = correct + codePassed;

  const minutes = Math.floor(secondsLeft / 60);
  const seconds = secondsLeft % 60;

  if (questions.length === 0) {
    return (
      <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-10 text-center">
        <p className="text-sm text-zinc-400">مفيش أسئلة كفاية لعمل امتحان للمادة دي.</p>
      </div>
    );
  }

  const total = exam.length;
  const question = exam[Math.min(index, total - 1)];
  const selected = answers[question.id];
  const isChoice = isChoiceKind(question.kind);
  const isCode = isCodeKind(question.kind);
  const isCorrect =
    isChoice && question.options && selected !== undefined
      ? question.options[selected] === question.answer
      : null;
  const answeredCount = exam.filter(
    (q) => answers[q.id] !== undefined || (written[q.id] ?? "").trim() !== ""
  ).length;

  const go = (next: number) => {
    setIndex(Math.max(0, Math.min(total - 1, next)));
    if (typeof window !== "undefined") window.scrollTo({ top: 0, behavior: "smooth" });
  };

  const restart = () => {
    setAnswers({});
    setWritten({});
    setSubmitted(false);
    setSecondsLeft(DURATION_SECONDS);
    setIndex(0);
    setRound((value) => value + 1);
  };

  return (
    <div dir="rtl" className="space-y-4">
      <div className="flex flex-wrap items-center justify-between gap-3 rounded-xl border border-zinc-800 bg-zinc-900/40 px-4 py-3">
        <div className="text-xs text-zinc-400">
          {subjectName} · {choiceQuestions.length} اختياري/صح-غلط
          {codeQuestions.length > 0 && ` + ${codeQuestions.length} كود`}
          {essayQuestions.length > 0 && ` + ${essayQuestions.length} علّل`}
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
              onClick={restart}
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
          نتيجتك: {autoScore} من {autoTotal} صح.
          {essayQuestions.length > 0 &&
            ` أسئلة علّل (${essayQuestions.length}) بتتراجع يدوي — شوف الإجابة النموذجية في كل سؤال.`}
        </div>
      )}

      <div className="space-y-2">
        <div className="flex items-center justify-between text-[11px] text-zinc-400">
          <span>
            سؤال {index + 1} من {total}
          </span>
          <span>{answeredCount} اتحلّ</span>
        </div>
        <div className="h-1.5 w-full overflow-hidden rounded-full bg-zinc-800">
          <div
            className="h-full rounded-full bg-violet-500 transition-all"
            style={{ width: `${((index + 1) / total) * 100}%` }}
          />
        </div>
      </div>

      <article className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-4">
        <div className="flex items-start justify-between gap-3">
          <p className="min-w-0 text-sm leading-7 text-zinc-100" dir="auto">
            <span className="me-2 text-zinc-500">{index + 1}.</span>
            {question.question}
          </p>
          <span className="shrink-0 rounded-full border border-violet-500/30 bg-violet-500/10 px-2 py-0.5 text-[10px] text-violet-200">
            {KIND_LABEL[question.kind] ?? question.kind}
          </span>
        </div>

        {question.code_snippet && (
          <pre
            className="mt-3 overflow-x-auto rounded-lg border border-zinc-800 bg-zinc-950 p-3 text-[12px] leading-relaxed text-zinc-300"
            dir="ltr"
          >
            <code>{question.code_snippet}</code>
          </pre>
        )}

        {isChoice && (
          <div className="mt-3 grid gap-2">
            {(question.options ?? []).map((option, optionIndex) => {
              const isSelected = selected === optionIndex;
              const showCorrect = submitted && option === question.answer;
              return (
                <button
                  key={optionIndex}
                  type="button"
                  disabled={submitted}
                  onClick={() => setAnswers((prev) => ({ ...prev, [question.id]: optionIndex }))}
                  className={`rounded-xl border px-3 py-2 text-start text-sm transition-colors disabled:cursor-default ${
                    showCorrect
                      ? "border-emerald-500/50 bg-emerald-500/10 text-emerald-200"
                      : submitted && isSelected
                        ? "border-red-500/50 bg-red-500/10 text-red-200"
                        : isSelected
                        ? "border-violet-500/50 bg-violet-500/10 text-violet-100"
                        : "border-zinc-800 text-zinc-300 hover:border-zinc-700"
                  }`}
                  dir="auto"
                >
                  {option}
                </button>
              );
            })}
          </div>
        )}

        {!isChoice && (
          <textarea
            value={written[question.id] ?? ""}
            onChange={(event) =>
              setWritten((prev) => ({ ...prev, [question.id]: event.target.value }))
            }
            disabled={submitted}
            placeholder={
              isCode
                ? question.kind === "fix_code"
                  ? "اكتب الكود بعد التصحيح"
                  : "اكتب الكود"
                : "اكتب إجابتك"
            }
            dir={isCode ? "ltr" : "auto"}
            rows={isCode ? 6 : 5}
            spellCheck={false}
            className={`mt-3 w-full rounded-lg border border-zinc-800 bg-zinc-950 p-3 text-sm text-zinc-200 outline-none focus:border-violet-500/50 disabled:opacity-70 ${
              isCode ? "font-mono text-[12px]" : ""
            }`}
          />
        )}

        {submitted && isChoice && (
          <div className="mt-3 space-y-1">
            <p
              className={`flex items-center gap-2 text-xs ${
                isCorrect ? "text-emerald-400" : "text-red-400"
              }`}
            >
              {isCorrect ? <CheckCircle2 className="h-4 w-4" /> : <XCircle className="h-4 w-4" />}
              {isCorrect ? "صح" : `الصح: ${question.answer ?? ""}`}
            </p>
            {!isCorrect && selected !== undefined && (
              <p className="rounded-lg border border-red-500/20 bg-red-500/5 px-3 py-2 text-xs leading-6 text-red-200" dir="auto">
                اخترت: {(question.options ?? [])[selected] ?? ""}. ده غلط لأن الإجابة الصح هي الاختيار الأخضر، والسبب تحت.
              </p>
            )}
            {!isCorrect && selected === undefined && (
              <p className="text-xs text-zinc-500">مجاوبتش على السؤال ده.</p>
            )}
            {question.explanation && (
              <p className="whitespace-pre-wrap text-xs leading-6 text-zinc-400" dir="auto">
                {question.explanation}
              </p>
            )}
          </div>
        )}

        {submitted && isCode && codeGrades[question.id] && (
          <div className="mt-3 space-y-2 rounded-lg border border-zinc-800 bg-zinc-950/40 p-3">
            <p
              className={`flex items-center gap-2 text-xs ${
                codeGrades[question.id]!.passed ? "text-emerald-400" : "text-amber-400"
              }`}
            >
              {codeGrades[question.id]!.passed ? (
                <CheckCircle2 className="h-4 w-4" />
              ) : (
                <XCircle className="h-4 w-4" />
              )}
              {codeGrades[question.id]!.score}%
            </p>
            <ul className="space-y-1">
              {codeGrades[question.id]!.checks.map((check) => (
                <li key={check.label} className="flex items-center gap-2 text-xs text-zinc-400">
                  {check.ok ? (
                    <CheckCircle2 className="h-3.5 w-3.5 text-emerald-500" />
                  ) : (
                    <XCircle className="h-3.5 w-3.5 text-zinc-600" />
                  )}
                  <span dir="auto">{check.label}</span>
                </li>
              ))}
            </ul>
            {question.answer && (
              <pre
                className="overflow-x-auto rounded-lg border border-emerald-500/20 bg-emerald-500/5 p-3 text-[12px] leading-relaxed text-emerald-200"
                dir="ltr"
              >
                <code>{question.answer}</code>
              </pre>
            )}
          </div>
        )}

        {submitted && !isChoice && !isCode && question.answer && (
          <p className="mt-3 whitespace-pre-wrap text-xs leading-6 text-zinc-300" dir="auto">
            {question.answer}
          </p>
        )}
      </article>

      <div className="flex items-center justify-between gap-2">
        <button
          type="button"
          onClick={() => go(index - 1)}
          disabled={index === 0}
          className="inline-flex items-center gap-1 rounded-xl border border-zinc-800 px-3 py-2 text-xs text-zinc-300 disabled:opacity-40"
        >
          <ChevronRight className="h-4 w-4" /> السابق
        </button>
        <div className="flex flex-wrap justify-center gap-1">
          {exam.map((q, i) => {
            const done = answers[q.id] !== undefined || (written[q.id] ?? "").trim() !== "";
            return (
              <button
                key={q.id}
                type="button"
                onClick={() => go(i)}
                aria-label={`سؤال ${i + 1}`}
                className={`h-1.5 w-4 rounded-full ${
                  i === index ? "bg-violet-400" : done ? "bg-zinc-500" : "bg-zinc-800"
                }`}
              />
            );
          })}
        </div>
        {index >= total - 1 && !submitted ? (
          <button
            type="button"
            onClick={() => setSubmitted(true)}
            className="rounded-xl bg-violet-600 px-3 py-2 text-xs font-medium text-white hover:bg-violet-700"
          >
            سلّم الامتحان
          </button>
        ) : (
          <button
            type="button"
            onClick={() => go(index + 1)}
            disabled={index >= total - 1}
            className="inline-flex items-center gap-1 rounded-xl border border-violet-500/40 bg-violet-500/10 px-3 py-2 text-xs text-violet-200 disabled:opacity-40"
          >
            التالي <ChevronLeft className="h-4 w-4" />
          </button>
        )}
      </div>
    </div>
  );
}
