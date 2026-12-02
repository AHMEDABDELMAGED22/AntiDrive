export interface WrittenCheckpoint {
  id: string;
  label: string;
  weight: number;
  sort_order: number;
}

export interface WrittenAnswerState {
  body: string;
  checked: string[];
}

export interface WrittenQuestion {
  id: string;
  paper_id: string;
  lesson_id: string | null;
  number: string | null;
  prompt: string;
  prompt_extra: string | null;
  marks: number | null;
  model_answer: string;
  model_answer_extra: string | null;
  model_answer_note: string | null;
  sort_order: number;
  checkpoints: WrittenCheckpoint[];
  my_answer: WrittenAnswerState | null;
}

export interface WrittenPaper {
  id: string;
  subject_id: string;
  label: string;
  kind: string;
  academic_year: string | null;
  exam_date: string | null;
  marks_total: number | null;
  duration: string | null;
  source_url: string | null;
  source_note: string | null;
  sort_order: number;
  subject_name: string;
  subject_slug: string;
  question_count: number;
}

export interface WrittenPaperDetail extends WrittenPaper {
  questions: WrittenQuestion[];
}

export interface WrittenSubjectGroup {
  subject_id: string;
  subject_name: string;
  subject_slug: string;
  papers: WrittenPaper[];
  question_count: number;
}

/** A written question as it appears in a lesson page: which paper it came from, and where to open it. */
export interface LessonWrittenQuestion {
  id: string;
  paper_id: string;
  paper_label: string;
  number: string | null;
  prompt: string;
  marks: number | null;
  answered: boolean;
}
