"use client";

import { useState } from "react";
import Link from "next/link";
import {
  ArrowLeft,
  ArrowRight,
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
  initialTab?: Tab;
}

type Tab = "explain" | "files" | "video" | "quiz";

function youtubeEmbed(url: string): string | null {
  const match = url.match(/(?:youtu\.be\/|v=)([\w-]{6,})/);
  return match ? `https://www.youtube.com/embed/${match[1]}` : null;
}

export function LessonView({
  subjectSlug,
  subjectName,
  lesson,
  materials,
  quiz,
  prevNumber,
  nextNumber,
  initialTab,
}: Props) {
  const [tab, setTab] = useState<Tab>(
    initialTab ?? (lesson.summary_md ? "explain" : materials.length ? "files" : "quiz")
  );

  const tabs: { id: Tab; label: string; icon: typeof FileText; count?: number }[] = [
    { id: "explain", label: "الشرح", icon: Sparkles },
    { id: "files", label: "الملفات", icon: FileText, count: materials.length },
    { id: "video", label: "فيديو", icon: PlayCircle },
    { id: "quiz", label: "أسئلة الدرس", icon: HelpCircle, count: quiz?.question_count ?? 0 },
  ];

  return (
    <div className="space-y-5">
      <div>
        <Link
          href={`/materials/${subjectSlug}`}
          className="inline-flex items-center gap-1 text-xs text-zinc-500 hover:text-zinc-300"
        >
          <ArrowRight className="h-3.5 w-3.5" /> {subjectName}
        </Link>
        <div className="mt-2 flex items-center gap-2">
          <span className="rounded-md border border-violet-500/30 bg-violet-500/10 px-2 py-0.5 text-[11px] font-mono text-violet-300">
            L{lesson.code ?? lesson.number}
          </span>
          <h1 className="text-xl font-bold text-white" dir="auto">
            {lesson.title}
          </h1>
        </div>
      </div>

      <div className="flex flex-wrap gap-2">
        {tabs.map((item) => {
          const active = tab === item.id;
          return (
            <button
              key={item.id}
              type="button"
              onClick={() => setTab(item.id)}
              className={`inline-flex items-center gap-2 rounded-full border px-3.5 py-1.5 text-xs transition-all duration-200 ${
                active
                  ? "border-violet-500/40 bg-violet-500/15 text-violet-200"
                  : "border-zinc-800 text-zinc-400 hover:border-zinc-700 hover:text-zinc-200"
              }`}
            >
              <item.icon className="h-3.5 w-3.5" />
              {item.label}
              {typeof item.count === "number" && (
                <span className="text-[10px] text-zinc-500">{item.count}</span>
              )}
            </button>
          );
        })}
      </div>

      <div key={tab} className="study-fade">
        {tab === "explain" && (
          <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-5">
            {lesson.summary_md ? (
              <div className="space-y-3 text-sm leading-7 text-zinc-300" dir="auto">
                {lesson.summary_md.split(/\n{2,}/).map((paragraph, index) => (
                  <p key={index} className="whitespace-pre-wrap">
                    {paragraph}
                  </p>
                ))}
              </div>
            ) : (
              <p className="text-sm text-zinc-500">الشرح لسه ما اتكتبش للدرس ده.</p>
            )}
          </div>
        )}

        {tab === "files" && (
          <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-4">
            {materials.length === 0 ? (
              <p className="text-sm text-zinc-500 py-6 text-center">مفيش ملفات للدرس ده لسه.</p>
            ) : (
              <MaterialsList materials={materials} />
            )}
          </div>
        )}

        {tab === "video" && (
          <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-4">
            {lesson.video_url ? (
              youtubeEmbed(lesson.video_url) ? (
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
              )
            ) : (
              <p className="text-sm text-zinc-500 py-6 text-center">مفيش فيديو للدرس ده لسه.</p>
            )}
          </div>
        )}

        {tab === "quiz" && (
          <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-4">
            {quiz && quiz.questions.length > 0 ? (
              <>
                {quiz.attribution && (
                  <p className="mb-4 text-[11px] text-zinc-500" dir="rtl">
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
                          الموقع
                        </a>
                      </>
                    )}
                  </p>
                )}
                <QuizBankPlayer questions={quiz.questions} />
              </>
            ) : (
              <p className="text-sm text-zinc-500 py-6 text-center">مفيش أسئلة للدرس ده لسه.</p>
            )}
          </div>
        )}
      </div>

      <div className="flex items-center justify-between border-t border-zinc-800 pt-4">
        {prevNumber ? (
          <Link
            href={`/materials/${subjectSlug}/l/${prevNumber}`}
            className="inline-flex items-center gap-1.5 text-xs text-zinc-400 hover:text-zinc-200 transition-colors"
          >
            <ArrowRight className="h-3.5 w-3.5" /> الدرس السابق
          </Link>
        ) : (
          <span />
        )}
        {nextNumber ? (
          <Link
            href={`/materials/${subjectSlug}/l/${nextNumber}`}
            className="inline-flex items-center gap-1.5 text-xs text-zinc-400 hover:text-zinc-200 transition-colors"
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
