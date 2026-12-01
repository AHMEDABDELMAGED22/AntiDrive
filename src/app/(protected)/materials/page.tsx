import Link from "next/link";
import { BookOpen, Library } from "lucide-react";
import { requireAuthWithProfile } from "@/services/auth.service";
import { getStudySubjects } from "@/services/material.service";
import { SubjectCard } from "@/components/materials/subject-card";

export const metadata = {
  title: "Study materials | AntiDrive",
  description: "Materials, lectures, sections and past exams per subject.",
  robots: { index: false, follow: false },
};

export default async function MaterialsPage() {
  await requireAuthWithProfile();
  const subjects = await getStudySubjects();
  const withContent = subjects.filter((subject) => subject.lesson_count > 0 || subject.file_count > 0);

  return (
    <div className="space-y-6 max-w-6xl mx-auto">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-bold text-white flex items-center gap-3">
            <span className="h-10 w-10 rounded-xl bg-violet-500/10 border border-violet-500/20 flex items-center justify-center">
              <BookOpen className="h-5 w-5 text-violet-400" />
            </span>
            المواد
          </h1>
          <p className="text-zinc-400 text-sm mt-2 ml-[52px]">
            محاضرات، سكشن، امتحانات سنين سابقة وملخصات — لكل مادة في مكان واحد.
          </p>
        </div>

        <Link
          href="/quiz/bank"
          className="inline-flex items-center gap-2 rounded-xl border border-zinc-800 bg-zinc-900/60 px-4 py-2 text-sm text-zinc-300 hover:border-violet-500/40 hover:text-white transition-colors"
        >
          <Library className="h-4 w-4" />
          بنك الأسئلة
        </Link>
      </div>

      {withContent.length === 0 ? (
        <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-10 text-center">
          <p className="text-sm text-zinc-400">
            لسه مفيش مواد مرفوعة. الأدمن يرفع الملفات من لوحة التحكم.
          </p>
        </div>
      ) : (
        <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
          {withContent.map((subject) => (
            <SubjectCard key={subject.id} subject={subject} />
          ))}
        </div>
      )}
    </div>
  );
}
