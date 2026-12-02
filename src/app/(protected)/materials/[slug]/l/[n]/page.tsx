import { notFound } from "next/navigation";
import { requireAuthWithProfile } from "@/services/auth.service";
import {
  getLessonMaterials,
  getLessonQuiz,
  getLessonVideos,
  getLessonWithSubject,
  getLessons,
} from "@/services/material.service";
import { LessonView } from "@/components/materials/lesson-view";
import { getLessonWrittenQuestions } from "@/services/written.service";

export const metadata = {
  title: "Lesson | AntiDrive",
  robots: { index: false, follow: false },
};

export default async function LessonPage({
  params,
}: {
  params: Promise<{ slug: string; n: string }>;
}) {
  await requireAuthWithProfile();

  const { slug, n } = await params;
  const number = Number(n);
  if (!Number.isFinite(number)) notFound();

  const found = await getLessonWithSubject(slug, number);
  if (!found) notFound();

  const { subject, lesson } = found;

  const [materials, quiz, lessons, videos, writtenQuestions] = await Promise.all([
    getLessonMaterials(lesson.id),
    getLessonQuiz(subject.id, lesson.id, lesson.number),
    getLessons(subject.id),
    getLessonVideos(subject.id, lesson.id),
    getLessonWrittenQuestions(lesson.id),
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
        lessonVideos={videos.lessonVideos}
        subjectVideos={videos.subjectVideos}
        prevNumber={prevNumber}
        nextNumber={nextNumber}
        writtenQuestions={writtenQuestions}
      />
    </div>
  );
}
