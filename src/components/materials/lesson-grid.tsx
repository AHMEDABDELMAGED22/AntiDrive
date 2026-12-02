import Link from "next/link";
import { ArrowLeft, FileText, HelpCircle, PlayCircle } from "lucide-react";
import type { LessonWithStats } from "@/lib/types";
import { BidiText } from "@/components/bidi";

interface Props {
  subjectSlug: string;
  lessons: LessonWithStats[];
}

export function LessonGrid({ subjectSlug, lessons }: Props) {
  if (lessons.length === 0) {
    return (
      <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-8 text-center">
        <p className="text-sm text-zinc-400">لسه مفيش دروس متضافة للمادة دي.</p>
      </div>
    );
  }

  return (
    <div className="grid gap-2.5 sm:grid-cols-2 lg:grid-cols-3">
      {lessons.map((lesson) => (
        <Link
          key={lesson.id}
          href={`/materials/${subjectSlug}/l/${lesson.number}`}
          className="group flex flex-col justify-between rounded-xl border border-zinc-800 bg-zinc-900/40 px-3 py-2.5 transition-all duration-200 hover:-translate-y-0.5 hover:border-violet-500/40 sm:px-3.5 sm:py-3"
        >
          <div>
            <div className="flex items-center justify-between gap-2">
              <span className="text-[10px] font-mono text-violet-400">L{lesson.code ?? lesson.number}</span>
              <ArrowLeft className="h-3 w-3 text-zinc-600 transition-transform duration-200 group-hover:-translate-x-0.5 group-hover:text-zinc-400" />
            </div>
            <BidiText
              as="h3"
              text={lesson.title}
              className="mt-1 text-[13px] font-medium leading-5 text-zinc-100 line-clamp-2"
            />
          </div>

          <div className="mt-2 flex items-center gap-2.5 overflow-hidden text-[10.5px] text-zinc-500">
            <span className="flex shrink-0 items-center gap-1">
              <FileText className="h-3 w-3" /> {lesson.file_count}
            </span>
            <span className="flex shrink-0 items-center gap-1">
              <HelpCircle className="h-3 w-3" /> {lesson.question_count}
            </span>
            {lesson.video_url && (
              <span className="flex shrink-0 items-center gap-1">
                <PlayCircle className="h-3 w-3" /> فيديو
              </span>
            )}
          </div>
        </Link>
      ))}
    </div>
  );
}
