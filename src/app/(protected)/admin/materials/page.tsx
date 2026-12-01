import Link from "next/link";
import { ArrowRight, FolderOpen, GraduationCap } from "lucide-react";
import { requireAdmin } from "@/services/auth.service";
import { getLessons, getStudySubjects, getSubjectMaterials } from "@/services/material.service";
import {
  DeleteLessonButton,
  DeleteMaterialButton,
  LessonForm,
  MaterialForm,
} from "@/components/materials/material-form";

export const metadata = {
  title: "Materials admin | AntiDrive",
  robots: { index: false, follow: false },
};

export default async function AdminMaterialsPage() {
  await requireAdmin();

  const subjects = await getStudySubjects();
  const grouped = await Promise.all(
    subjects.map(async (subject) => ({
      subject,
      lessons: await getLessons(subject.id),
      materials: await getSubjectMaterials(subject.id),
    }))
  );

  const lessonOptions = grouped.flatMap(({ lessons }) =>
    lessons.map((lesson) => ({
      id: lesson.id,
      subject_id: lesson.subject_id,
      number: lesson.number,
      title: lesson.title,
    }))
  );

  return (
    <div className="space-y-6 max-w-5xl mx-auto">
      <div>
        <Link href="/admin" className="inline-flex items-center gap-1 text-xs text-zinc-500 hover:text-zinc-300">
          <ArrowRight className="h-3.5 w-3.5" /> لوحة التحكم
        </Link>
        <h1 className="mt-2 text-2xl font-bold text-white flex items-center gap-3">
          <span className="h-10 w-10 rounded-xl bg-violet-500/10 border border-violet-500/20 flex items-center justify-center">
            <FolderOpen className="h-5 w-5 text-violet-400" />
          </span>
          إدارة المذاكرة
        </h1>
        <p className="text-zinc-400 text-sm mt-2 ml-[52px]">
          كل درس له ملفاته وأسئلته. الملفات اللي على مستوى المادة (زي الامتحانات القديمة) بتتحدد بدون درس.
        </p>
      </div>

      <LessonForm subjects={subjects} />
      <MaterialForm subjects={subjects} lessons={lessonOptions} />

      <div className="space-y-4">
        {grouped.map(({ subject, lessons, materials }) => (
          <section key={subject.id} className="rounded-2xl border border-zinc-800 bg-zinc-900/40">
            <header className="flex items-center justify-between px-4 py-3 border-b border-zinc-800">
              <h2 className="text-sm font-semibold text-white" dir="auto">
                {subject.name}
              </h2>
              <span className="text-xs text-zinc-500 font-mono">
                {lessons.length} درس · {materials.length} ملف
              </span>
            </header>

            {lessons.length === 0 && materials.length === 0 ? (
              <p className="px-4 py-4 text-xs text-zinc-500">فاضية.</p>
            ) : (
              <div className="divide-y divide-zinc-800">
                {lessons.map((lesson) => (
                  <div key={lesson.id} className="flex items-center gap-3 px-4 py-2.5">
                    <span className="w-12 shrink-0 font-mono text-[11px] text-violet-400">
                      L{lesson.code ?? lesson.number}
                    </span>
                    <span className="flex-1 min-w-0 text-sm text-zinc-200 truncate" dir="auto">
                      {lesson.title}
                    </span>
                    <span className="text-[11px] text-zinc-500 shrink-0">
                      {lesson.file_count} ملف · {lesson.question_count} سؤال
                    </span>
                    <DeleteLessonButton lessonId={lesson.id} />
                  </div>
                ))}

                {materials.map((material) => (
                  <div key={material.id} className="flex items-center gap-3 px-4 py-2.5 bg-zinc-900/40">
                    <span className="w-12 shrink-0 text-[10px] uppercase tracking-wider text-zinc-500">
                      {material.kind}
                    </span>
                    <span className="flex-1 min-w-0 text-sm text-zinc-200 truncate" dir="auto">
                      {material.title}
                    </span>
                    <span className="flex items-center gap-1 text-[11px] text-zinc-500 shrink-0">
                      <GraduationCap className="h-3 w-3" /> على مستوى المادة
                    </span>
                    <DeleteMaterialButton materialId={material.id} />
                  </div>
                ))}
              </div>
            )}
          </section>
        ))}
      </div>
    </div>
  );
}
