import Link from "next/link";
import { notFound } from "next/navigation";
import { ArrowRight, FileCheck, GraduationCap, PlayCircle } from "lucide-react";
import { requireAuthWithProfile } from "@/services/auth.service";
import {
  getLessons,
  getSubjectBySlug,
  getSubjectMaterials,
  getSubjectQuestionStats,
  getSubjectVideos,
} from "@/services/material.service";
import { LessonGrid } from "@/components/materials/lesson-grid";
import { MaterialsList } from "@/components/materials/materials-list";
import { VideoList } from "@/components/materials/video-list";
import { BidiText } from "@/components/bidi";

export const metadata = {
  title: "Subject | AntiDrive",
  robots: { index: false, follow: false },
};

export default async function SubjectMaterialsPage({
  params,
}: {
  params: Promise<{ slug: string }>;
}) {
  await requireAuthWithProfile();

  const { slug } = await params;
  const subject = await getSubjectBySlug(slug);
  if (!subject) notFound();

  const [lessons, subjectMaterials, stats, videos] = await Promise.all([
    getLessons(subject.id),
    getSubjectMaterials(subject.id),
    getSubjectQuestionStats(subject.id),
    getSubjectVideos(subject.id),
  ]);

  // Describe only what this subject's exam really draws from its own bank.
  const examParts: string[] = [];
  if (stats.mcq > 0) examParts.push(`${Math.min(20, stats.mcq)} اختياري وصح/غلط`);
  if (stats.code > 0) examParts.push("سؤال كود");
  if (stats.essay > 0) examParts.push(`${Math.min(2, stats.essay) === 1 ? "سؤال" : "سؤالين"} علّل`);

  return (
    <div className="space-y-6 max-w-5xl mx-auto">
      <div>
        <Link
          href="/materials"
          className="inline-flex items-center gap-1 text-xs text-zinc-500 hover:text-zinc-300"
        >
          <ArrowRight className="h-3.5 w-3.5" /> كل المواد
        </Link>
        <BidiText as="h1" text={subject.name} className="mt-2 text-2xl font-bold text-white" />
        <p className="text-zinc-400 text-sm mt-1">
          {lessons.length} درس · {stats.total} سؤال في البنك ({stats.mcq} اختياري وصح/غلط{stats.code ? ` + ${stats.code} كود` : ""}{stats.essay ? ` + ${stats.essay} علّل` : ""})
        </p>
      </div>

      <Link
        href={`/materials/${slug}/exam`}
        className="flex items-center justify-between gap-4 rounded-2xl border border-violet-500/30 bg-gradient-to-l from-violet-600/20 to-violet-500/5 px-5 py-4 transition-colors hover:border-violet-500/60"
      >
        <div className="flex items-center gap-3">
          <span className="h-10 w-10 rounded-xl bg-violet-500/15 border border-violet-500/30 flex items-center justify-center">
            <GraduationCap className="h-5 w-5 text-violet-300" />
          </span>
          <div>
            <p className="text-sm font-semibold text-white">امتحان كامل</p>
            <p className="text-xs text-zinc-400 mt-0.5">
              {examParts.join(" + ")}، عشوائي من كل الدروس، بتصحيح فوري ومؤقت 30 دقيقة.
            </p>
          </div>
        </div>
        <span className="text-xs text-violet-300 shrink-0">ابدأ ←</span>
      </Link>

      <section className="space-y-3">
        <h2 className="text-sm font-semibold text-zinc-300">الدروس</h2>
        <LessonGrid subjectSlug={slug} lessons={lessons} />
      </section>

      {videos.length > 0 && (
        <section className="space-y-3">
          <h2 className="flex items-center gap-2 text-sm font-semibold text-zinc-300">
            <PlayCircle className="h-4 w-4 text-zinc-500" />
            فيديوهات المادة
          </h2>
          <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-3 sm:p-4">
            <VideoList videos={videos} subjectLevel />
          </div>
        </section>
      )}

      {subjectMaterials.length > 0 && (
        <section className="space-y-3">
          <h2 className="flex items-center gap-2 text-sm font-semibold text-zinc-300">
            <FileCheck className="h-4 w-4 text-zinc-500" />
            امتحانات وملفات على مستوى المادة
          </h2>
          <MaterialsList materials={subjectMaterials} />
        </section>
      )}
    </div>
  );
}
