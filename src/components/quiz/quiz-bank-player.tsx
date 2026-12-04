"use client";

import { useMemo, useState } from "react";
import { CheckCircle2, ChevronLeft, ChevronRight, Eye, EyeOff, XCircle } from "lucide-react";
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
  /** "study" shows the model answer and rubric right after grading; "test" keeps them hidden until revealed. */
  mode?: "study" | "test";
}

function ScoreBar({ grade }: { grade: RubricGrade }) {
  return (
    <div className="mt-3 space-y-2 rounded-lg border border-zinc-800 bg-zinc-950/40 p-3">
      <p
        className={`flex items-center gap-2 text-xs ${
          grade.passed ? "text-emerald-400" : "text-amber-400"
        }`}
      >
        {grade.passed ? <CheckCircle2 className="h-4 w-4" /> : <XCircle className="h-4 w-4" />}
        نتيجتك {grade.score}% {grade.passed ? "— عدّيت" : "— محتاج تعديل"}
      </p>
      <ul className="space-y-1">
        {grade.checks.map((check) => (
          <li key={check.label} className="flex items-center gap-2 text-xs text-zinc-400">
            {check.ok ? (
              <CheckCircle2 className="h-3.5 w-3.5 text-emerald-500" />
            ) : (
              <XCircle className="h-3.5 w-3.5 text-zinc-600" />
            )}
            <span dir="auto">{check.label}</span>
            <span className="text-zinc-600">({check.weight}%)</span>
          </li>
        ))}
      </ul>
    </div>
  );
}

export function QuizBankPlayer({ questions: source, mode = "study" }: Props) {
  const questions = useMemo(() => {
    if (mode !== "test") return source;
    const copy = [...source];
    for (let i = copy.length - 1; i > 0; i -= 1) {
      const j = Math.floor(Math.random() * (i + 1));
      [copy[i], copy[j]] = [copy[j], copy[i]];
    }
    return copy;
  }, [source, mode]);
  const [index, setIndex] = useState(0);
  const [picked, setPicked] = useState<Record<string, number>>({});
  const [written, setWritten] = useState<Record<string, string>>({});
  const [graded, setGraded] = useState<Record<string, RubricGrade | null>>({});
  const [revealed, setRevealed] = useState<Record<string, boolean>>({});

  const total = questions.length;
  const question = questions[Math.min(index, Math.max(total - 1, 0))];

  const choice = useMemo(() => questions.filter((q) => isChoiceKind(q.kind)), [questions]);
  const answered = Object.keys(picked).length;
  const correct = choice.filter((q) => q.options && q.options[picked[q.id]] === q.answer).length;

  if (!question) {
    return <p className="text-sm text-zinc-400">مفيش أسئلة في البنك ده لسه.</p>;
  }

  const selected = picked[question.id];
  const isChoice = isChoiceKind(question.kind);
  const isCode = isCodeKind(question.kind);
  const isCorrect =
    isChoice && question.options && selected !== undefined
      ? question.options[selected] === question.answer
      : null;

  const go = (next: number) => {
    setIndex(Math.max(0, Math.min(total - 1, next)));
    if (typeof window !== "undefined") window.scrollTo({ top: 0, behavior: "smooth" });
  };

  return (
    <div dir="rtl" className="space-y-4">
      <div className="space-y-2">
        <div className="flex items-center justify-between text-[11px] text-zinc-400">
          <span>
            سؤال {index + 1} من {total}
          </span>
          {choice.length > 0 && (
            <span className="text-emerald-300">
              {correct} صح من {answered}
            </span>
          )}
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
              return (
                <button
                  key={optionIndex}
                  type="button"
                  onClick={() => setPicked((prev) => ({ ...prev, [question.id]: optionIndex }))}
                  className={`rounded-xl border px-3 py-2 text-start text-sm transition-colors ${
                    selected !== undefined && option === question.answer
                      ? "border-emerald-500/50 bg-emerald-500/10 text-emerald-200"
                      : selected !== undefined && isSelected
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
            placeholder={isCode ? "اكتب الكود هنا" : "اكتب إجابتك هنا"}
            dir={isCode ? "ltr" : "auto"}
            rows={isCode ? 6 : 5}
            spellCheck={false}
            className={`mt-3 w-full rounded-lg border border-zinc-800 bg-zinc-950 p-3 text-sm text-zinc-200 outline-none focus:border-violet-500/50 ${
              isCode ? "font-mono text-[12px]" : ""
            }`}
          />
        )}

        {isChoice && selected !== undefined && (
          <div className="mt-3 space-y-2">
            <p
              className={`flex items-center gap-2 text-xs ${
                isCorrect ? "text-emerald-400" : "text-red-400"
              }`}
            >
              {isCorrect ? <CheckCircle2 className="h-4 w-4" /> : <XCircle className="h-4 w-4" />}
              {isCorrect ? "صح" : `الإجابة الصح: ${question.answer ?? ""}`}
            </p>
            {!isCorrect && (
              <p className="rounded-lg border border-red-500/20 bg-red-500/5 px-3 py-2 text-xs leading-6 text-red-200" dir="auto">
                اخترت: {(question.options ?? [])[selected] ?? ""}. ده غلط لأن الإجابة الصح هي الاختيار الأخضر، والسبب تحت.
              </p>
            )}
            {question.explanation && (
              <p className="whitespace-pre-wrap text-xs leading-6 text-zinc-400" dir="auto">
                {question.explanation}
              </p>
            )}
          </div>
        )}

        {!isChoice && (mode === "study" || revealed[question.id]) && question.rubric && question.rubric.length > 0 && (
          <div className="mt-3 rounded-lg border border-zinc-800 bg-zinc-950/40 p-3">
            <p className="mb-1 text-[11px] font-semibold text-zinc-400">بتتصحح على</p>
            <ul className="space-y-1">
              {question.rubric.map((item) => (
                <li key={item.label} className="flex items-center gap-2 text-[11px] text-zinc-500">
                  <span className="h-1 w-1 rounded-full bg-zinc-600" />
                  <span dir="auto">{item.label}</span>
                  <span className="text-zinc-600">({item.weight}%)</span>
                </li>
              ))}
            </ul>
          </div>
        )}

        {!isChoice && (
          <div className="mt-3 flex flex-wrap items-center gap-2">
            <button
              type="button"
              onClick={() => {
                const result = gradeWithRubric(written[question.id], question.rubric);
                setGraded((prev) => ({ ...prev, [question.id]: result }));
                if (mode === "study") setRevealed((prev) => ({ ...prev, [question.id]: true }));
              }}
              className="rounded-lg bg-violet-600 px-3 py-1.5 text-xs font-medium text-white hover:bg-violet-700"
            >
              صحّح إجابتي
            </button>
            <button
              type="button"
              onClick={() => setRevealed((prev) => ({ ...prev, [question.id]: !prev[question.id] }))}
              className="inline-flex items-center gap-2 rounded-lg border border-zinc-800 px-3 py-1.5 text-xs text-zinc-300 hover:border-zinc-700"
            >
              {revealed[question.id] ? <EyeOff className="h-3.5 w-3.5" /> : <Eye className="h-3.5 w-3.5" />}
              {revealed[question.id]
                ? "اخفي الإجابة"
                : isCode
                  ? "اعرض الحل"
                  : "اعرض الإجابة النموذجية"}
            </button>
          </div>
        )}

        {!isChoice && graded[question.id] && <ScoreBar grade={graded[question.id]!} />}

        {!isChoice && revealed[question.id] && !(question.rubric && question.rubric.length > 0) && (
          <p className="mt-3 rounded-lg border border-amber-500/20 bg-amber-500/5 p-2 text-[11px] leading-6 text-amber-200/80">
            السؤال ده مقالي بيتصحح يدوي — قارن إجابتك بالإجابة النموذجية تحت.
          </p>
        )}

        {!isChoice && (revealed[question.id] || (mode === "study" && graded[question.id])) && question.answer && (
          <pre
            className="mt-3 overflow-x-auto whitespace-pre-wrap rounded-lg border border-emerald-500/20 bg-emerald-500/5 p-3 text-[12px] leading-relaxed text-emerald-200"
            dir={isCode ? "ltr" : "auto"}
          >
            <code>{question.answer}</code>
          </pre>
        )}

        {!isChoice && (revealed[question.id] || (mode === "study" && graded[question.id])) && question.explanation && (
          <p className="mt-2 whitespace-pre-wrap text-xs leading-6 text-zinc-400" dir="auto">
            {question.explanation}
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
          {questions.map((q, i) => (
            <button
              key={q.id}
              type="button"
              onClick={() => go(i)}
              aria-label={`سؤال ${i + 1}`}
              className={`h-1.5 w-4 rounded-full ${
                i === index ? "bg-violet-400" : picked[q.id] !== undefined || written[q.id] ? "bg-zinc-500" : "bg-zinc-800"
              }`}
            />
          ))}
        </div>
        <button
          type="button"
          onClick={() => go(index + 1)}
          disabled={index >= total - 1}
          className="inline-flex items-center gap-1 rounded-xl border border-violet-500/40 bg-violet-500/10 px-3 py-2 text-xs text-violet-200 disabled:opacity-40"
        >
          التالي <ChevronLeft className="h-4 w-4" />
        </button>
      </div>
    </div>
  );
}
