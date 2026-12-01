import type {
  GradeSubject,
  Lesson,
  LessonQuiz,
  LessonWithStats,
  Material,
  MaterialKind,
  Profile,
  QuizBankSummary,
  QuizQuestionRecord,
  StudySubject,
} from "@/lib/types";
import { DEMO_QUESTION_ROWS } from "@/lib/demo-data";

/** Local preview mode — set NEXT_PUBLIC_DEMO_DATA=1 to render with sample content. */
export function isDemoMode(): boolean {
  return process.env.NEXT_PUBLIC_DEMO_DATA === "1";
}

export const DEMO_PROFILE: Profile = {
  id: "demo-user",
  full_name: "أحمد عبد المجيد",
  role: "admin",
  avatar_url: null,
  is_active: true,
  created_at: "2026-01-01T00:00:00.000Z",
  updated_at: "2026-01-01T00:00:00.000Z",
  student_code: null,
};

const OS_ID = "demo-subject-os";
const KOTLIN_ID = "demo-subject-kotlin";
const SA_ID = "demo-subject-sa";
const ADB_ID = "demo-subject-adb";
const AWD_ID = "demo-subject-awd";

/** OS lessons as they are taught: 3 and 4 are one lecture. */
const DEMO_LESSON_DEFS: { number: number; code: string | null; title: string; files: number }[] = [
  { number: 1, code: null, title: "Intro, Computer Organization & Interrupts", files: 5 },
  { number: 2, code: null, title: "System Types, Services, System Calls & Structure", files: 4 },
  {
    number: 3,
    code: "3&4",
    title: "Processes — States, PCB, Scheduling & IPC + تابع (Scheduling & IPC)",
    files: 6,
  },
  { number: 5, code: null, title: "Threads & Multithreading Models", files: 4 },
  { number: 6, code: null, title: "CPU Scheduling", files: 5 },
  { number: 7, code: null, title: "Process Synchronization", files: 4 },
  { number: 8, code: null, title: "Deadlocks", files: 3 },
];

/** Questions of the merged lesson 3&4 come from lecture 3 only. */
const DEMO_QUESTION_ROWS_ACTIVE = DEMO_QUESTION_ROWS.filter((row) => row.lesson !== 4);

export const DEMO_SUBJECTS: StudySubject[] = [
  {
    id: OS_ID,
    slug: "operating-systems-it303",
    name: "Operating Systems — IT303",
    lesson_count: DEMO_LESSON_DEFS.length,
    file_count: 34,
    question_count: DEMO_QUESTION_ROWS_ACTIVE.length,
  },
  {
    id: KOTLIN_ID,
    slug: "kotlin-it301",
    name: "Kotlin & Android — IT301",
    lesson_count: 6,
    file_count: 20,
    question_count: 0,
  },
  {
    id: SA_ID,
    slug: "system-analysis-it302",
    name: "System Analysis — IT302",
    lesson_count: 6,
    file_count: 20,
    question_count: 0,
  },
  {
    id: ADB_ID,
    slug: "advanced-databases-it304",
    name: "Advanced Databases — IT304",
    lesson_count: 6,
    file_count: 28,
    question_count: 0,
  },
  {
    id: AWD_ID,
    slug: "advanced-web-it351",
    name: "Advanced Web Development — IT351",
    lesson_count: 13,
    file_count: 54,
    question_count: 0,
  },
];

export const DEMO_SUBJECTS_BARE: GradeSubject[] = DEMO_SUBJECTS.map(({ id, slug, name }) => ({
  id,
  slug,
  name,
}));

export const DEMO_LESSONS: LessonWithStats[] = DEMO_LESSON_DEFS.map((def) => ({
  id: `demo-lesson-os-${def.number}`,
  subject_id: OS_ID,
  number: def.number,
  code: def.code,
  title: def.title,
  summary_md:
    def.number === 1
      ? "الدرس ده بيغطي فكرة الـ OS كوسيط، مكونات الكمبيوتر، والـ interrupts وأنواعها.\n\nأهم نقطة: الفرق بين الـ user mode والـ kernel mode، وإن كل trap أو interrupt بيحوّل التحكم للـ kernel."
      : null,
  video_url: def.number === 1 ? "https://www.youtube.com/watch?v=dQw4w9WgXcQ" : null,
  sort_order: def.number,
  created_at: "2026-12-02T00:00:00.000Z",
  updated_at: "2026-12-02T00:00:00.000Z",
  file_count: def.files,
  question_count: DEMO_QUESTION_ROWS_ACTIVE.filter((row) => row.lesson === def.number).length,
}));

function material(input: {
  id: string;
  subject_id: string;
  lesson_id: string | null;
  kind: MaterialKind;
  title: string;
  description?: string | null;
  size?: number;
  mime?: string | null;
  sort?: number;
}): Material {
  return {
    id: input.id,
    subject_id: input.subject_id,
    lesson_id: input.lesson_id,
    kind: input.kind,
    title: input.title,
    description: input.description ?? null,
    storage_path: `demo/${input.id}.pdf`,
    external_url: null,
    body_md: null,
    mime_type: input.mime ?? "application/pdf",
    size_bytes: input.size ?? 3_400_000,
    sort_order: input.sort ?? 1,
    created_by: "demo-user",
    created_at: "2026-12-02T00:00:00.000Z",
    updated_at: "2026-12-02T00:00:00.000Z",
  };
}

export const DEMO_MATERIALS: Material[] = [
  material({
    id: "demo-mat-l1-slides",
    subject_id: OS_ID,
    lesson_id: "demo-lesson-os-1",
    kind: "slides",
    title: "Lecture 1 — Intro, Computer Organization & Interrupts",
    description: "سلايدات المحاضرة الأولى كاملة (22 صفحة).",
    size: 4_182_000,
    sort: 1,
  }),
  material({
    id: "demo-mat-l1-section",
    subject_id: OS_ID,
    lesson_id: "demo-lesson-os-1",
    kind: "section",
    title: "Lab 01 — Hardware, Boot & Task Manager",
    description: "سكشن عملي: مكونات الجهاز، خطوات الـ boot، ومراقبة الأداء.",
    size: 2_040_000,
    sort: 2,
  }),
  material({
    id: "demo-mat-l1-summary",
    subject_id: OS_ID,
    lesson_id: "demo-lesson-os-1",
    kind: "summary",
    title: "ملخص الدرس الأول",
    description: "ملخص صفحتين قبل الامتحان.",
    size: 612_000,
    sort: 3,
  }),
  material({
    id: "demo-mat-l1-note",
    subject_id: OS_ID,
    lesson_id: "demo-lesson-os-1",
    kind: "note",
    title: "نقط الواجب",
    description: "الحاجات اللي أكيد بتيجي في الامتحان.",
    mime: null,
    size: 0,
    sort: 4,
  }),
  material({
    id: "demo-mat-l2-slides",
    subject_id: OS_ID,
    lesson_id: "demo-lesson-os-2",
    kind: "slides",
    title: "Lecture 2 — System Types, Services & System Calls",
    size: 3_920_000,
    sort: 1,
  }),
  material({
    id: "demo-mat-l2-section",
    subject_id: OS_ID,
    lesson_id: "demo-lesson-os-2",
    kind: "section",
    title: "Lab 02 — PowerShell & Task Manager",
    size: 1_780_000,
    sort: 2,
  }),
  material({
    id: "demo-mat-l3-slides",
    subject_id: OS_ID,
    lesson_id: "demo-lesson-os-3",
    kind: "slides",
    title: "Lecture 3&4 — Processes, PCB & Scheduling",
    size: 4_610_000,
    sort: 1,
  }),
  material({
    id: "demo-mat-l5-slides",
    subject_id: OS_ID,
    lesson_id: "demo-lesson-os-5",
    kind: "slides",
    title: "Lecture 5 — Threads & Multithreading Models",
    size: 3_310_000,
    sort: 1,
  }),
  material({
    id: "demo-mat-l6-slides",
    subject_id: OS_ID,
    lesson_id: "demo-lesson-os-6",
    kind: "slides",
    title: "Lecture 6 — CPU Scheduling",
    size: 4_020_000,
    sort: 1,
  }),
  material({
    id: "demo-mat-l7-slides",
    subject_id: OS_ID,
    lesson_id: "demo-lesson-os-7",
    kind: "slides",
    title: "Lecture 7 — Process Synchronization",
    size: 3_760_000,
    sort: 1,
  }),
  material({
    id: "demo-mat-l8-slides",
    subject_id: OS_ID,
    lesson_id: "demo-lesson-os-8",
    kind: "slides",
    title: "Lecture 8 — Deadlocks",
    size: 3_180_000,
    sort: 1,
  }),
  material({
    id: "demo-mat-exam-mid",
    subject_id: OS_ID,
    lesson_id: null,
    kind: "exam",
    title: "امتحان MID — 2024/2025",
    description: "امتحان نص السنة بالسؤال والدرجات.",
    size: 890_000,
    sort: 1,
  }),
  material({
    id: "demo-mat-exam-final-2024",
    subject_id: OS_ID,
    lesson_id: null,
    kind: "exam",
    title: "امتحان FINAL — 2023/2024",
    description: "نسخة كاملة مع نموذج الإجابة.",
    size: 1_120_000,
    sort: 2,
  }),
  material({
    id: "demo-mat-exam-final-2023",
    subject_id: OS_ID,
    lesson_id: null,
    kind: "exam",
    title: "امتحان FINAL — 2022/2023",
    size: 1_040_000,
    sort: 3,
  }),
];

export const DEMO_QUESTIONS: QuizQuestionRecord[] = DEMO_QUESTION_ROWS_ACTIVE.map((row) => ({
  id: row.id,
  quiz_id: row.quiz_id,
  kind: row.kind,
  question: row.question,
  options: row.options,
  answer: row.answer,
  explanation: row.explanation,
  sort_order: row.sort_order,
}));

export const DEMO_QUIZ_BANKS: QuizBankSummary[] = DEMO_LESSON_DEFS.map((def) => ({
  id: `demo-quiz-os-${def.number}`,
  subject_id: OS_ID,
  lesson_id: `demo-lesson-os-${def.number}`,
  covers_lessons: [def.number],
  title: `OS — L${def.code ?? def.number}: ${def.title}`,
  author: "Dr. Ali Ahmed",
  source_url: "https://ali-aahmed.github.io/OperatingSystemsLab/",
  attribution: "الأسئلة من موقع دكتور المادة علي أحمد — مستخدمة بإذنه.",
  question_count: DEMO_QUESTION_ROWS_ACTIVE.filter((row) => row.lesson === def.number).length,
}));

export function demoLessonQuiz(lessonNumber: number): LessonQuiz | null {
  const summary = DEMO_QUIZ_BANKS.find((quiz) => quiz.covers_lessons?.includes(lessonNumber));
  if (!summary) return null;
  return {
    ...summary,
    questions: DEMO_QUESTION_ROWS_ACTIVE.filter((row) => row.lesson === lessonNumber).map((row) => ({
      id: row.id,
      quiz_id: row.quiz_id,
      kind: row.kind,
      question: row.question,
      options: row.options,
      answer: row.answer,
      explanation: row.explanation,
      sort_order: row.sort_order,
    })),
  };
}

export function demoLesson(subjectId: string, number: number): Lesson | null {
  return DEMO_LESSONS.find((lesson) => lesson.subject_id === subjectId && lesson.number === number) ?? null;
}
