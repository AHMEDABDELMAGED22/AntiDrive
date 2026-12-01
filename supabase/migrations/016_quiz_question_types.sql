-- =============================================
-- 016 — More question types for the quiz bank
-- Additive only: new columns + a wider CHECK on kind.
-- Existing rows (mcq / essay) stay valid.
-- Safe to re-run.
-- =============================================

ALTER TABLE public.quiz_questions
  ADD COLUMN IF NOT EXISTS difficulty TEXT,
  ADD COLUMN IF NOT EXISTS code_snippet TEXT,
  ADD COLUMN IF NOT EXISTS language TEXT,
  ADD COLUMN IF NOT EXISTS rubric JSONB;

-- Difficulty: easy / medium / hard (NULL allowed for rows that predate this migration)
ALTER TABLE public.quiz_questions
  DROP CONSTRAINT IF EXISTS quiz_questions_difficulty_check;
ALTER TABLE public.quiz_questions
  ADD CONSTRAINT quiz_questions_difficulty_check
  CHECK (difficulty IS NULL OR difficulty IN ('easy', 'medium', 'hard'));

-- Widen the kind list: mcq, true_false, fix_code, write_code, essay
ALTER TABLE public.quiz_questions
  DROP CONSTRAINT IF EXISTS quiz_questions_kind_check;
ALTER TABLE public.quiz_questions
  ADD CONSTRAINT quiz_questions_kind_check
  CHECK (kind IN ('mcq', 'true_false', 'fix_code', 'write_code', 'essay'));

CREATE INDEX IF NOT EXISTS idx_quiz_questions_kind ON public.quiz_questions(quiz_id, kind, sort_order);
