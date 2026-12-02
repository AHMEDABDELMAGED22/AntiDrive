import type {
  GradeSubject,
  Lesson,
  LessonQuiz,
  LessonVideo,
  LessonWithStats,
  Material,
  MaterialKind,
  Profile,
  QuizBankSummary,
  QuizQuestionRecord,
  StudySubject,
} from "@/lib/types";
import { DEMO_QUESTION_ROWS } from "@/lib/demo-data";
import { KOTLIN_SUMMARIES } from "@/lib/demo-summaries";
import { DEMO_KOTLIN_L1_QUIZ } from "@/lib/demo-kotlin-quiz";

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

const DEMO_OS_L1_SUMMARY = "## الفكرة في 3 سطور\nنظام التشغيل برنامج وسيط بين المستخدم والهاردوير: بيخلي الجهاز سهل الاستخدام، وبيشغّل برامج المستخدم، وبيوزّع الموارد بعدل.\nالـKernel هو قلبه: بيتحمّل أول حاجة، ويفضل في الـRAM، وبيتحكم في الـCPU والذاكرة والأجهزة.\nالجهاز بيتكلم مع الأطراف بالـcontroller والـdriver، والـCPU بيتقاطع بالـinterrupt.\n\n## المصطلحات\n- **Kernel** — نواة النظام، بتفضل في الذاكرة وبتتحكم في الموارد.\n- **Device controller** — شريحة على الجهاز بتدير شغله وليها buffer.\n- **Device driver** — سوفتوير بيترجم بين النظام والكونترولر.\n- **Interrupt** — إشارة للـCPU معناها «سيب اللي في إيدك واهتم بالأمر ده».\n- **Trap** — interrupt من نوع software، سببه خطأ أو system call.\n- **Interrupt vector** — جدول عناوين الخدمات، فالـCPU بيروح للعنوان على طول.\n- **DMA** — نقل بلوكات كبيرة بين الجهاز والذاكرة من غير تدخّل الـCPU.\n- **Bootstrap** — برنامج في الـROM بيبدأ التشغيل والـRAM فاضية.\n\n## مثال محلول\nمن شرح الدكتور: قراءة ملف كبير من القرص.\n```text\nمن غير DMA:  القرص بيبعت interrupt لكل بايت → آلاف الـ interrupts\nبـDMA:       الـ controller بينقل البلوك كله للذاكرة\n             وبعد ما يخلص بيبعت interrupt واحد\n```\nشرح: الـDMA بيشيل الحمل عن الـCPU، فبدل آلاف الإشارات بتبقى إشارة واحدة في الآخر، والـCPU بيقدر يشتغل في حاجة تانية في الوقت ده.\n\n## نقاط بتيجي في الامتحان\n- وظايف النظام: سهولة الاستخدام، تشغيل البرامج، توزيع الموارد بكفاءة وعدل.\n- الـKernel بيتحمّل أول حاجة ويفضل في الـRAM طول الوقت.\n- المتصفح مش جزء من الـKernel؛ هو application program.\n- الفرق بين hardware interrupt وtrap (software).\n- التخزين هرمي: الأسرع أصغر وأغلى، وكل ما تنزل السعة تكبر والسرعة تقل.";

export const DEMO_VIDEOS: LessonVideo[] = [
  {
    id: "demo-video-os-1",
    subject_id: OS_ID,
    lesson_id: "demo-lesson-os-1",
    title: "بلاي ليست شرح Operating Systems (IT303)",
    url: "https://youtube.com/playlist?list=PLxIvc-MGOs6ib0oK1z9C46DeKd9rRcSMY",
    provider: "youtube",
    kind: "lecture",
    source: "ريبو الدفعة — Batch Knowledge Base",
    sort_order: 1,
  },
];

const DEMO_OS_LESSONS: LessonWithStats[] = DEMO_LESSON_DEFS.map((def) => ({
  id: `demo-lesson-os-${def.number}`,
  subject_id: OS_ID,
  number: def.number,
  code: def.code,
  title: def.title,
  summary_md: def.number === 1 ? DEMO_OS_L1_SUMMARY : null,
  video_url: null,
  sort_order: def.number,
  created_at: "2026-12-02T00:00:00.000Z",
  updated_at: "2026-12-02T00:00:00.000Z",
  file_count: def.files,
  question_count: DEMO_QUESTION_ROWS_ACTIVE.filter((row) => row.lesson === def.number).length,
}));

const DEMO_KOTLIN_LESSON_DEFS: { number: number; title: string; questions: number }[] = [
  { number: 1, title: "Introduction — Data Types and If Statement", questions: 13 },
  { number: 2, title: "Arrays", questions: 12 },
  { number: 3, title: "Functions", questions: 13 },
  { number: 4, title: "Controlling Program Flow", questions: 13 },
  { number: 5, title: "Exception Handling", questions: 13 },
  { number: 6, title: "Collections and Arrays", questions: 13 },
];

const DEMO_KOTLIN_LESSONS: LessonWithStats[] = DEMO_KOTLIN_LESSON_DEFS.map((def) => ({
  id: `demo-lesson-kotlin-${def.number}`,
  subject_id: KOTLIN_ID,
  number: def.number,
  code: null,
  title: def.title,
  summary_md: KOTLIN_SUMMARIES[def.number] ?? null,
  video_url: null,
  sort_order: def.number,
  created_at: "2026-12-02T00:00:00.000Z",
  updated_at: "2026-12-02T00:00:00.000Z",
  file_count: 0,
  question_count: def.questions,
}));

export const DEMO_LESSONS: LessonWithStats[] = [...DEMO_OS_LESSONS, ...DEMO_KOTLIN_LESSONS];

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

/** Demo bank for the web subject: shows every question type in local preview. */
const DEMO_WEB_QUESTIONS: QuizQuestionRecord[] = [
  {
    id: "demo-web-q1",
    quiz_id: "demo-quiz-web-4",
    kind: "mcq",
    question:
      "لما تحوّل عنصر لـflex container بـ display: flex، إيه القيمة الافتراضية لـ flex-direction؟",
    options: ["row", "column", "row-reverse", "column-reverse"],
    answer: "row",
    explanation: "الافتراضي إن العناصر بتترتب في صف واحد في اتجاه الكتابة، يعني row.",
    difficulty: "easy",
    sort_order: 1,
  },
  {
    id: "demo-web-q2",
    quiz_id: "demo-quiz-web-4",
    kind: "true_false",
    question: "القيمة الافتراضية لخاصية position في CSS هي relative.",
    options: ["صح", "غلط"],
    answer: "غلط",
    explanation: "الافتراضي static؛ relative قيمة بتستخدمها لما تحب تحرّك العنصر بالنسبة لمكانه الأصلي.",
    difficulty: "medium",
    sort_order: 2,
  },
  {
    id: "demo-web-q3",
    quiz_id: "demo-quiz-web-4",
    kind: "fix_code",
    question:
      "المينيو دي المفروض تطلع روابط في صف واحد بمسافات متساوية، بس هي طالعة كل رابط تحت التاني.\nصلّح الـCSS باستخدام Flexbox (من غير float).",
    options: null,
    answer: ".menu {\n  display: flex;\n  gap: 8px;\n  align-items: center;\n}",
    explanation: "display: flex بيخلي الأبناء المباشرين flex items في صف واحد، و gap بتظبط المسافة بينهم.",
    difficulty: "medium",
    code_snippet: ".menu {\n  display: block;\n}\n.menu a {\n  float: left;\n  margin-left: 8px;\n}",
    language: "css",
    rubric: [
      { check: "display\\s*:\\s*flex", weight: 40, label: "الكونتينر بقى flex container" },
      { check: "(gap\\s*:|justify-content\\s*:)", weight: 25, label: "في تحكم في المسافات بين العناصر" },
      { check: "float\\s*:", weight: 25, negate: true, label: "مفيش float" },
      { check: "align-items\\s*:", weight: 10, label: "محاذاة رأسية (اختياري)" },
    ],
    sort_order: 3,
  },
  {
    id: "demo-web-q4",
    quiz_id: "demo-quiz-web-4",
    kind: "write_code",
    question:
      "اكتب CSS لصفحة 3 أعمدة باستخدام CSS Grid: عمود جنب بعرض 200px، والمحتوى الرئيسي ياخد باقي المساحة، وعمود إعلانات بعرض 200px، والمسافة بين الأعمدة 20px.",
    options: null,
    answer: ".layout {\n  display: grid;\n  grid-template-columns: 200px 1fr 200px;\n  gap: 20px;\n}",
    explanation: "fr بتوزّع المساحة الفاضلة؛ 1fr في النص معناها المحتوى الرئيسي ياخد اللي فاضل.",
    difficulty: "medium",
    code_snippet: null,
    language: "css",
    rubric: [
      { check: "display\\s*:\\s*grid", weight: 35, label: "استخدم Grid" },
      { check: "grid-template-columns\\s*:[^;]*200px[^;]*1fr[^;]*200px", weight: 40, label: "الأعمدة 200px / 1fr / 200px" },
      { check: "gap\\s*:\\s*20px|grid-gap\\s*:\\s*20px|column-gap\\s*:\\s*20px", weight: 25, label: "مسافة 20px بين الأعمدة" },
    ],
    sort_order: 4,
  },
  {
    id: "demo-web-q5",
    quiz_id: "demo-quiz-web-4",
    kind: "essay",
    question:
      "اشرح الفرق بين addEventListener و onclick لما تربط حدث بزرار، وليه addEventListener أفضل لو عايز أكتر من handler على نفس الحدث.",
    options: null,
    answer:
      "addEventListener(event, function) بيضيف مستمع من غير ما يلغي اللي قبله، فتقدر تضيف أكتر من دالة على نفس الحدث وتشيل واحدة بعدين بـ removeEventListener. أما onclick خاصية واحدة، وأي إسناد جديد بيلغي اللي قبله.",
    explanation: "التصحيح بالكلمات المفتاحية؛ الإجابة اللي ما تجيبش النسبة تتحول لمراجعة يدوية.",
    difficulty: "medium",
    code_snippet: null,
    language: null,
    rubric: [
      { check: "addEventListener\\s*\\(", weight: 30, label: "بيوضح شكل addEventListener" },
      { check: "(أكتر من|اكتر من|متعدد|multiple)", weight: 30, label: "أكتر من handler على نفس الحدث" },
      { check: "(بيلغي|يلغي|overwrit|replace)", weight: 25, label: "onclick بيلغي اللي قبله" },
      { check: "(removeEventListener|فصل|separation)", weight: 15, label: "ميزة إضافية" },
    ],
    sort_order: 5,
  },
];

export const DEMO_WEB_QUIZ: LessonQuiz = {
  id: "demo-quiz-web-4",
  subject_id: AWD_ID,
  lesson_id: null,
  covers_lessons: [4],
  title: "Web — L4: CSS Layout with Flexbox",
  author: "Prof. Moheb Ramzy Girgis",
  source_url: null,
  attribution: "الأسئلة من سلايدات د. محب رمزي جرجس — كلية العلوم، جامعة المنيا.",
  question_count: DEMO_WEB_QUESTIONS.length,
  questions: DEMO_WEB_QUESTIONS,
};

export const DEMO_ALL_QUIZ_BANKS: QuizBankSummary[] = [...DEMO_QUIZ_BANKS, DEMO_WEB_QUIZ];

export function demoLessonQuiz(lessonNumber: number, subjectId?: string): LessonQuiz | null {
  // The demo banks all belong to Operating Systems. Without this guard every
  // subject's lesson 1 (and 2, 3 ...) previewed the OS quiz, which made the
  // question counter show another subject's numbers.
  if (subjectId && subjectId !== OS_ID) {
    return subjectId === KOTLIN_ID && lessonNumber === 1 ? DEMO_KOTLIN_L1_QUIZ : null;
  }
  const summary = DEMO_ALL_QUIZ_BANKS.find((quiz) => quiz.covers_lessons?.includes(lessonNumber));
  if (!summary) return null;
  if (summary.id === DEMO_WEB_QUIZ.id) return DEMO_WEB_QUIZ;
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
