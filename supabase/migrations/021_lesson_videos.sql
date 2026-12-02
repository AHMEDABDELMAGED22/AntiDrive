-- =============================================
-- 021 — Lesson videos (multiple videos per lesson, subject-level fallback)
-- Source of the links: github.com/IT-Semi-Seniors/Batch-Knowledge-Base
-- (subjects/<subject>/resources.md + notes.md).
-- kind: explain (شرح) | lecture (محاضرة) | practice (حل مسائل)
-- Safe to re-run.
-- =============================================

create table if not exists public.lesson_videos (
  id uuid primary key default gen_random_uuid(),
  subject_id uuid not null references public.grade_subjects(id) on delete cascade,
  lesson_id uuid references public.lessons(id) on delete cascade,
  title text not null,
  url text not null,
  provider text not null default 'youtube',
  kind text not null default 'explain' check (kind in ('explain', 'lecture', 'practice')),
  source text,
  sort_order int not null default 0,
  created_at timestamptz not null default now()
);

create index if not exists lesson_videos_subject_idx on public.lesson_videos (subject_id, lesson_id);

alter table public.lesson_videos enable row level security;

drop policy if exists "lesson_videos read for authenticated" on public.lesson_videos;
create policy "lesson_videos read for authenticated"
  on public.lesson_videos for select
  to authenticated
  using (true);

grant select on public.lesson_videos to authenticated;

-- Re-seed cleanly
delete from public.lesson_videos;

insert into public.lesson_videos (subject_id, lesson_id, title, url, provider, kind, source, sort_order)
select s.id, l.id, v.title, v.url, v.provider, v.kind,
       'ريبو الدفعة — Batch Knowledge Base', v.sort_order
from public.grade_subjects s
join (values
  -- Operating Systems (subject level: the doctor's playlist; first 3 videos = lecture 1)
  ('operating-systems-it303', null::int, 'بلاي ليست شرح Operating Systems (IT303)', 'https://youtube.com/playlist?list=PLxIvc-MGOs6ib0oK1z9C46DeKd9rRcSMY', 'youtube', 'lecture', 1),

  -- Kotlin
  ('kotlin-it301', null::int, 'كورس Kotlin كامل — TheNewBaghdad', 'https://www.youtube.com/playlist?list=PLF8OvnCBlEY2w-zdVPozupapiKzLzpyUZ', 'youtube', 'explain', 1),
  ('kotlin-it301', 1, '5- Kotlin | Data types — تعريف المتغيرات', 'https://www.youtube.com/watch?v=7774kq4EaY0', 'youtube', 'explain', 2),
  ('kotlin-it301', 3, '25- Kotlin | Function — الدوال', 'https://www.youtube.com/watch?v=MOVUGet4RaQ', 'youtube', 'explain', 2),
  ('kotlin-it301', 4, '14- Kotlin | Simple IF — العبارات الشرطية', 'https://www.youtube.com/watch?v=n_jB1eaz6S0', 'youtube', 'explain', 2),
  ('kotlin-it301', 4, '17- Kotlin | when — العبارات الشرطية', 'https://www.youtube.com/watch?v=Yln5SfseuOw', 'youtube', 'explain', 3),
  ('kotlin-it301', 4, '18- Kotlin | For loop — العبارات التكرارية', 'https://www.youtube.com/watch?v=EOELR1pEq64', 'youtube', 'explain', 4),
  ('kotlin-it301', 4, '19- Kotlin | While / Do While — العبارات التكرارية', 'https://www.youtube.com/watch?v=IC0pwfmXQ6M', 'youtube', 'explain', 5),
  ('kotlin-it301', null::int, '27- Kotlin | Simple Class — الكلاسات', 'https://www.youtube.com/watch?v=SbXAJFPeLxE', 'youtube', 'explain', 3),
  ('kotlin-it301', null::int, '28- Kotlin | Class constructor — الكلاسات', 'https://www.youtube.com/watch?v=mMC282rVwy0', 'youtube', 'explain', 4),

  -- Advanced Web
  ('advanced-web-it351', null::int, 'بلاي ليست Elzero — HTML, CSS & JavaScript', 'https://youtube.com/playlist?list=PLDoPjvoNmBAy41u35AqJUrI-H83DObUDq', 'youtube', 'explain', 1),
  ('advanced-web-it351', null::int, 'بلاي ليست Elzero — CSS (لحد فيديو 64)', 'https://youtube.com/playlist?list=PLDoPjvoNmBAzjsz06gkzlSrlev53MGIKe', 'youtube', 'explain', 2),
  ('advanced-web-it351', null::int, 'كورس PHP كامل في 6 ساعات — Yehia Tech', 'https://youtu.be/qmvjwRbtNww', 'youtube', 'explain', 3),
  ('advanced-web-it351', 1, 'تعلم HTML في فيديو واحد — Abdelrahman Gamal', 'https://youtu.be/q3yFo-t1ykw', 'youtube', 'explain', 2),

  -- Advanced Database
  ('advanced-database-it304', null::int, 'بلاي ليست Oracle — المحاضرات', 'https://youtube.com/playlist?list=PLLlr6jKKdyK0Euc5fnOHYUcmz0-SwxsUZ', 'youtube', 'lecture', 1),
  ('advanced-database-it304', null::int, 'بلاي ليست SQL Server — السكاشن', 'https://youtube.com/playlist?list=PL1DUmTEdeA6J6oDLTveTt4Z7E5qEfFluE', 'youtube', 'practice', 2),

  -- System Analysis
  ('system-analysis-it302', null::int, 'بلاي ليست System Analysis (IT302)', 'https://youtube.com/playlist?list=PLGDWivU3fTNk', 'youtube', 'explain', 1),
  ('system-analysis-it302', 3, 'محاضرة الدكتور 4 — الفصل الثالث', 'https://muedueg-my.sharepoint.com/:v:/g/personal/mas_m4_mu_edu_eg/ERFQNtvkEKhEkpQmNbwB8yMB79eht2FSvU3-D1HW_JULkQ?e=HiPXSO', 'sharepoint', 'lecture', 2),
  ('system-analysis-it302', 3, 'محاضرة الدكتور 5 — الفصل الثالث', 'https://muedueg-my.sharepoint.com/:v:/g/personal/mas_m4_mu_edu_eg/EX9vba7-v6dFmQXFQLJFmVMBGP3TbgSIb4MeqHgCOIZX7w?e=Hqfqff', 'sharepoint', 'lecture', 3),
  ('system-analysis-it302', 3, 'محاضرة الدكتور 6 — الفصل الثالث', 'https://muedueg-my.sharepoint.com/:v:/g/personal/mas_m4_mu_edu_eg/EXhpXwu91O5Fp3AAqrMaAXABpLy6B75--g_keFSV0M2oWw?e=qPGT0F', 'sharepoint', 'lecture', 4),
  ('system-analysis-it302', 4, 'محاضرة الدكتور 7 — الفصل الرابع', 'https://muedueg-my.sharepoint.com/:v:/g/personal/mas_m4_mu_edu_eg/EQRQbqTHP79OsfAcWTPuLMIBAInz2l_a5injnKlNOtyVgg?e=obSugt', 'sharepoint', 'lecture', 2),
  ('system-analysis-it302', 4, 'محاضرة الدكتور 8 — الفصل الرابع', 'https://muedueg-my.sharepoint.com/:v:/g/personal/mas_m4_mu_edu_eg/Eb79DtcHeBhBh1Lg1Asab50B3V0oYbXLL8jP6pzSojVYUg?e=1BkayX', 'sharepoint', 'lecture', 3),
  ('system-analysis-it302', 5, 'محاضرة الدكتور 9 — الفصل الخامس', 'https://muedueg-my.sharepoint.com/:v:/g/personal/mas_m4_mu_edu_eg/Eed-X9m6kPpCkRbnUDFzd5YB3aMOqj3VD7IHeqZdFvYJsA?e=wmbVIF', 'sharepoint', 'lecture', 2),
  ('system-analysis-it302', 5, 'محاضرة الدكتور 10 — الفصل الخامس', 'https://muedueg-my.sharepoint.com/:v:/g/personal/mas_m4_mu_edu_eg/EbrVNrKah8lAs20R6fchqXQBCVBIovhHuYbBzr2hxuAXhw?e=8IZIRK', 'sharepoint', 'lecture', 3)
) as v(subject_slug, lesson_number, title, url, provider, kind, sort_order)
  on v.subject_slug = s.slug
left join public.lessons l
  on l.subject_id = s.id and v.lesson_number is not null and l.number = v.lesson_number
where v.lesson_number is null or l.id is not null;
