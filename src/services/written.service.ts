"use server";

import { revalidatePath } from "next/cache";
import { createClient } from "@/lib/supabase/server";
import { requireAuthWithProfile } from "@/services/auth.service";
import { isDemoMode } from "@/lib/demo";
import { WRITTEN_SEED } from "@/lib/written-seed";
import type {
  LessonWrittenQuestion,
  WrittenPaper,
  WrittenPaperDetail,
  WrittenQuestion,
  WrittenSubjectGroup,
} from "@/lib/written-types";

/* ---------- demo seed helpers ---------- */

function seedPapers(): WrittenPaper[] {
  return WRITTEN_SEED.papers.map((paper) => ({
    id: paper.id,
    subject_id: paper.subject_id,
    label: paper.label,
    kind: paper.kind,
    academic_year: paper.academic_year ?? null,
    exam_date: paper.exam_date ?? null,
    marks_total: paper.marks_total ?? null,
    duration: paper.duration ?? null,
    source_url: paper.source_url ?? null,
    source_note: paper.source_note ?? null,
    sort_order: paper.sort_order ?? 0,
    subject_name: paper.subject_name,
    subject_slug: paper.subject_slug,
    question_count: WRITTEN_SEED.questions.filter((q) => q.paper_id === paper.id).length,
  }));
}

function seedQuestion(id: string): WrittenQuestion | null {
  const q = WRITTEN_SEED.questions.find((row) => row.id === id);
  if (!q) return null;
  return {
    id: q.id,
    paper_id: q.paper_id,
    lesson_id: q.lesson_id ?? null,
    number: q.number ?? null,
    prompt: q.prompt,
    prompt_extra: q.prompt_extra ?? null,
    marks: q.marks ?? null,
    model_answer: q.model_answer,
    model_answer_extra: q.model_answer_extra ?? null,
    model_answer_note: q.model_answer_note ?? null,
    sort_order: q.sort_order ?? 0,
    checkpoints: q.checkpoints.map((c, i) => ({
      id: c.id,
      label: c.label,
      weight: c.weight ?? 1,
      sort_order: i,
    })),
    my_answer: null,
  };
}

/* ---------- papers ---------- */

/** Every written paper, grouped by subject, with the number of questions in each. */
export async function getWrittenSubjects(): Promise<WrittenSubjectGroup[]> {
  if (isDemoMode()) {
    const papers = seedPapers();
    const groups = new Map<string, WrittenSubjectGroup>();
    for (const paper of papers) {
      const group = groups.get(paper.subject_id) ?? {
        subject_id: paper.subject_id,
        subject_name: paper.subject_name,
        subject_slug: paper.subject_slug,
        papers: [],
        question_count: 0,
      };
      group.papers.push(paper);
      group.question_count += paper.question_count;
      groups.set(paper.subject_id, group);
    }
    return [...groups.values()];
  }

  await requireAuthWithProfile();
  const supabase = await createClient();

  const { data: papers } = await supabase
    .from("written_papers")
    .select("*, grade_subjects(name, slug)")
    .order("sort_order", { ascending: true });

  if (!papers || papers.length === 0) return [];

  const { data: counts } = await supabase.from("written_questions").select("paper_id");
  const countByPaper = new Map<string, number>();
  for (const row of counts ?? []) {
    countByPaper.set(row.paper_id, (countByPaper.get(row.paper_id) ?? 0) + 1);
  }

  const groups = new Map<string, WrittenSubjectGroup>();
  for (const raw of papers as (Record<string, unknown> & {
    grade_subjects?: { name?: string; slug?: string } | null;
  })[]) {
    const paper: WrittenPaper = {
      id: String(raw.id),
      subject_id: String(raw.subject_id),
      label: String(raw.label),
      kind: String(raw.kind ?? "final"),
      academic_year: (raw.academic_year as string | null) ?? null,
      exam_date: (raw.exam_date as string | null) ?? null,
      marks_total: raw.marks_total === null ? null : Number(raw.marks_total),
      duration: (raw.duration as string | null) ?? null,
      source_url: (raw.source_url as string | null) ?? null,
      source_note: (raw.source_note as string | null) ?? null,
      sort_order: Number(raw.sort_order ?? 0),
      subject_name: raw.grade_subjects?.name ?? "مادة",
      subject_slug: raw.grade_subjects?.slug ?? "",
      question_count: countByPaper.get(String(raw.id)) ?? 0,
    };
    const group = groups.get(paper.subject_id) ?? {
      subject_id: paper.subject_id,
      subject_name: paper.subject_name,
      subject_slug: paper.subject_slug,
      papers: [],
      question_count: 0,
    };
    group.papers.push(paper);
    group.question_count += paper.question_count;
    groups.set(paper.subject_id, group);
  }

  return [...groups.values()];
}

/** One paper with its questions, its checklists, and this student's saved answers. */
export async function getWrittenPaper(paperId: string): Promise<WrittenPaperDetail | null> {
  if (isDemoMode()) {
    const paper = seedPapers().find((row) => row.id === paperId);
    if (!paper) return null;
    const questions = WRITTEN_SEED.questions
      .filter((row) => row.paper_id === paperId)
      .map((row) => seedQuestion(row.id))
      .filter((row): row is WrittenQuestion => row !== null);
    return { ...paper, questions };
  }

  const { user } = await requireAuthWithProfile();
  const supabase = await createClient();

  const { data: raw } = await supabase
    .from("written_papers")
    .select("*, grade_subjects(name, slug)")
    .eq("id", paperId)
    .maybeSingle();

  if (!raw) return null;

  const { data: questionRows } = await supabase
    .from("written_questions")
    .select("id, paper_id, lesson_id, number, prompt, prompt_extra, marks, sort_order, written_checkpoints(id, weight, sort_order)")
    .eq("paper_id", paperId)
    .order("sort_order", { ascending: true });

  const questionIds = (questionRows ?? []).map((row) => String(row.id));

  const { data: answerRows } = questionIds.length
    ? await supabase
        .from("written_answers")
        .select("question_id, body, checked")
        .eq("user_id", user.id)
        .in("question_id", questionIds)
    : { data: [] as { question_id: string; body: string; checked: unknown }[] };

  const answers = new Map<string, { body: string; checked: string[] }>();
  for (const row of answerRows ?? []) {
    answers.set(String(row.question_id), {
      body: String(row.body ?? ""),
      checked: Array.isArray(row.checked) ? (row.checked as string[]) : [],
    });
  }

  const paper = raw as Record<string, unknown> & {
    grade_subjects?: { name?: string; slug?: string } | null;
  };

  const questions: WrittenQuestion[] = (questionRows ?? []).map((row) => {
    const checkpoints = (
      (row.written_checkpoints ?? []) as {
        id: string;
        label?: string;
        weight: number | string;
        sort_order: number;
      }[]
    )
      .map((c) => ({
        id: String(c.id),
        label: c.label ?? "",
        weight: Number(c.weight ?? 1),
        sort_order: Number(c.sort_order ?? 0),
      }))
      .sort((a, b) => a.sort_order - b.sort_order);

    return {
      id: String(row.id),
      paper_id: String(row.paper_id),
      lesson_id: (row.lesson_id as string | null) ?? null,
      number: (row.number as string | null) ?? null,
      prompt: String(row.prompt),
      prompt_extra: (row.prompt_extra as string | null) ?? null,
      marks: row.marks === null ? null : Number(row.marks),
      // The model answer is NOT sent with the page. It is fetched by revealWrittenModel
      // only after this student has a saved, non-empty answer for the question.
      model_answer: "",
      model_answer_extra: null,
      model_answer_note: null,
      sort_order: Number(row.sort_order ?? 0),
      checkpoints: checkpoints.map((c) => ({ ...c, label: "" })),
      my_answer: answers.get(String(row.id)) ?? null,
    };
  });

  return {
    id: String(paper.id),
    subject_id: String(paper.subject_id),
    label: String(paper.label),
    kind: String(paper.kind ?? "final"),
    academic_year: (paper.academic_year as string | null) ?? null,
    exam_date: (paper.exam_date as string | null) ?? null,
    marks_total: paper.marks_total === null ? null : Number(paper.marks_total),
    duration: (paper.duration as string | null) ?? null,
    source_url: (paper.source_url as string | null) ?? null,
    source_note: (paper.source_note as string | null) ?? null,
    sort_order: Number(paper.sort_order ?? 0),
    subject_name: paper.grade_subjects?.name ?? "مادة",
    subject_slug: paper.grade_subjects?.slug ?? "",
    question_count: questions.length,
    questions,
  };
}

/** Written questions that belong to one lesson, for the section on the lesson page. */
export async function getLessonWrittenQuestions(
  lessonId: string
): Promise<LessonWrittenQuestion[]> {
  if (isDemoMode()) {
    return WRITTEN_SEED.questions
      .filter((row) => row.lesson_id === lessonId)
      .map((row) => ({
        id: row.id,
        paper_id: row.paper_id,
        paper_label:
          WRITTEN_SEED.papers.find((paper) => paper.id === row.paper_id)?.label ?? "امتحان",
        number: row.number ?? null,
        prompt: row.prompt,
        marks: row.marks ?? null,
        answered: false,
      }));
  }

  const { user } = await requireAuthWithProfile();
  const supabase = await createClient();

  const { data: rows } = await supabase
    .from("written_questions")
    .select("id, paper_id, number, prompt, marks, written_papers(label, sort_order)")
    .eq("lesson_id", lessonId)
    .order("sort_order", { ascending: true });

  if (!rows || rows.length === 0) return [];

  const ids = rows.map((row) => String(row.id));
  const { data: answers } = await supabase
    .from("written_answers")
    .select("question_id, body")
    .eq("user_id", user.id)
    .in("question_id", ids);

  const answered = new Set(
    (answers ?? []).filter((row) => String(row.body ?? "").trim().length > 0).map((row) => String(row.question_id))
  );

  return rows.map((row) => {
    const paper = row.written_papers as unknown as { label?: string } | null;
    return {
      id: String(row.id),
      paper_id: String(row.paper_id),
      paper_label: paper?.label ?? "امتحان",
      number: (row.number as string | null) ?? null,
      prompt: String(row.prompt),
      marks: row.marks === null ? null : Number(row.marks),
      answered: answered.has(String(row.id)),
    };
  });
}

/* ---------- saving ---------- */

export async function saveWrittenAnswer(
  questionId: string,
  body: string
): Promise<{ ok: boolean; savedAt?: string; demo?: boolean }> {
  if (isDemoMode()) return { ok: true, demo: true };

  const { user } = await requireAuthWithProfile();
  const supabase = await createClient();

  const { error } = await supabase.from("written_answers").upsert(
    {
      user_id: user.id,
      question_id: questionId,
      body,
      updated_at: new Date().toISOString(),
    },
    { onConflict: "user_id,question_id" }
  );

  if (error) return { ok: false };

  revalidatePath("/written");
  return { ok: true, savedAt: new Date().toISOString() };
}

export async function saveWrittenChecks(
  questionId: string,
  checked: string[]
): Promise<{ ok: boolean; demo?: boolean }> {
  if (isDemoMode()) return { ok: true, demo: true };

  const { user } = await requireAuthWithProfile();
  const supabase = await createClient();

  const { error } = await supabase.from("written_answers").upsert(
    {
      user_id: user.id,
      question_id: questionId,
      checked,
      updated_at: new Date().toISOString(),
    },
    { onConflict: "user_id,question_id" }
  );

  if (error) return { ok: false };
  return { ok: true };
}

/** Model answer + checklist for one question. Only returned once this student has saved a non-empty answer. */
export async function revealWrittenModel(questionId: string): Promise<
  | {
      ok: true;
      model_answer: string;
      model_answer_extra: string | null;
      model_answer_note: string | null;
      checkpoints: { id: string; label: string; weight: number; sort_order: number }[];
    }
  | { ok: false; reason: "write_first" | "error" }
> {
  if (isDemoMode()) {
    const q = seedQuestion(questionId);
    if (!q) return { ok: false, reason: "error" };
    return {
      ok: true,
      model_answer: q.model_answer,
      model_answer_extra: q.model_answer_extra,
      model_answer_note: q.model_answer_note,
      checkpoints: q.checkpoints,
    };
  }

  const { user } = await requireAuthWithProfile();
  const supabase = await createClient();

  const { data: mine } = await supabase
    .from("written_answers")
    .select("body")
    .eq("user_id", user.id)
    .eq("question_id", questionId)
    .maybeSingle();
  if (!mine || String(mine.body ?? "").trim().length === 0) return { ok: false, reason: "write_first" };

  const { data: q, error } = await supabase
    .from("written_questions")
    .select("model_answer, model_answer_extra, model_answer_note, written_checkpoints(id, label, weight, sort_order)")
    .eq("id", questionId)
    .maybeSingle();
  if (error || !q) return { ok: false, reason: "error" };

  const checkpoints = (
    (q.written_checkpoints ?? []) as { id: string; label: string; weight: number | string; sort_order: number }[]
  )
    .map((c) => ({
      id: String(c.id),
      label: c.label,
      weight: Number(c.weight ?? 1),
      sort_order: Number(c.sort_order ?? 0),
    }))
    .sort((a, b) => a.sort_order - b.sort_order);

  return {
    ok: true,
    model_answer: String(q.model_answer),
    model_answer_extra: (q.model_answer_extra as string | null) ?? null,
    model_answer_note: (q.model_answer_note as string | null) ?? null,
    checkpoints,
  };
}
