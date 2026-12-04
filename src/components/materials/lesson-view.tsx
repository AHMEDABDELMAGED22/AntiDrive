"use client";

import { useState } from "react";
import Link from "next/link";
import {
  ArrowLeft,
  ArrowRight,
  ChevronDown,
  FileText,
  FlaskConical,
  HelpCircle,
  PlayCircle,
  PenLine,
  Sparkles,
  Target,
} from "lucide-react";
import { MaterialsList } from "@/components/materials/materials-list";
import { SaDiagrams } from "@/components/materials/sa-diagrams";
import { SummaryView } from "@/components/materials/summary-view";
import { BidiText } from "@/components/bidi";
import { VideoList } from "@/components/materials/video-list";
import { QuizBankPlayer } from "@/components/quiz/quiz-bank-player";
import type { Lesson, LessonQuiz, LessonVideo, Material } from "@/lib/types";
import type { LessonWrittenQuestion } from "@/lib/written-types";

interface Props {
  subjectSlug: string;
  subjectName: string;
  lesson: Lesson;
  materials: Material[];
  quiz: LessonQuiz | null;
  lessonVideos: LessonVideo[];
  subjectVideos: LessonVideo[];
  prevNumber: number | null;
  nextNumber: number | null;
  writtenQuestions?: LessonWrittenQuestion[];
}

/** Where the practical side of a subject lives, so a lesson can hand the student over to it. */
const SUBJECT_LAB: Record<string, { href: string; label: string; blurb: string }> = {
  "operating-systems-it303": {
    href: "/labs/os",
    label: "لابات نظم التشغيل",
    blurb: "نفّذ أوامر النظام بإيدك، اكتب الخوارزمية، وشوف النتيجة.",
  },
  "kotlin-it301": {
    href: "/labs/kotlin",
    label: "لابات Kotlin",
    blurb: "اكتب البرنامج بنفسك وشغّله وشوف الـ console.",
  },
  "advanced-database-it304": {
    href: "/labs/db",
    label: "لابات قواعد البيانات",
    blurb: "اكتب استعلامات SQL على بيانات حقيقية وشوف النتيجة.",
  },
  "advanced-web-it351": {
    href: "/labs/web",
    label: "لابات الويب",
    blurb: "اكتب HTML و CSS و JavaScript وشوف الصفحة بتتغير.",
  },
};

function SectionTitle({
  icon: Icon,
  children,
  count,
}: {
  icon: typeof FileText;
  children: React.ReactNode;
  count?: number;
}) {
  return (
    <h2 className="flex items-center gap-2 text-[13px] font-semibold text-zinc-300">
      <Icon className="h-4 w-4 text-zinc-500" />
      {children}
      {typeof count === "number" && (
        <span className="rounded-md border border-zinc-800 px-1.5 py-0.5 text-[10px] font-mono text-zinc-500">
          {count}
        </span>
      )}
    </h2>
  );
}

export function LessonView({
  subjectSlug,
  subjectName,
  lesson,
  materials,
  quiz,
  lessonVideos,
  subjectVideos,
  prevNumber,
  nextNumber,
  writtenQuestions,
}: Props) {
  const [selfTestOpen, setSelfTestOpen] = useState(false);
  const questionCount = quiz?.question_count ?? 0;
  const lab = SUBJECT_LAB[subjectSlug];

  return (
    <div className="space-y-4 sm:space-y-5">
      <div>
        <Link
          href={`/materials/${subjectSlug}`}
          className="inline-flex items-center gap-1 text-xs text-zinc-500 hover:text-zinc-300"
        >
          <ArrowRight className="h-3.5 w-3.5" /> {subjectName}
        </Link>
        <div className="mt-2 flex min-w-0 items-start gap-2">
          <span className="mt-0.5 rounded-md border border-violet-500/30 bg-violet-500/10 px-2 py-0.5 text-[11px] font-mono text-violet-300">
            L{lesson.code ?? lesson.number}
          </span>
          <BidiText
            as="h1"
            text={lesson.title}
            className="min-w-0 break-words text-lg font-bold leading-7 text-white sm:text-xl"
          />
        </div>
        <div className="mt-1.5 flex flex-wrap items-center gap-x-3 gap-y-1 text-[11px] text-zinc-500">
          <span>{materials.length} ملف</span>
          <span className="text-zinc-700">·</span>
          <span>{questionCount} سؤال</span>
          {questionCount > 0 && (
            <>
              <span className="text-zinc-700">·</span>
              <a href="#lesson-quiz" className="text-violet-400 hover:text-violet-300">
                ابدأ الأسئلة ↓
              </a>
            </>
          )}
          {lessonVideos.length > 0 && (
            <>
              <span className="text-zinc-700">·</span>
              <a href="#lesson-video" className="text-violet-400 hover:text-violet-300">
                فيديو الشرح ↓
              </a>
            </>
          )}
        </div>
      </div>

      {lesson.summary_md && (
        <section className="space-y-2">
          <SectionTitle icon={Sparkles}>الشرح</SectionTitle>
          <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-4">
            <SummaryView markdown={lesson.summary_md} />
            <SaDiagrams subjectSlug={subjectSlug} lessonNumber={String(Number(lesson.number))} />
          </div>
        </section>
      )}

      {(lessonVideos.length > 0 || subjectVideos.length > 0) && (
        <section id="lesson-video" className="scroll-mt-20 space-y-2">
          <SectionTitle icon={PlayCircle}>فيديو الشرح</SectionTitle>
          <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-3 sm:p-4">
            {lessonVideos.length > 0 && <VideoList videos={lessonVideos} />}
            {subjectVideos.length > 0 && (
              <div className={lessonVideos.length > 0 ? "mt-4 border-t border-zinc-800 pt-3" : ""}>
                {lessonVideos.length > 0 && (
                  <p className="mb-2 text-[11px] text-zinc-500">فيديوهات على مستوى المادة</p>
                )}
                <VideoList videos={subjectVideos} subjectLevel />
              </div>
            )}
          </div>
        </section>
      )}

      <section id="lesson-quiz" className="scroll-mt-20 space-y-2">
        <SectionTitle icon={HelpCircle} count={questionCount || undefined}>
          أسئلة الدرس
        </SectionTitle>
        <div className="overflow-hidden rounded-2xl border border-violet-500/30 bg-gradient-to-l from-violet-600/10 via-violet-600/5 to-transparent">
          {questionCount > 0 && quiz && quiz.questions.length > 0 ? (
            <div className="p-3 sm:p-4">
              {quiz.attribution && (
                <p className="mb-3 text-[11px] text-zinc-500" dir="rtl">
                  {quiz.attribution}
                  {quiz.source_url && (
                    <>
                      {" · "}
                      <a
                        href={quiz.source_url}
                        target="_blank"
                        rel="noopener noreferrer"
                        className="text-violet-400 underline hover:text-violet-300"
                      >
                        الموقع
                      </a>
                    </>
                  )}
                </p>
              )}
              <QuizBankPlayer questions={quiz.questions} />
            </div>
          ) : (
            <p className="p-4 text-center text-sm text-zinc-500">
              الأسئلة لسه ما اتضافتش للدرس ده.
            </p>
          )}
        </div>
      </section>

      {questionCount > 0 && quiz && quiz.questions.length > 0 && (
        <section className="space-y-2">
          <SectionTitle icon={Target}>اختبر نفسك</SectionTitle>
          <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-4">
            <div className="flex items-start justify-between gap-3">
              <div className="min-w-0">
                <p className="text-sm font-semibold text-white">نفس الأسئلة، بترتيب مختلف وبدون إجابات</p>
                <p className="mt-1 text-[11px] leading-6 text-zinc-400">
                  جاوب من غير ما تشوف الإجابة النموذجية، وبعدها اكشف الإجابة وقارن.
                </p>
              </div>
              <button
                type="button"
                onClick={() => setSelfTestOpen((open) => !open)}
                className="inline-flex shrink-0 items-center gap-1.5 rounded-xl border border-violet-500/40 bg-violet-500/10 px-3.5 py-2 text-xs font-semibold text-violet-200 hover:bg-violet-500/20"
              >
                {selfTestOpen ? "اقفل" : "ابدأ"}
                <ChevronDown
                  className={`h-3.5 w-3.5 transition-transform ${selfTestOpen ? "rotate-180" : ""}`}
                />
              </button>
            </div>
            {selfTestOpen && (
              <div className="mt-4 border-t border-zinc-800 pt-4">
                <QuizBankPlayer questions={quiz.questions} mode="test" />
              </div>
            )}
          </div>
        </section>
      )}

      {writtenQuestions && writtenQuestions.length > 0 && (
        <section id="lesson-written" className="scroll-mt-20 space-y-2">
          <SectionTitle icon={PenLine} count={writtenQuestions.length}>
            أسئلة مقالية من الامتحانات
          </SectionTitle>
          <div className="space-y-2">
            {writtenQuestions.map((item) => (
              <Link
                key={item.id}
                href={`/written/${item.paper_id}#q-${item.id}`}
                className="flex items-start justify-between gap-3 rounded-2xl border border-sky-500/25 bg-sky-500/5 p-3.5 transition-colors hover:border-sky-400/50"
              >
                <span className="min-w-0">
                  <span className="mb-1 flex flex-wrap items-center gap-1.5">
                    <span className="rounded-md border border-zinc-700 bg-zinc-950 px-1.5 py-0.5 text-[10px] text-zinc-300">
                      {item.paper_label}
                    </span>
                    {item.number && (
                      <span className="rounded-md border border-zinc-700 bg-zinc-950 px-1.5 py-0.5 text-[10px] text-zinc-300">
                        {item.number}
                      </span>
                    )}
                    {item.marks !== null && (
                      <span className="rounded-md border border-amber-500/30 bg-amber-500/10 px-1.5 py-0.5 text-[10px] text-amber-200">
                        {item.marks} درجة
                      </span>
                    )}
                    {item.answered && (
                      <span className="rounded-md border border-emerald-500/30 bg-emerald-500/10 px-1.5 py-0.5 text-[10px] text-emerald-200">
                        جاوبت
                      </span>
                    )}
                  </span>
                  <span className="block text-[13px] leading-6 text-zinc-200" dir="auto">
                    {item.prompt}
                  </span>
                </span>
                <ArrowLeft className="mt-1 h-4 w-4 shrink-0 text-sky-300" />
              </Link>
            ))}
          </div>
        </section>
      )}

      {lab && (
        <section className="space-y-2">
          <SectionTitle icon={FlaskConical}>التدريب العملي</SectionTitle>
          <Link
            href={`${lab.href}?lesson=${lesson.number}`}
            className="flex items-center justify-between gap-3 rounded-2xl border border-emerald-500/30 bg-emerald-500/5 p-4 transition-colors hover:border-emerald-400/50"
          >
            <div className="min-w-0">
              <p className="text-sm font-semibold text-white">{lab.label}</p>
              <p className="mt-1 text-[11px] leading-6 text-zinc-400">{lab.blurb}</p>
            </div>
            <ArrowLeft className="h-4 w-4 shrink-0 text-emerald-300" />
          </Link>
        </section>
      )}

      <section className="space-y-2">
        <SectionTitle icon={FileText} count={materials.length}>
          الملفات
        </SectionTitle>
        <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-3 sm:p-4">
          {materials.length === 0 ? (
            <p className="py-5 text-center text-sm text-zinc-500">مفيش ملفات للدرس ده لسه.</p>
          ) : (
            <MaterialsList materials={materials} />
          )}
        </div>
      </section>

      <div className="flex items-center justify-between gap-3 border-t border-zinc-800 pt-3">
        {prevNumber ? (
          <Link
            href={`/materials/${subjectSlug}/l/${prevNumber}`}
            className="inline-flex items-center gap-1.5 py-1 text-xs text-zinc-400 transition-colors hover:text-zinc-200"
          >
            <ArrowRight className="h-3.5 w-3.5" /> الدرس السابق
          </Link>
        ) : (
          <span />
        )}
        {nextNumber ? (
          <Link
            href={`/materials/${subjectSlug}/l/${nextNumber}`}
            className="inline-flex items-center gap-2 rounded-xl bg-violet-500 px-4 py-2.5 text-xs font-semibold text-white transition-colors hover:bg-violet-400"
          >
            الدرس التالي <ArrowLeft className="h-3.5 w-3.5" />
          </Link>
        ) : (
          <span />
        )}
      </div>
    </div>
  );
}
