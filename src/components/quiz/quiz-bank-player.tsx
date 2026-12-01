"use client";

import { useMemo, useState } from "react";
import { CheckCircle2, Eye, EyeOff, XCircle } from "lucide-react";
import type { QuizQuestionRecord } from "@/lib/types";

interface Props {
  questions: QuizQuestionRecord[];
}

type AnswerState = Record<string, number>;

export function QuizBankPlayer({ questions }: Props) {
  const [picked, setPicked] = useState<AnswerState>({});
  const [revealed, setRevealed] = useState<Record<string, boolean>>({});

  const mcq = useMemo(() => questions.filter((q) => q.kind === "mcq"), [questions]);
  const essays = useMemo(() => questions.filter((q) => q.kind === "essay"), [questions]);
  const answered = Object.keys(picked).length;
  const correct = mcq.filter(
    (q) => q.options && q.options[picked[q.id]] === q.answer
  ).length;

  return (
    <div className="space-y-6">
      <div className="flex flex-wrap gap-3 text-xs text-zinc-400">
        <span className="rounded-full border border-zinc-800 px-3 py-1">
          {mcq.length} اختياري
        </span>
        <span className="rounded-full border border-zinc-800 px-3 py-1">
          {essays.length} مقالي
        </span>
        <span className="rounded-full border border-emerald-500/30 bg-emerald-500/10 px-3 py-1 text-emerald-300">
          {correct} صح من {answered}
        </span>
      </div>

      <section className="space-y-3">
        {mcq.map((question, index) => {
          const choice = picked[question.id];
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
                  return (
                    <button
                      key={optionIndex}
                      type="button"
                      onClick={() =>
                        setPicked((prev) => ({ ...prev, [question.id]: optionIndex }))
                      }
                      className={`text-start text-sm rounded-lg border px-3 py-2 transition-colors ${
                        selected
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

              {choice !== undefined && (
                <div className="mt-3 space-y-2">
                  <p
                    className={`flex items-center gap-2 text-xs ${
                      isCorrect ? "text-emerald-400" : "text-red-400"
                    }`}
                  >
                    {isCorrect ? <CheckCircle2 className="h-4 w-4" /> : <XCircle className="h-4 w-4" />}
                    {isCorrect ? "صح" : `الإجابة الصح: ${question.answer ?? ""}`}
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
      </section>

      {essays.length > 0 && (
        <section className="space-y-3">
          <h2 className="text-sm font-semibold text-white">أسئلة مقالية</h2>
          {essays.map((question, index) => (
            <article key={question.id} className="rounded-xl border border-zinc-800 bg-zinc-900/40 p-4">
              <p className="text-sm text-zinc-100" dir="auto">
                <span className="text-zinc-500 me-2">{index + 1}.</span>
                {question.question}
              </p>

              <button
                type="button"
                onClick={() =>
                  setRevealed((prev) => ({ ...prev, [question.id]: !prev[question.id] }))
                }
                className="mt-3 inline-flex items-center gap-2 rounded-lg border border-zinc-800 px-3 py-1.5 text-xs text-zinc-300 hover:border-zinc-700"
              >
                {revealed[question.id] ? <EyeOff className="h-3.5 w-3.5" /> : <Eye className="h-3.5 w-3.5" />}
                {revealed[question.id] ? "اخفي الإجابة" : "اعرض الإجابة النموذجية"}
              </button>

              {revealed[question.id] && (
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
