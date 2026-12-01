import Link from "next/link";
import { notFound } from "next/navigation";
import { ArrowRight, GraduationCap } from "lucide-react";
import { requireAuthWithProfile } from "@/services/auth.service";
import { getSubjectBySlug, getSubjectQuestions } from "@/services/material.service";
import { ExamRunner } from "@/components/quiz/exam-runner";

export const metadata = {
  title: "Full exam | AntiDrive",
  robots: { index: false, follow: false },
};

export default async function FullExamPage({
  params,
}: {
  params: Promise<{ slug: string }>;
}) {
  await requireAuthWithProfile();

  const { slug } = await params;
  const subject = await getSubjectBySlug(slug);
  if (!subject) notFound();

  const questions = await getSubjectQuestions(subject.id);

  return (
    <div className="max-w-4xl mx-auto space-y-5">
      <div>
        <Link
          href={`/materials/${slug}`}
          className="inline-flex items-center gap-1 text-xs text-zinc-500 hover:text-zinc-300"
        >
          <ArrowRight className="h-3.5 w-3.5" /> {subject.name}
        </Link>
        <h1 className="mt-2 flex items-center gap-2 text-xl font-bold text-white">
          <GraduationCap className="h-5 w-5 text-violet-400" />
          امتحان كامل
        </h1>
        <p className="mt-1 text-xs text-zinc-500">
          الأسئلة بتتسحب عشوائي من كل دروس المادة في كل محاولة.
        </p>
      </div>

      <ExamRunner questions={questions} subjectName={subject.name} />
    </div>
  );
}
