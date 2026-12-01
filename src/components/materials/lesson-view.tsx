"use client";

import { useState } from "react";
import Link from "next/link";
import {
  ArrowLeft,
  ArrowRight,
  ChevronDown,
  FileText,
  HelpCircle,
  PlayCircle,
  Sparkles,
} from "lucide-react";
import { MaterialsList } from "@/components/materials/materials-list";
import { QuizBankPlayer } from "@/components/quiz/quiz-bank-player";
import type { Lesson, LessonQuiz, Material } from "@/lib/types";

interface Props {
  subjectSlug: string;
  subjectName: string;
  lesson: Lesson;
  materials: Material[];
  quiz: LessonQuiz | null;
  prevNumber: number | null;
  nextNumber: number | null;
}

function youtubeEmbed(url: string): string | null {
  const match = url.match(/(?:youtu\.be\/|v=)([\w-]{6,})/);
  return match ? `https://www.youtube.com/embed/${match[1]}` : null;
}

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
  prevNumber,
  nextNumber,
}: Props) {
  const [quizOpen, setQuizOpen] = useState(false);
  const questionCount = quiz?.question_count ?? 0;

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
          <h1 className="min-w-0 break-words text-lg font-bold leading-7 text-white sm:text-xl" dir="auto">
            {lesson.title}
          </h1>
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
        </div>
      </div>

      {lesson.summary_md && (
        <section className="space-y-2">
          <SectionTitle icon={Sparkles}>الشرح</SectionTitle>
          <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-4">
            <div className="space-y-3 text-[13px] leading-7 text-zinc-300 sm:text-sm" dir="auto">
              {lesson.summary_md.split(/\n{2,}/).map((paragraph, index) => (
                <p key={index} className="whitespace-pre-wrap">
                  {paragraph}
                </p>
              ))}
            </div>
          </div>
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

      <section id="lesson-quiz" className="scroll-mt-20 space-y-2">
        <SectionTitle icon={HelpCircle}>أسئلة الدرس</SectionTitle>
        <div className="overflow-hidden rounded-2xl border border-violet-500/30 bg-gradient-to-l from-violet-600/15 via-violet-600/5 to-transparent">
          <div className="flex items-center justify-between gap-3 p-4 sm:p-5">
            <div className="flex min-w-0 items-center gap-3">
              <span className="flex h-10 w-10 shrink-0 items-center justify-center rounded-xl border border-violet-500/30 bg-violet-500/15">
                <HelpCircle className="h-5 w-5 text-violet-300" />
              </span>
              <div className="min-w-0">
                <p className="text-sm font-semibold text-white">أسئلة الدرس</p>
                <p className="mt-0.5 text-[11px] text-zinc-400">
                  {questionCount > 0
                    ? `${questionCount} سؤال · تصحيح فوري`
                    : "الأسئلة لسه ما اتضافتش للدرس ده"}
                </p>
              </div>
            </div>
            {questionCount > 0 && (
              <button
                type="button"
                onClick={() => setQuizOpen((open) => !open)}
                className="inline-flex shrink-0 items-center gap-1.5 rounded-xl bg-violet-500 px-3.5 py-2 text-xs font-semibold text-white transition-colors hover:bg-violet-400"
              >
                {quizOpen ? "اقفل" : "ابدأ"}
                <ChevronDown
                  className={`h-3.5 w-3.5 transition-transform ${quizOpen ? "rotate-180" : ""}`}
                />
              </button>
            )}
          </div>

          {quizOpen && quiz && quiz.questions.length > 0 && (
            <div className="border-t border-violet-500/20 bg-zinc-950/40 p-3 sm:p-4">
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
          )}
        </div>
      </section>

      {lesson.video_url && (
        <section className="space-y-2">
          <SectionTitle icon={PlayCircle}>فيديو</SectionTitle>
          <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-3 sm:p-4">
            {youtubeEmbed(lesson.video_url) ? (
              <div className="aspect-video w-full overflow-hidden rounded-xl border border-zinc-800">
                <iframe
                  src={youtubeEmbed(lesson.video_url) as string}
                  title={lesson.title}
                  allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture"
                  allowFullScreen
                  className="h-full w-full"
                />
              </div>
            ) : (
              <a
                href={lesson.video_url}
                target="_blank"
                rel="noopener noreferrer"
                className="inline-flex items-center gap-2 text-sm text-violet-300 hover:text-violet-200"
              >
                <PlayCircle className="h-4 w-4" /> افتح الفيديو
              </a>
            )}
          </div>
        </section>
      )}

      <div className="flex items-center justify-between border-t border-zinc-800 pt-3">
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
            className="inline-flex items-center gap-1.5 py-1 text-xs text-zinc-400 transition-colors hover:text-zinc-200"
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
