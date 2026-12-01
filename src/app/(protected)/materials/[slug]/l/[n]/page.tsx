import { notFound } from "next/navigation";
import { requireAuthWithProfile } from "@/services/auth.service";
import {
  getLesson,
  getLessonMaterials,
  getLessonQuiz,
  getLessons,
  getSubjectBySlug,
} from "@/services/material.service";
import { LessonView } from "@/components/materials/lesson-view";

export const metadata = {
  title: "Lesson | AntiDrive",
  robots: { index: false, follow: false },
};

const TABS = ["explain", "files", "video", "quiz"] as const;

export default async function LessonPage({
  params,
  searchParams,
}: {
  params: Promise<{ slug: string; n: string }>;
  searchParams: Promise<{ tab?: string }>;
}) {
  await requireAuthWithProfile();

  const { slug, n } = await params;
  const { tab } = await searchParams;
  const initialTab = TABS.find((item) => item === tab);
  const number = Number(n);
  if (!Number.isFinite(number)) notFound();

  const subject = await getSubjectBySlug(slug);
  if (!subject) notFound();

  const lesson = await getLesson(subject.id, number);
  if (!lesson) notFound();

  const [materials, quiz, lessons] = await Promise.all([
    getLessonMaterials(lesson.id),
    getLessonQuiz(lesson.id, lesson.number),
    getLessons(subject.id),
  ]);

  const index = lessons.findIndex((item) => item.number === lesson.number);
  const prevNumber = index > 0 ? lessons[index - 1].number : null;
  const nextNumber = index >= 0 && index < lessons.length - 1 ? lessons[index + 1].number : null;

  return (
    <div className="max-w-4xl mx-auto study-fade">
      <LessonView
        subjectSlug={slug}
        subjectName={subject.name}
        lesson={lesson}
        materials={materials}
        quiz={quiz}
        prevNumber={prevNumber}
        nextNumber={nextNumber}
        initialTab={initialTab}
      />
    </div>
  );
}
