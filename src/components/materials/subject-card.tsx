import Link from "next/link";
import { BookOpen, FileText, HelpCircle } from "lucide-react";
import type { StudySubject } from "@/lib/types";

interface Props {
  subject: StudySubject;
}

export function SubjectCard({ subject }: Props) {
  return (
    <Link
      href={`/materials/${subject.slug}`}
      className="group rounded-2xl border border-zinc-800 bg-zinc-900/50 p-5 transition-all duration-200 hover:-translate-y-0.5 hover:border-violet-500/40 hover:bg-zinc-900"
    >
      <div className="flex items-start justify-between gap-3">
        <div className="h-10 w-10 rounded-xl bg-violet-500/10 border border-violet-500/20 flex items-center justify-center shrink-0">
          <BookOpen className="h-5 w-5 text-violet-400" />
        </div>
        <span className="text-xs text-zinc-500 font-mono">{subject.lesson_count} درس</span>
      </div>

      <h3 className="mt-4 text-base font-semibold text-white group-hover:text-violet-300 transition-colors">
        {subject.name}
      </h3>

      <div className="mt-4 flex flex-wrap gap-3 text-[11px] text-zinc-400">
        <span className="flex items-center gap-1">
          <FileText className="h-3.5 w-3.5" /> {subject.file_count} ملف
        </span>
        <span className="flex items-center gap-1">
          <HelpCircle className="h-3.5 w-3.5" /> {subject.question_count} سؤال
        </span>
      </div>
    </Link>
  );
}
