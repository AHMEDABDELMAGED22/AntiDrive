import Link from "next/link";
import { notFound } from "next/navigation";
import { ArrowRight } from "lucide-react";
import { requireAuthWithProfile } from "@/services/auth.service";
import { getQuizBank } from "@/services/material.service";
import { QuizBankPlayer } from "@/components/quiz/quiz-bank-player";
import { BidiText } from "@/components/bidi";

export const metadata = {
  title: "Quiz bank | AntiDrive",
  robots: { index: false, follow: false },
};

export default async function QuizBankDetailPage({
  params,
}: {
  params: Promise<{ quizId: string }>;
}) {
  await requireAuthWithProfile();

  const { quizId } = await params;
  const quiz = await getQuizBank(quizId);
  if (!quiz) notFound();

  return (
    <div className="space-y-6 max-w-4xl mx-auto">
      <div>
        <Link href="/quiz/bank" className="inline-flex items-center gap-1 text-xs text-zinc-500 hover:text-zinc-300">
          <ArrowRight className="h-3.5 w-3.5" /> بنك الأسئلة
        </Link>
        <BidiText as="h1" text={quiz.title} className="mt-2 text-xl font-bold text-white" />
        {quiz.attribution && (
          <p className="mt-2 text-xs text-zinc-500" dir="rtl">
            {quiz.attribution}
            {quiz.source_url && (
              <>
                {" · "}
                <a
                  href={quiz.source_url}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="text-violet-400 hover:text-violet-300 underline"
                >
                  الموقع الأصلي
                </a>
              </>
            )}
          </p>
        )}
      </div>

      <QuizBankPlayer questions={quiz.questions} />
    </div>
  );
}
