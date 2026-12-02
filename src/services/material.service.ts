"use server";

import { createClient } from "@/lib/supabase/server";
import { createAdminClient } from "@/lib/supabase/admin";
import { MATERIALS_BUCKET } from "@/lib/constants";
import {
  DEMO_LESSONS,
  DEMO_VIDEOS,
  DEMO_MATERIALS,
  DEMO_QUESTIONS,
  DEMO_ALL_QUIZ_BANKS,
  DEMO_WEB_QUIZ,
  DEMO_SUBJECTS,
  DEMO_SUBJECTS_BARE,
  demoLesson,
  demoLessonQuiz,
  isDemoMode,
} from "@/lib/demo";
import type { VideoKind,
  Lesson,
  LessonVideo,
  LessonQuiz,
  LessonWithStats,
  Material,
  MaterialKind,
  QuizBankSummary,
  QuizQuestionRecord,
  StudySubject,
} from "@/lib/types";

const SUBJECT_ORDER = [
  "kotlin-it301",
  "system-analysis-it302",
  "operating-systems-it303",
  "advanced-database-it304",
  "advanced-web-it351",
];

function sortSubjects<T extends { slug: string }>(subjects: T[]): T[] {
  return [...subjects].sort((a, b) => {
    const ai = SUBJECT_ORDER.indexOf(a.slug);
    const bi = SUBJECT_ORDER.indexOf(b.slug);
    return (ai === -1 ? 99 : ai) - (bi === -1 ? 99 : bi);
  });
}

/* ---------- Subjects ---------- */

export async function getStudySubjects(): Promise<StudySubject[]> {
  if (isDemoMode()) return DEMO_SUBJECTS;

  const supabase = await createClient();

  const [subjectsRes, lessonsRes, materialsRes, questionsRes] = await Promise.all([
    supabase.from("grade_subjects").select("id, slug, name"),
    supabase.from("lessons").select("id, subject_id"),
    supabase.from("materials").select("subject_id"),
    supabase.from("quiz_questions").select("quiz_id, quizzes(subject_id)"),
  ]);

  const { data: subjects, error } = subjectsRes;
  if (error || !subjects) return [];

  const lessons = lessonsRes.data;
  const materials = materialsRes.data;
  const questions = questionsRes.data;

  const lessonCount = new Map<string, number>();
  for (const lesson of lessons ?? []) {
    lessonCount.set(lesson.subject_id, (lessonCount.get(lesson.subject_id) ?? 0) + 1);
  }

  const fileCount = new Map<string, number>();
  for (const material of materials ?? []) {
    fileCount.set(material.subject_id, (fileCount.get(material.subject_id) ?? 0) + 1);
  }

  const questionCount = new Map<string, number>();
  for (const row of questions ?? []) {
    const subjectId = (row as { quizzes?: { subject_id?: string } }).quizzes?.subject_id;
    if (!subjectId) continue;
    questionCount.set(subjectId, (questionCount.get(subjectId) ?? 0) + 1);
  }

  return sortSubjects(
    subjects.map((subject) => ({
      ...subject,
      lesson_count: lessonCount.get(subject.id) ?? 0,
      file_count: fileCount.get(subject.id) ?? 0,
      question_count: questionCount.get(subject.id) ?? 0,
    }))
  );
}

export async function getSubjectBySlug(slug: string) {
  if (isDemoMode()) return DEMO_SUBJECTS_BARE.find((subject) => subject.slug === slug) ?? null;

  const supabase = await createClient();
  const { data } = await supabase
    .from("grade_subjects")
    .select("id, slug, name")
    .eq("slug", slug)
    .maybeSingle();
  return data;
}

/* ---------- Lessons ---------- */

export async function getLessons(subjectId: string): Promise<LessonWithStats[]> {
  if (isDemoMode()) return DEMO_LESSONS.filter((lesson) => lesson.subject_id === subjectId);

  const supabase = await createClient();

  const [lessonsRes, materialsRes, quizzesRes] = await Promise.all([
    supabase
      .from("lessons")
      .select("*")
      .eq("subject_id", subjectId)
      .order("sort_order", { ascending: true })
      .order("number", { ascending: true }),
    supabase.from("materials").select("lesson_id").eq("subject_id", subjectId),
    supabase
      .from("quizzes")
      .select("lesson_id, covers_lessons, quiz_questions(count)")
      .eq("subject_id", subjectId),
  ]);

  const { data: lessons, error } = lessonsRes;
  if (error || !lessons) return [];

  const materials = materialsRes.data;
  const quizzes = quizzesRes.data;

  const filesByLesson = new Map<string, number>();
  for (const material of materials ?? []) {
    if (!material.lesson_id) continue;
    filesByLesson.set(material.lesson_id, (filesByLesson.get(material.lesson_id) ?? 0) + 1);
  }

  const questionsByLesson = new Map<string, number>();
  for (const quiz of quizzes ?? []) {
    const count = Number(
      (quiz as { quiz_questions?: { count?: number }[] }).quiz_questions?.[0]?.count ?? 0
    );
    const covered: number[] = quiz.covers_lessons ?? [];
    for (const lesson of lessons) {
      const applies = quiz.lesson_id === lesson.id || covered.includes(Number(lesson.number));
      if (!applies) continue;
      questionsByLesson.set(lesson.id, (questionsByLesson.get(lesson.id) ?? 0) + count);
    }
  }

  return lessons.map((lesson) => ({
    ...(lesson as Lesson),
    file_count: filesByLesson.get(lesson.id) ?? 0,
    question_count: questionsByLesson.get(lesson.id) ?? 0,
  }));
}

/* ---------- Videos ---------- */

/** Lesson videos plus the subject-level ones (lesson_id NULL) as fallback. */
export async function getLessonVideos(
  subjectId: string,
  lessonId: string
): Promise<{ lessonVideos: LessonVideo[]; subjectVideos: LessonVideo[] }> {
  if (isDemoMode()) {
    return {
      lessonVideos: DEMO_VIDEOS.filter((video) => video.lesson_id === lessonId),
      subjectVideos: DEMO_VIDEOS.filter((video) => video.lesson_id === null),
    };
  }

  const supabase = await createClient();
  const { data } = await supabase
    .from("lesson_videos")
    .select("id, subject_id, lesson_id, title, url, provider, kind, source, sort_order")
    .eq("subject_id", subjectId)
    .order("sort_order", { ascending: true });

  const rows = (data ?? []) as LessonVideo[];

  // Per-topic links: one specific video per topic, each with a one-line description.
  const { data: links } = await supabase
    .from("lesson_video_links")
    .select("id, subject_id, lesson_id, title, description, url, provider, sort_order")
    .eq("subject_id", subjectId)
    .order("sort_order", { ascending: true });

  const linked: LessonVideo[] = ((links ?? []) as {
    id: string;
    subject_id: string;
    lesson_id: string;
    title: string;
    description: string | null;
    url: string;
    provider: string;
    sort_order: number;
  }[]).map((row) => ({
    id: row.id,
    subject_id: row.subject_id,
    lesson_id: row.lesson_id,
    title: row.title,
    url: row.url,
    provider: row.provider,
    kind: "explain" as VideoKind,
    source: "Batch-Knowledge-Base",
    sort_order: row.sort_order,
    description: row.description,
  }));

  return {
    lessonVideos: [
      ...linked.filter((v) => v.lesson_id === lessonId),
      ...rows.filter((v) => v.lesson_id === lessonId),
    ],
    subjectVideos: rows.filter((video) => video.lesson_id === null),
  };
}

export async function getSubjectVideos(subjectId: string): Promise<LessonVideo[]> {
  if (isDemoMode()) return DEMO_VIDEOS.filter((video) => video.lesson_id === null);

  const supabase = await createClient();
  const { data } = await supabase
    .from("lesson_videos")
    .select("id, subject_id, lesson_id, title, url, provider, kind, source, sort_order")
    .eq("subject_id", subjectId)
    .is("lesson_id", null)
    .order("sort_order", { ascending: true });

  return (data ?? []) as LessonVideo[];
}

/** Lesson + its subject in one round trip (lesson pages need both). */
export async function getLessonWithSubject(
  slug: string,
  number: number
): Promise<{ subject: { id: string; slug: string; name: string }; lesson: Lesson } | null> {
  if (isDemoMode()) {
    const subject = DEMO_SUBJECTS_BARE.find((item) => item.slug === slug);
    if (!subject) return null;
    const lesson = demoLesson(subject.id, number);
    return lesson ? { subject, lesson } : null;
  }

  const supabase = await createClient();
  const { data } = await supabase
    .from("lessons")
    .select("*, grade_subjects!inner(id, slug, name)")
    .eq("grade_subjects.slug", slug)
    .eq("number", number)
    .maybeSingle();

  if (!data) return null;
  const { grade_subjects: subject, ...lesson } = data as Lesson & {
    grade_subjects: { id: string; slug: string; name: string };
  };
  return { subject, lesson: lesson as Lesson };
}

export async function getLesson(subjectId: string, number: number): Promise<Lesson | null> {
  if (isDemoMode()) return demoLesson(subjectId, number);

  const supabase = await createClient();
  const { data } = await supabase
    .from("lessons")
    .select("*")
    .eq("subject_id", subjectId)
    .eq("number", number)
    .maybeSingle();
  return (data as Lesson) ?? null;
}

export async function createLesson(input: {
  subject_id: string;
  number: number;
  code?: string | null;
  title: string;
  summary_md?: string | null;
  video_url?: string | null;
}): Promise<Lesson> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("lessons")
    .insert({
      subject_id: input.subject_id,
      number: input.number,
      code: input.code || null,
      title: input.title,
      summary_md: input.summary_md || null,
      video_url: input.video_url || null,
      sort_order: Math.round(input.number),
    })
    .select("*")
    .single();

  if (error || !data) throw new Error(error?.message ?? "Could not create lesson");
  return data as Lesson;
}

export async function deleteLesson(id: string): Promise<void> {
  const supabase = await createClient();
  const { error } = await supabase.from("lessons").delete().eq("id", id);
  if (error) throw new Error(error.message);
}

/* ---------- Materials ---------- */

export async function getLessonMaterials(lessonId: string): Promise<Material[]> {
  if (isDemoMode()) return DEMO_MATERIALS.filter((material) => material.lesson_id === lessonId);

  const supabase = await createClient();
  const { data, error } = await supabase
    .from("materials")
    .select("*")
    .eq("lesson_id", lessonId)
    .order("kind")
    .order("sort_order", { ascending: true })
    .order("title", { ascending: true });

  if (error || !data) return [];
  return data as Material[];
}

/** Subject-level materials: past exams, summaries, links (lesson_id is NULL). */
export async function getSubjectMaterials(subjectId: string): Promise<Material[]> {
  if (isDemoMode())
    return DEMO_MATERIALS.filter(
      (material) => material.subject_id === subjectId && material.lesson_id === null
    );

  const supabase = await createClient();
  const { data, error } = await supabase
    .from("materials")
    .select("*")
    .eq("subject_id", subjectId)
    .is("lesson_id", null)
    .order("kind")
    .order("sort_order", { ascending: true })
    .order("title", { ascending: true });

  if (error || !data) return [];
  return data as Material[];
}

export async function createMaterial(input: {
  subject_id: string;
  lesson_id?: string | null;
  kind: MaterialKind;
  title: string;
  description?: string | null;
  external_url?: string | null;
  body_md?: string | null;
  storage_path?: string | null;
  mime_type?: string | null;
  size_bytes?: number;
  sort_order?: number;
  created_by: string;
}): Promise<Material> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("materials")
    .insert({
      subject_id: input.subject_id,
      lesson_id: input.lesson_id ?? null,
      kind: input.kind,
      title: input.title,
      description: input.description || null,
      external_url: input.external_url || null,
      body_md: input.body_md || null,
      storage_path: input.storage_path || null,
      mime_type: input.mime_type || null,
      size_bytes: input.size_bytes ?? 0,
      sort_order: input.sort_order ?? 0,
      created_by: input.created_by,
    })
    .select("*")
    .single();

  if (error || !data) throw new Error(error?.message ?? "Could not save material");
  return data as Material;
}

export async function uploadMaterialFile(params: {
  subjectSlug: string;
  kind: MaterialKind;
  file: File;
}): Promise<{ storage_path: string; mime_type: string; size_bytes: number }> {
  const admin = createAdminClient();
  const safeName = params.file.name.replace(/[^\w.\-]+/g, "_");
  const storagePath = `${params.subjectSlug}/${params.kind}/${Date.now()}_${safeName}`;

  const { error } = await admin.storage
    .from(MATERIALS_BUCKET)
    .upload(storagePath, params.file, {
      cacheControl: "3600",
      upsert: false,
      contentType: params.file.type || "application/octet-stream",
    });

  if (error) throw new Error(error.message);

  return {
    storage_path: storagePath,
    mime_type: params.file.type || "application/octet-stream",
    size_bytes: params.file.size,
  };
}

export async function deleteMaterial(id: string): Promise<void> {
  const admin = createAdminClient();

  const { data: material } = await admin
    .from("materials")
    .select("storage_path")
    .eq("id", id)
    .maybeSingle();

  if (material?.storage_path) {
    await admin.storage.from(MATERIALS_BUCKET).remove([material.storage_path]);
  }

  const { error } = await admin.from("materials").delete().eq("id", id);
  if (error) throw new Error(error.message);
}

export async function getMaterialDownloadUrl(id: string): Promise<string | null> {
  const supabase = await createClient();

  const { data: material } = await supabase
    .from("materials")
    .select("storage_path, external_url")
    .eq("id", id)
    .maybeSingle();

  if (!material) return null;
  if (!material.storage_path) return material.external_url ?? null;

  const { data, error } = await supabase.storage
    .from(MATERIALS_BUCKET)
    .createSignedUrl(material.storage_path, 3600);

  if (error || !data) return null;
  return data.signedUrl;
}

/* ---------- Quiz bank ---------- */

function toQuestions(rows: unknown): QuizQuestionRecord[] {
  return (rows ?? []) as QuizQuestionRecord[];
}

/** One quiz with its questions, by id. */
export async function getQuizBank(quizId: string): Promise<LessonQuiz | null> {
  if (isDemoMode()) {
    const summary = DEMO_ALL_QUIZ_BANKS.find((quiz) => quiz.id === quizId);
    if (!summary) return null;
    if (summary.id === DEMO_WEB_QUIZ.id) return DEMO_WEB_QUIZ;
    const lessonNumber = summary.covers_lessons?.[0];
    return lessonNumber ? demoLessonQuiz(lessonNumber, summary.subject_id) : { ...summary, questions: [] };
  }

  const supabase = await createClient();

  const { data: quiz } = await supabase
    .from("quizzes")
    .select("id, subject_id, lesson_id, covers_lessons, title, author, source_url, attribution")
    .eq("id", quizId)
    .maybeSingle();

  if (!quiz) return null;

  const { data: questions } = await supabase
    .from("quiz_questions")
    .select("id, quiz_id, kind, question, options, answer, explanation, difficulty, code_snippet, language, rubric, sort_order")
    .eq("quiz_id", quizId)
    .order("sort_order", { ascending: true });

  return {
    ...(quiz as Omit<LessonQuiz, "questions" | "question_count">),
    question_count: questions?.length ?? 0,
    questions: toQuestions(questions),
  };
}

/** Questions that belong to a lesson: its own quiz, plus quizzes that cover it. */
export async function getLessonQuiz(
  subjectId: string,
  lessonId: string,
  lessonNumber: number
): Promise<LessonQuiz | null> {
  if (isDemoMode()) return demoLessonQuiz(lessonNumber, subjectId);

  const supabase = await createClient();

  const select =
    "id, subject_id, lesson_id, covers_lessons, title, author, source_url, attribution, quiz_questions(id, quiz_id, kind, question, options, answer, explanation, difficulty, code_snippet, language, rubric, sort_order)";

  // Scoped to the subject: every subject has its own lesson 1, 2, 3...,
  // so an unscoped covers_lessons match would return another subject's quiz.
  const { data: exact } = await supabase
    .from("quizzes")
    .select(select)
    .eq("subject_id", subjectId)
    .eq("lesson_id", lessonId)
    .order("sort_order", { referencedTable: "quiz_questions", ascending: true })
    .limit(1);

  let quizzes = exact;

  if (!quizzes || quizzes.length === 0) {
    const { data: byCover } = await supabase
      .from("quizzes")
      .select(select)
      .eq("subject_id", subjectId)
      .contains("covers_lessons", [lessonNumber])
      .order("sort_order", { referencedTable: "quiz_questions", ascending: true })
      .limit(1);
    quizzes = byCover;
  }

  const row = quizzes?.[0] as
    | (Omit<LessonQuiz, "questions" | "question_count"> & {
        quiz_questions?: LessonQuiz["questions"];
      })
    | undefined;
  if (!row) return null;

  const { quiz_questions: embedded, ...quiz } = row;
  const questions = embedded ?? [];

  return {
    ...(quiz as Omit<LessonQuiz, "questions" | "question_count">),
    question_count: questions.length,
    questions: toQuestions(questions),
  };
}

/** Question totals for a subject's bank: all questions, split by kind. */
function countByKind(rows: { kind: string }[]) {
  const mcq = rows.filter((row) => row.kind === "mcq" || row.kind === "true_false").length;
  const code = rows.filter((row) => row.kind === "fix_code" || row.kind === "write_code").length;
  const essay = rows.filter((row) => row.kind === "essay").length;
  return { total: rows.length, mcq, code, essay };
}

export async function getSubjectQuestionStats(
  subjectId: string
): Promise<{ total: number; mcq: number; code: number; essay: number }> {
  if (isDemoMode()) {
    return countByKind(DEMO_QUESTIONS);
  }

  const supabase = await createClient();
  const { data: quizzes } = await supabase.from("quizzes").select("id").eq("subject_id", subjectId);
  const ids = (quizzes ?? []).map((quiz) => quiz.id);
  if (ids.length === 0) return { total: 0, mcq: 0, code: 0, essay: 0 };

  const { data: questions } = await supabase
    .from("quiz_questions")
    .select("kind")
    .in("quiz_id", ids);

  return countByKind(questions ?? []);
}

/** Every question of a subject — used to build the full exam. */
export async function getSubjectQuestions(subjectId: string): Promise<QuizQuestionRecord[]> {
  if (isDemoMode()) return DEMO_QUESTIONS;

  const supabase = await createClient();

  const { data: quizzes } = await supabase.from("quizzes").select("id").eq("subject_id", subjectId);
  const ids = (quizzes ?? []).map((quiz) => quiz.id);
  if (ids.length === 0) return [];

  const { data: questions } = await supabase
    .from("quiz_questions")
    .select("id, quiz_id, kind, question, options, answer, explanation, difficulty, code_snippet, language, rubric, sort_order")
    .in("quiz_id", ids)
    .order("sort_order", { ascending: true });

  return toQuestions(questions);
}

export async function getQuizBanks(): Promise<QuizBankSummary[]> {
  if (isDemoMode()) return DEMO_ALL_QUIZ_BANKS;

  const supabase = await createClient();

  const { data: quizzes, error } = await supabase
    .from("quizzes")
    .select("id, subject_id, lesson_id, covers_lessons, title, author, source_url, attribution, quiz_questions(count)")
    .order("lesson_id", { ascending: true });

  if (error || !quizzes) return [];

  return quizzes.map((quiz) => ({
    ...(quiz as Omit<QuizBankSummary, "question_count">),
    question_count: Number(
      (quiz as { quiz_questions?: { count?: number }[] }).quiz_questions?.[0]?.count ?? 0
    ),
  }));
}
