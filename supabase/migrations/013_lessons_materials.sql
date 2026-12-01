-- =============================================
-- 013 — Lessons + study materials
-- A lesson is the main unit: it holds its own explanation, files, video and questions.
-- Reuses grade_subjects for the subject list. Does not touch the "files" bucket.
-- =============================================

-- 1. LESSONS
CREATE TABLE IF NOT EXISTS public.lessons (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  subject_id UUID NOT NULL REFERENCES public.grade_subjects(id) ON DELETE CASCADE,
  number NUMERIC(5,1) NOT NULL,          -- 1, 2, 3, 5.1 ...
  code TEXT,                              -- display label when it differs from the number: '3&4', '5.1'
  title TEXT NOT NULL,
  summary_md TEXT,                        -- شرح الدرس
  video_url TEXT,                         -- فيديو الدرس (YouTube unlisted)
  sort_order INTEGER NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  UNIQUE (subject_id, number)
);

CREATE INDEX IF NOT EXISTS idx_lessons_subject ON public.lessons(subject_id, sort_order, number);

COMMENT ON TABLE public.lessons IS 'Study lessons per subject: explanation, files, video and questions live on the lesson';
COMMENT ON COLUMN public.lessons.code IS 'Optional display code, e.g. 3&4 for a merged lecture or 5.1 for a split one';

-- 2. MATERIALS (files, links, notes) — lesson_id NULL means subject-level
CREATE TABLE IF NOT EXISTS public.materials (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  subject_id UUID NOT NULL REFERENCES public.grade_subjects(id) ON DELETE CASCADE,
  lesson_id UUID REFERENCES public.lessons(id) ON DELETE CASCADE,
  kind TEXT NOT NULL CHECK (kind IN ('slides', 'pdf', 'section', 'exam', 'summary', 'video', 'note', 'link')),
  title TEXT NOT NULL,
  description TEXT,
  storage_path TEXT,
  external_url TEXT,
  body_md TEXT,
  mime_type TEXT,
  size_bytes BIGINT NOT NULL DEFAULT 0,
  sort_order INTEGER NOT NULL DEFAULT 0,
  created_by UUID REFERENCES public.profiles(id) ON DELETE SET NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  CONSTRAINT material_has_source CHECK (
    storage_path IS NOT NULL OR external_url IS NOT NULL OR body_md IS NOT NULL
  )
);

CREATE INDEX IF NOT EXISTS idx_materials_lesson ON public.materials(lesson_id, kind, sort_order);
CREATE INDEX IF NOT EXISTS idx_materials_subject ON public.materials(subject_id, kind, sort_order);
CREATE INDEX IF NOT EXISTS idx_materials_title ON public.materials (lower(title));

COMMENT ON TABLE public.materials IS 'Files, links and notes attached to a lesson (or to the subject when lesson_id is NULL)';

-- 3. RLS
ALTER TABLE public.lessons ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.materials ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Lessons are readable by authenticated users"
  ON public.lessons FOR SELECT TO authenticated USING (true);
CREATE POLICY "Admins manage lessons"
  ON public.lessons FOR ALL TO authenticated
  USING (public.is_admin()) WITH CHECK (public.is_admin());

CREATE POLICY "Materials are readable by authenticated users"
  ON public.materials FOR SELECT TO authenticated USING (true);
CREATE POLICY "Admins manage materials"
  ON public.materials FOR ALL TO authenticated
  USING (public.is_admin()) WITH CHECK (public.is_admin());

-- 4. updated_at triggers (reuse the existing helper)
DROP TRIGGER IF EXISTS set_updated_at_lessons ON public.lessons;
CREATE TRIGGER set_updated_at_lessons
  BEFORE UPDATE ON public.lessons
  FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();

DROP TRIGGER IF EXISTS set_updated_at_materials ON public.materials;
CREATE TRIGGER set_updated_at_materials
  BEFORE UPDATE ON public.materials
  FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();

-- 5. STORAGE BUCKET (separate from "files": that bucket only allows the owner)
INSERT INTO storage.buckets (id, name, public)
VALUES ('materials', 'materials', false)
ON CONFLICT (id) DO NOTHING;

CREATE POLICY "Materials bucket is readable by authenticated users"
  ON storage.objects FOR SELECT TO authenticated
  USING (bucket_id = 'materials');

CREATE POLICY "Admins can write material files"
  ON storage.objects FOR INSERT TO authenticated
  WITH CHECK (bucket_id = 'materials' AND public.is_admin());

CREATE POLICY "Admins can update material files"
  ON storage.objects FOR UPDATE TO authenticated
  USING (bucket_id = 'materials' AND public.is_admin());

CREATE POLICY "Admins can delete material files"
  ON storage.objects FOR DELETE TO authenticated
  USING (bucket_id = 'materials' AND public.is_admin());

-- 6. SUBJECTS (grade_subjects is reused; the grades page only lists subjects that have records)
INSERT INTO public.grade_subjects (slug, name) VALUES
  ('kotlin-it301', 'Kotlin (IT301)'),
  ('system-analysis-it302', 'System Analysis (IT302)'),
  ('operating-systems-it303', 'Operating Systems (IT303)'),
  ('advanced-database-it304', 'Advanced Database (IT304)'),
  ('advanced-web-it351', 'Advanced Web (IT351)')
ON CONFLICT (slug) DO NOTHING;
