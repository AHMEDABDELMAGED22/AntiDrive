import Link from "next/link";
import { ArrowRight, Library } from "lucide-react";
import { requireAuthWithProfile } from "@/services/auth.service";
import { getQuizBanks } from "@/services/material.service";

export const metadata = {
  title: "Question bank | AntiDrive",
  robots: { index: false, follow: false },
};

export default async function QuizBankPage() {
  await requireAuthWithProfile();
  const quizzes = await getQuizBanks();

  return (
    <div className="space-y-6 max-w-4xl mx-auto">
      <div>
        <Link href="/materials" className="inline-flex items-center gap-1 text-xs text-zinc-500 hover:text-zinc-300">
          <ArrowRight className="h-3.5 w-3.5" /> المواد
        </Link>
        <h1 className="mt-2 text-2xl font-bold text-white flex items-center gap-3">
          <span className="h-10 w-10 rounded-xl bg-amber-500/10 border border-amber-500/20 flex items-center justify-center">
            <Library className="h-5 w-5 text-amber-400" />
          </span>
          بنك الأسئلة
        </h1>
        <p className="text-zinc-400 text-sm mt-2 ml-[52px]">
          أسئلة اختيار من متعدد ومقالية بإجاباتها، لكل محاضرة.
        </p>
      </div>

      {quizzes.length === 0 ? (
        <p className="text-sm text-zinc-500">البنك لسه فاضي.</p>
      ) : (
        <div className="grid gap-3">
          {quizzes.map((quiz) => (
            <Link
              key={quiz.id}
              href={`/quiz/bank/${quiz.id}`}
              className="flex items-center justify-between gap-4 rounded-xl border border-zinc-800 bg-zinc-900/40 px-4 py-3 hover:border-amber-500/40 transition-colors"
            >
              <span className="min-w-0">
                <span className="block text-sm text-zinc-100 truncate" dir="auto">
                  {quiz.title}
                </span>
                <span className="block text-[11px] text-zinc-500">
                  {quiz.question_count} سؤال{quiz.author ? ` · ${quiz.author}` : ""}
                </span>
              </span>
              <ArrowRight className="h-4 w-4 text-zinc-500 shrink-0 rotate-180" />
            </Link>
          ))}
        </div>
      )}
    </div>
  );
}
