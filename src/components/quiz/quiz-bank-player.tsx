"use client";

import { useMemo, useState } from "react";
import { CheckCircle2, Code2, Eye, EyeOff, XCircle } from "lucide-react";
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

export function QuizBankPlayer({ questions }: Props) {
  const [picked, setPicked] = useState<Record<string, number>>({});
  const [written, setWritten] = useState<Record<string, string>>({});
  const [graded, setGraded] = useState<Record<string, RubricGrade | null>>({});
  const [revealed, setRevealed] = useState<Record<string, boolean>>({});

  const choice = useMemo(() => questions.filter((q) => isChoiceKind(q.kind)), [questions]);
  const code = useMemo(() => questions.filter((q) => isCodeKind(q.kind)), [questions]);
  const essays = useMemo(() => questions.filter((q) => q.kind === "essay"), [questions]);

  const answered = Object.keys(picked).length;
  const correct = choice.filter((q) => q.options && q.options[picked[q.id]] === q.answer).length;
  const codePassed = code.filter((q) => graded[q.id]?.passed).length;
  const counts = useMemo(() => {
    const map = new Map<string, number>();
    for (const question of questions) {
      map.set(question.kind, (map.get(question.kind) ?? 0) + 1);
    }
    return map;
  }, [questions]);

  return (
    <div className="space-y-6">
      <div className="flex flex-wrap gap-3 text-xs text-zinc-400">
        {[...counts.entries()].map(([kind, count]) => (
          <span key={kind} className="rounded-full border border-zinc-800 px-3 py-1">
            {count} {KIND_LABEL[kind as keyof typeof KIND_LABEL] ?? kind}
          </span>
        ))}
        {choice.length > 0 && (
          <span className="rounded-full border border-emerald-500/30 bg-emerald-500/10 px-3 py-1 text-emerald-300">
            {correct} صح من {answered}
          </span>
        )}
        {code.length > 0 && (
          <span className="rounded-full border border-violet-500/30 bg-violet-500/10 px-3 py-1 text-violet-300">
            {codePassed} كود عدّى من {code.length}
          </span>
        )}
      </div>

      {choice.length > 0 && (
        <section className="space-y-3">
          {choice.map((question, index) => {
            const selected = picked[question.id];
            const isCorrect =
              question.options && selected !== undefined
                ? question.options[selected] === question.answer
                : null;

            return (
              <article key={question.id} className="rounded-xl border border-zinc-800 bg-zinc-900/40 p-4">
                <div className="flex items-start justify-between gap-3">
                  <p className="text-sm text-zinc-100" dir="auto">
                    <span className="text-zinc-500 me-2">{index + 1}.</span>
                    {question.question}
                  </p>
                  <span className="shrink-0 rounded-full border border-zinc-800 px-2 py-0.5 text-[10px] text-zinc-500">
                    {KIND_LABEL[question.kind]}
                  </span>
                </div>

                <div className="mt-3 grid gap-2">
                  {(question.options ?? []).map((option, optionIndex) => {
                    const isSelected = selected === optionIndex;
                    return (
                      <button
                        key={optionIndex}
                        type="button"
                        onClick={() =>
                          setPicked((prev) => ({ ...prev, [question.id]: optionIndex }))
                        }
                        className={`text-start text-sm rounded-lg border px-3 py-2 transition-colors ${
                          isSelected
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

                {selected !== undefined && (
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
      )}

      {code.length > 0 && (
        <section className="space-y-3">
          <h2 className="flex items-center gap-2 text-sm font-semibold text-white">
            <Code2 className="h-4 w-4 text-violet-400" /> كود
          </h2>
          {code.map((question, index) => (
            <article key={question.id} className="rounded-xl border border-zinc-800 bg-zinc-900/40 p-4">
              <div className="flex items-start justify-between gap-3">
                <p className="text-sm text-zinc-100" dir="auto">
                  <span className="text-zinc-500 me-2">{index + 1}.</span>
                  {question.question}
                </p>
                <span className="shrink-0 rounded-full border border-zinc-800 px-2 py-0.5 text-[10px] text-zinc-500">
                  {KIND_LABEL[question.kind]}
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

              <textarea
                value={written[question.id] ?? ""}
                onChange={(event) =>
                  setWritten((prev) => ({ ...prev, [question.id]: event.target.value }))
                }
                placeholder={question.kind === "fix_code" ? "اكتب الكود بعد التصحيح" : "اكتب الكود"}
                dir="ltr"
                rows={6}
                spellCheck={false}
                className="mt-3 w-full rounded-lg border border-zinc-800 bg-zinc-950 p-3 font-mono text-[12px] text-zinc-200 outline-none focus:border-violet-500/50"
              />

              <div className="mt-3 flex flex-wrap items-center gap-2">
                <button
                  type="button"
                  onClick={() =>
                    setGraded((prev) => ({
                      ...prev,
                      [question.id]: gradeWithRubric(written[question.id], question.rubric),
                    }))
                  }
                  className="rounded-lg bg-violet-600 px-3 py-1.5 text-xs font-medium text-white hover:bg-violet-700"
                >
                  صحّح إجابتي
                </button>
                <button
                  type="button"
                  onClick={() =>
                    setRevealed((prev) => ({ ...prev, [question.id]: !prev[question.id] }))
                  }
                  className="inline-flex items-center gap-2 rounded-lg border border-zinc-800 px-3 py-1.5 text-xs text-zinc-300 hover:border-zinc-700"
                >
                  {revealed[question.id] ? <EyeOff className="h-3.5 w-3.5" /> : <Eye className="h-3.5 w-3.5" />}
                  {revealed[question.id] ? "اخفي الحل" : "اعرض الحل"}
                </button>
              </div>

              {graded[question.id] && <ScoreBar grade={graded[question.id]!} />}

              {revealed[question.id] && question.answer && (
                <pre
                  className="mt-3 overflow-x-auto rounded-lg border border-emerald-500/20 bg-emerald-500/5 p-3 text-[12px] leading-relaxed text-emerald-200"
                  dir="ltr"
                >
                  <code>{question.answer}</code>
                </pre>
              )}

              {revealed[question.id] && question.explanation && (
                <p className="mt-2 text-xs text-zinc-400 whitespace-pre-wrap" dir="auto">
                  {question.explanation}
                </p>
              )}
            </article>
          ))}
        </section>
      )}

      {essays.length > 0 && (
        <section className="space-y-3">
          <h2 className="text-sm font-semibold text-white">أسئلة علّل</h2>
          {essays.map((question, index) => (
            <article key={question.id} className="rounded-xl border border-zinc-800 bg-zinc-900/40 p-4">
              <p className="text-sm text-zinc-100" dir="auto">
                <span className="text-zinc-500 me-2">{index + 1}.</span>
                {question.question}
              </p>

              <textarea
                value={written[question.id] ?? ""}
                onChange={(event) =>
                  setWritten((prev) => ({ ...prev, [question.id]: event.target.value }))
                }
                placeholder="اكتب إجابتك"
                dir="auto"
                rows={4}
                className="mt-3 w-full rounded-lg border border-zinc-800 bg-zinc-950 p-3 text-sm text-zinc-200 outline-none focus:border-violet-500/50"
              />

              <div className="mt-3 flex flex-wrap items-center gap-2">
                {question.rubric && question.rubric.length > 0 && (
                  <button
                    type="button"
                    onClick={() =>
                      setGraded((prev) => ({
                        ...prev,
                        [question.id]: gradeWithRubric(written[question.id], question.rubric),
                      }))
                    }
                    className="rounded-lg bg-violet-600 px-3 py-1.5 text-xs font-medium text-white hover:bg-violet-700"
                  >
                    صحّح إجابتي
                  </button>
                )}
                <button
                  type="button"
                  onClick={() =>
                    setRevealed((prev) => ({ ...prev, [question.id]: !prev[question.id] }))
                  }
                  className="inline-flex items-center gap-2 rounded-lg border border-zinc-800 px-3 py-1.5 text-xs text-zinc-300 hover:border-zinc-700"
                >
                  {revealed[question.id] ? <EyeOff className="h-3.5 w-3.5" /> : <Eye className="h-3.5 w-3.5" />}
                  {revealed[question.id] ? "اخفي الإجابة" : "اعرض الإجابة النموذجية"}
                </button>
              </div>

              {graded[question.id] && <ScoreBar grade={graded[question.id]!} />}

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
