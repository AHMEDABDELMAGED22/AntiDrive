-- 037: written (essay / free-text) practice.
-- Additive only: four new tables, no change to any existing table.

create table if not exists public.written_papers (
  id uuid primary key default gen_random_uuid(),
  subject_id uuid not null references public.grade_subjects(id) on delete cascade,
  label text not null,
  kind text not null default 'final',
  academic_year text,
  exam_date text,
  marks_total numeric,
  duration text,
  source_url text,
  source_note text,
  sort_order integer not null default 0,
  created_at timestamptz not null default now()
);

create table if not exists public.written_questions (
  id uuid primary key default gen_random_uuid(),
  paper_id uuid not null references public.written_papers(id) on delete cascade,
  lesson_id uuid references public.lessons(id) on delete set null,
  number text,
  prompt text not null,
  prompt_extra text,
  marks numeric,
  model_answer text not null,
  model_answer_extra text,
  model_answer_note text,
  sort_order integer not null default 0,
  created_at timestamptz not null default now()
);

create table if not exists public.written_checkpoints (
  id uuid primary key default gen_random_uuid(),
  question_id uuid not null references public.written_questions(id) on delete cascade,
  label text not null,
  weight numeric not null default 1,
  sort_order integer not null default 0
);

create table if not exists public.written_answers (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  question_id uuid not null references public.written_questions(id) on delete cascade,
  body text not null default '',
  checked jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now(),
  unique (user_id, question_id)
);

create index if not exists written_papers_subject_idx on public.written_papers (subject_id, sort_order);
create index if not exists written_questions_paper_idx on public.written_questions (paper_id, sort_order);
create index if not exists written_questions_lesson_idx on public.written_questions (lesson_id);
create index if not exists written_checkpoints_question_idx on public.written_checkpoints (question_id, sort_order);
create index if not exists written_answers_user_idx on public.written_answers (user_id, question_id);

alter table public.written_papers enable row level security;
alter table public.written_questions enable row level security;
alter table public.written_checkpoints enable row level security;
alter table public.written_answers enable row level security;

drop policy if exists "Written papers are readable by authenticated users" on public.written_papers;
create policy "Written papers are readable by authenticated users"
  on public.written_papers for select to authenticated using (true);

drop policy if exists "Admins manage written papers" on public.written_papers;
create policy "Admins manage written papers"
  on public.written_papers for all to authenticated using (public.is_admin()) with check (public.is_admin());

drop policy if exists "Written questions are readable by authenticated users" on public.written_questions;
create policy "Written questions are readable by authenticated users"
  on public.written_questions for select to authenticated using (true);

drop policy if exists "Admins manage written questions" on public.written_questions;
create policy "Admins manage written questions"
  on public.written_questions for all to authenticated using (public.is_admin()) with check (public.is_admin());

drop policy if exists "Written checkpoints are readable by authenticated users" on public.written_checkpoints;
create policy "Written checkpoints are readable by authenticated users"
  on public.written_checkpoints for select to authenticated using (true);

drop policy if exists "Admins manage written checkpoints" on public.written_checkpoints;
create policy "Admins manage written checkpoints"
  on public.written_checkpoints for all to authenticated using (public.is_admin()) with check (public.is_admin());

drop policy if exists "Users read their own written answers" on public.written_answers;
create policy "Users read their own written answers"
  on public.written_answers for select to authenticated using (auth.uid() = user_id);

drop policy if exists "Users write their own written answers" on public.written_answers;
create policy "Users write their own written answers"
  on public.written_answers for insert to authenticated with check (auth.uid() = user_id);

drop policy if exists "Users update their own written answers" on public.written_answers;
create policy "Users update their own written answers"
  on public.written_answers for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "Users delete their own written answers" on public.written_answers;
create policy "Users delete their own written answers"
  on public.written_answers for delete to authenticated using (auth.uid() = user_id);
