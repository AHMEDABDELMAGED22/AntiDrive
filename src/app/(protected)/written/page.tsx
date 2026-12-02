import Link from "next/link";
import { ArrowLeft, ArrowRight, PenLine } from "lucide-react";
import { requireAuthWithProfile } from "@/services/auth.service";
import { getWrittenSubjects } from "@/services/written.service";

export const metadata = {
  title: "الأسئلة المقالية | AntiDrive",
  robots: { index: false, follow: false },
};

export default async function WrittenPage() {
  await requireAuthWithProfile();
  const subjects = await getWrittenSubjects();

  const totalQuestions = subjects.reduce((sum, group) => sum + group.question_count, 0);

  return (
    <div className="mx-auto max-w-4xl space-y-6">
      <div>
        <Link href="/materials" className="inline-flex items-center gap-1 text-xs text-zinc-500 hover:text-zinc-300">
          <ArrowRight className="h-3.5 w-3.5" /> المواد
        </Link>
        <h1 className="mt-2 flex items-center gap-3 text-2xl font-bold text-white">
          <span className="flex h-10 w-10 items-center justify-center rounded-xl border border-sky-500/20 bg-sky-500/10">
            <PenLine className="h-5 w-5 text-sky-400" />
          </span>
          الأسئلة المقالية
        </h1>
        <p className="ml-[52px] mt-2 text-sm text-zinc-400">
          أسئلة من أوراق الامتحانات الرسمية. تكتب إجابتك في مساحة كتابة، وبعدها تفتح الإجابة النموذجية وتقارن
          نقطة بنقطة.
        </p>
      </div>

      {subjects.length === 0 ? (
        <p className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-6 text-center text-sm text-zinc-500">
          الأوراق لسه ما اتضافتش.
        </p>
      ) : (
        <>
          <p className="text-[11px] text-zinc-500">
            {subjects.length} مواد · {totalQuestions} سؤال مقالي
          </p>

          <div className="space-y-4">
            {subjects.map((group) => (
              <section key={group.subject_id} className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-4">
                <div className="flex items-center justify-between gap-3">
                  <h2 className="text-sm font-semibold text-white" dir="auto">
                    {group.subject_name}
                  </h2>
                  <span className="text-[11px] text-zinc-500">{group.question_count} سؤال</span>
                </div>
                <div className="mt-3 grid gap-2">
                  {group.papers.map((paper) => (
                    <Link
                      key={paper.id}
                      href={`/written/${paper.id}`}
                      className="flex items-center justify-between gap-3 rounded-xl border border-zinc-800 bg-zinc-950/50 px-3.5 py-2.5 transition-colors hover:border-sky-500/40"
                    >
                      <span className="min-w-0">
                        <span className="block truncate text-[13px] text-zinc-100" dir="auto">
                          {paper.label}
                        </span>
                        <span className="block text-[11px] text-zinc-500">
                          {paper.question_count} سؤال
                          {paper.marks_total !== null ? ` · ${paper.marks_total} درجة` : ""}
                          {paper.duration ? ` · ${paper.duration}` : ""}
                        </span>
                      </span>
                      <ArrowLeft className="h-4 w-4 shrink-0 text-zinc-500" />
                    </Link>
                  ))}
                </div>
              </section>
            ))}
          </div>
        </>
      )}
    </div>
  );
}
