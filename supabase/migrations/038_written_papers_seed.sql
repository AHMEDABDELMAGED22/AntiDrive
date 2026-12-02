-- 038: written-paper content (real exam papers with their model answers).
-- Additive only: inserts into the new written_* tables from migration 037.
insert into public.written_papers
  (id, subject_id, label, kind, academic_year, exam_date, marks_total, duration, source_url, source_note, sort_order)
values (
  '3a5df5e5-fc05-5b02-a0b6-fa4f1dabeb6b'::uuid, 'ac0996d3-069e-43b3-a0a5-2be4315a0980'::uuid, 'Midterm 2025-2026', 'midterm', '2025-2026', '11 November 2025', 10, '1 hour', null, 'ورقة الامتحان الرسمية بإجابتها النموذجية (ملف IT351 25-MidTerm.pdf).', 10)
on conflict (id) do update set
  subject_id = excluded.subject_id, label = excluded.label, kind = excluded.kind,
  academic_year = excluded.academic_year, exam_date = excluded.exam_date,
  marks_total = excluded.marks_total, duration = excluded.duration,
  source_url = excluded.source_url, source_note = excluded.source_note,
  sort_order = excluded.sort_order;
insert into public.written_papers
  (id, subject_id, label, kind, academic_year, exam_date, marks_total, duration, source_url, source_note, sort_order)
values (
  'ef0becbe-7cae-59d5-a989-ef22293df65b'::uuid, '70099693-db53-41f1-8f00-9690672c83c4'::uuid, 'Final 2017/2018', 'final', '2017/2018', '9 January 2019', 50, '2 hours', null, 'ورقة الامتحان الرسمية بإجابتها النموذجية (ملف OS 2019.pdf).', 10)
on conflict (id) do update set
  subject_id = excluded.subject_id, label = excluded.label, kind = excluded.kind,
  academic_year = excluded.academic_year, exam_date = excluded.exam_date,
  marks_total = excluded.marks_total, duration = excluded.duration,
  source_url = excluded.source_url, source_note = excluded.source_note,
  sort_order = excluded.sort_order;

insert into public.written_questions
  (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order)
values (
  'bd4c52c8-3234-5118-a351-23213104cfcb'::uuid, '3a5df5e5-fc05-5b02-a0b6-fa4f1dabeb6b'::uuid, 'ef2c50cf-c9b5-4512-81ee-c3fa40e02bc3'::uuid, 'I.1.a', 'Write a CSS rule that sets, for the <h1> and <h2> elements: height 100px, width 50%, margins 25px, and a border 10px solid green.', null, 0.5, 'h1, h2 {
  width: 50%;
  margin: 25px;
  height: 100px;
  border: 10px solid green;
}', null, null, 1)
on conflict (id) do update set
  paper_id = excluded.paper_id, lesson_id = excluded.lesson_id, number = excluded.number,
  prompt = excluded.prompt, prompt_extra = excluded.prompt_extra, marks = excluded.marks,
  model_answer = excluded.model_answer, model_answer_extra = excluded.model_answer_extra,
  model_answer_note = excluded.model_answer_note, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('87a38290-a523-5bc5-8401-3e9c9bbadd85'::uuid, 'bd4c52c8-3234-5118-a351-23213104cfcb'::uuid, 'محدد واحد للعنصرين h1 و h2 مع بعض', 1, 0)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('407d9cc0-75d4-5203-8b9b-57c8dd7cdceb'::uuid, 'bd4c52c8-3234-5118-a351-23213104cfcb'::uuid, 'width: 50%', 1, 1)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('1ceac0c0-e0bb-5488-b6eb-04954d706a41'::uuid, 'bd4c52c8-3234-5118-a351-23213104cfcb'::uuid, 'height: 100px', 1, 2)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('cbeda049-ef8e-505e-ab19-8e5b84218042'::uuid, 'bd4c52c8-3234-5118-a351-23213104cfcb'::uuid, 'margin: 25px', 1, 3)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('070de66b-26de-5ede-b77e-fadb6385c458'::uuid, 'bd4c52c8-3234-5118-a351-23213104cfcb'::uuid, 'border: 10px solid green', 1, 4)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_questions
  (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order)
values (
  'c66e9427-1cb4-5ea6-ac74-4842c497515d'::uuid, '3a5df5e5-fc05-5b02-a0b6-fa4f1dabeb6b'::uuid, '530363be-7720-409f-979a-2bb88b2bf7fa'::uuid, 'I.1.b', 'Hide the <p> element with id="para" such that it still takes up the same space as before.', null, 0.5, 'p#para {
  visibility: hidden;
}', null, null, 2)
on conflict (id) do update set
  paper_id = excluded.paper_id, lesson_id = excluded.lesson_id, number = excluded.number,
  prompt = excluded.prompt, prompt_extra = excluded.prompt_extra, marks = excluded.marks,
  model_answer = excluded.model_answer, model_answer_extra = excluded.model_answer_extra,
  model_answer_note = excluded.model_answer_note, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('9f53aa24-74bb-536d-b5e0-2114c4a41e29'::uuid, 'c66e9427-1cb4-5ea6-ac74-4842c497515d'::uuid, 'visibility: hidden', 1, 0)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('258ca9f6-c0e3-5ba1-a28c-6085bf1c18f4'::uuid, 'c66e9427-1cb4-5ea6-ac74-4842c497515d'::uuid, 'المحدد بيخص العنصر p اللي id بتاعه para', 1, 1)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('159c532f-e052-579b-a7fc-6410c37aa9ca'::uuid, 'c66e9427-1cb4-5ea6-ac74-4842c497515d'::uuid, 'ما استخدمتش display: none (ده بيشيل المساحة)', 1, 2)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_questions
  (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order)
values (
  '316d4e4e-8a98-5b93-a726-f92320ffb11b'::uuid, '3a5df5e5-fc05-5b02-a0b6-fa4f1dabeb6b'::uuid, '530363be-7720-409f-979a-2bb88b2bf7fa'::uuid, 'I.1.c', 'Position the element with the class "topleft" 30px from the left and 25px from the top, relative to its container.', null, 0.5, '.topleft {
  position: absolute;
  top: 25px;
  left: 30px;
}', null, null, 3)
on conflict (id) do update set
  paper_id = excluded.paper_id, lesson_id = excluded.lesson_id, number = excluded.number,
  prompt = excluded.prompt, prompt_extra = excluded.prompt_extra, marks = excluded.marks,
  model_answer = excluded.model_answer, model_answer_extra = excluded.model_answer_extra,
  model_answer_note = excluded.model_answer_note, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('ce2c574f-82e0-5f6e-91de-9c914fafa8de'::uuid, '316d4e4e-8a98-5b93-a726-f92320ffb11b'::uuid, 'position: absolute', 1, 0)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('9b73d925-1d56-56d1-9cd6-51492938cb51'::uuid, '316d4e4e-8a98-5b93-a726-f92320ffb11b'::uuid, 'top: 25px', 1, 1)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('bdc4e9ee-cea2-521b-99cd-a83637e86544'::uuid, '316d4e4e-8a98-5b93-a726-f92320ffb11b'::uuid, 'left: 30px', 1, 2)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('0c13c8a6-9837-56ac-bceb-bb3ecf271a80'::uuid, '316d4e4e-8a98-5b93-a726-f92320ffb11b'::uuid, 'المحدد .topleft', 1, 3)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_questions
  (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order)
values (
  '88746a46-4573-5dd9-9db0-31f27cb53581'::uuid, '3a5df5e5-fc05-5b02-a0b6-fa4f1dabeb6b'::uuid, '530363be-7720-409f-979a-2bb88b2bf7fa'::uuid, 'I.1.d', 'Change the background color of p elements with the class "highlight" to lightblue when the user hovers over them.', null, 0.5, 'p.highlight:hover {
  background-color: lightblue;
}', null, null, 4)
on conflict (id) do update set
  paper_id = excluded.paper_id, lesson_id = excluded.lesson_id, number = excluded.number,
  prompt = excluded.prompt, prompt_extra = excluded.prompt_extra, marks = excluded.marks,
  model_answer = excluded.model_answer, model_answer_extra = excluded.model_answer_extra,
  model_answer_note = excluded.model_answer_note, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('1d00ca37-d614-5ede-b647-a9fdbab990ee'::uuid, '88746a46-4573-5dd9-9db0-31f27cb53581'::uuid, 'المحدد فيه p.highlight مع :hover', 1, 0)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('260aae12-3fff-5c36-acf0-94390545d2b3'::uuid, '88746a46-4573-5dd9-9db0-31f27cb53581'::uuid, 'background-color: lightblue', 1, 1)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_questions
  (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order)
values (
  '7947c90a-3ffb-5c4c-a479-0c24a045f261'::uuid, '3a5df5e5-fc05-5b02-a0b6-fa4f1dabeb6b'::uuid, '530363be-7720-409f-979a-2bb88b2bf7fa'::uuid, 'I.1.e', 'Set a border 1px solid black around the table only, set the background color of <th> elements to green, and highlight the table rows in blue on mouse over.', null, 0.5, 'table { border: 1px solid black; }
th { background-color: green; }
tr:hover { background-color: blue; }', null, null, 5)
on conflict (id) do update set
  paper_id = excluded.paper_id, lesson_id = excluded.lesson_id, number = excluded.number,
  prompt = excluded.prompt, prompt_extra = excluded.prompt_extra, marks = excluded.marks,
  model_answer = excluded.model_answer, model_answer_extra = excluded.model_answer_extra,
  model_answer_note = excluded.model_answer_note, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('6d273f77-3aa3-5011-95bb-09de591161b1'::uuid, '7947c90a-3ffb-5c4c-a479-0c24a045f261'::uuid, 'border على table بس (مش على الخلايا)', 1, 0)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('224e4766-45dd-5839-8c34-dac12c994efa'::uuid, '7947c90a-3ffb-5c4c-a479-0c24a045f261'::uuid, 'th خلفيتها green', 1, 1)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('421cc19f-cece-532c-97e9-14949b989271'::uuid, '7947c90a-3ffb-5c4c-a479-0c24a045f261'::uuid, 'tr:hover خلفيتها blue', 1, 2)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_questions
  (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order)
values (
  'ae097597-4232-54f5-8fab-49039b8ecf83'::uuid, '3a5df5e5-fc05-5b02-a0b6-fa4f1dabeb6b'::uuid, '651b312c-4cbe-4fdc-8c2b-24ee7114355b'::uuid, 'I.2.a', 'Using the HTML below, write the CSS that lays the items out as a row with an equal amount of space between each item.', '<div class="container">
  <div class="one">One</div>
  <div class="two">Two</div>
  <div class="three">Three</div>
  <div class="four">Four</div>
</div>', 0.6, '.container {
  display: flex;
  justify-content: space-between;
}', null, null, 6)
on conflict (id) do update set
  paper_id = excluded.paper_id, lesson_id = excluded.lesson_id, number = excluded.number,
  prompt = excluded.prompt, prompt_extra = excluded.prompt_extra, marks = excluded.marks,
  model_answer = excluded.model_answer, model_answer_extra = excluded.model_answer_extra,
  model_answer_note = excluded.model_answer_note, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('1a814897-3beb-51f0-82b3-755592934404'::uuid, 'ae097597-4232-54f5-8fab-49039b8ecf83'::uuid, 'display: flex على .container', 1, 0)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('441ae949-2e42-5c36-b1cc-745c00f6898d'::uuid, 'ae097597-4232-54f5-8fab-49039b8ecf83'::uuid, 'justify-content: space-between', 1, 1)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_questions
  (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order)
values (
  '1283d1b3-79a5-5164-a2b0-b20c1ae28933'::uuid, '3a5df5e5-fc05-5b02-a0b6-fa4f1dabeb6b'::uuid, '651b312c-4cbe-4fdc-8c2b-24ee7114355b'::uuid, 'I.2.b', 'Using the same HTML, arrange the items into rows and center all rows vertically and horizontally.', '<div class="container">
  <div class="one">One</div>
  <div class="two">Two</div>
  <div class="three">Three</div>
  <div class="four">Four</div>
</div>', 0.6, '.container {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  align-content: center;
}', null, null, 7)
on conflict (id) do update set
  paper_id = excluded.paper_id, lesson_id = excluded.lesson_id, number = excluded.number,
  prompt = excluded.prompt, prompt_extra = excluded.prompt_extra, marks = excluded.marks,
  model_answer = excluded.model_answer, model_answer_extra = excluded.model_answer_extra,
  model_answer_note = excluded.model_answer_note, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('979c8a49-31f3-5e54-bf55-9d49051ba1c7'::uuid, '1283d1b3-79a5-5164-a2b0-b20c1ae28933'::uuid, 'display: flex', 1, 0)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('93fbeb24-b566-54c1-bb81-6a3fbf4cbedf'::uuid, '1283d1b3-79a5-5164-a2b0-b20c1ae28933'::uuid, 'flex-wrap: wrap (عشان العناصر تنزل صفوف)', 1, 1)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('8cf9da02-e08d-55bc-8517-64d06b28cc25'::uuid, '1283d1b3-79a5-5164-a2b0-b20c1ae28933'::uuid, 'justify-content: center', 1, 2)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('969a916d-4e3d-5a81-bfe7-70fe73edeb08'::uuid, '1283d1b3-79a5-5164-a2b0-b20c1ae28933'::uuid, 'align-content: center', 1, 3)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_questions
  (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order)
values (
  'df48278a-8561-5c09-b52b-b323ddf9307e'::uuid, '3a5df5e5-fc05-5b02-a0b6-fa4f1dabeb6b'::uuid, 'b7d40d6c-113b-4465-a8a1-ca81906be8d9'::uuid, 'I.2.c', 'Create a grid with three columns sharing the available space equally, a 20px gap between column and row tracks, and items aligned to the right inside their cells.', '<div class="container">
  <div class="one">One</div>
  <div class="two">Two</div>
  <div class="three">Three</div>
  <div class="four">Four</div>
</div>', 0.6, '.container {
  display: grid;
  grid-template-columns: 1fr 1fr 1fr;
  gap: 20px;
  justify-items: end;
}', null, null, 8)
on conflict (id) do update set
  paper_id = excluded.paper_id, lesson_id = excluded.lesson_id, number = excluded.number,
  prompt = excluded.prompt, prompt_extra = excluded.prompt_extra, marks = excluded.marks,
  model_answer = excluded.model_answer, model_answer_extra = excluded.model_answer_extra,
  model_answer_note = excluded.model_answer_note, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('ea6245e3-b85e-5fb9-9c22-e4af131b48fd'::uuid, 'df48278a-8561-5c09-b52b-b323ddf9307e'::uuid, 'display: grid', 1, 0)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('ede171b8-2abb-5074-af59-4496476f4c7a'::uuid, 'df48278a-8561-5c09-b52b-b323ddf9307e'::uuid, 'grid-template-columns: 1fr 1fr 1fr', 1, 1)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('111e9e85-51e4-53fb-9e56-abb3da13f71c'::uuid, 'df48278a-8561-5c09-b52b-b323ddf9307e'::uuid, 'gap: 20px', 1, 2)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('b2ca7cb8-e9fb-5bbc-bfc3-bc9d35e5214d'::uuid, 'df48278a-8561-5c09-b52b-b323ddf9307e'::uuid, 'justify-items: end', 1, 3)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_questions
  (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order)
values (
  'b4f6f8ee-5f5c-583a-9211-08dcda957295'::uuid, '3a5df5e5-fc05-5b02-a0b6-fa4f1dabeb6b'::uuid, 'b7d40d6c-113b-4465-a8a1-ca81906be8d9'::uuid, 'I.2.d', 'Create a grid with two columns where the second column has twice the space of the first, and lay the items out with grid-area and grid-template-areas as in the paper''s figure (One across the top, Two and Three on the second row, Four on the third row).', '<div class="container">
  <div class="one">One</div>
  <div class="two">Two</div>
  <div class="three">Three</div>
  <div class="four">Four</div>
</div>', 0.7, '.container {
  display: grid;
  grid-template-columns: 1fr 2fr;
  grid-template-areas:
    "aa aa"
    "bb cc"
    "dd ee";
}
.one   { grid-area: aa; }
.two   { grid-area: bb; }
.three { grid-area: cc; }
.four  { grid-area: ee; }', null, null, 9)
on conflict (id) do update set
  paper_id = excluded.paper_id, lesson_id = excluded.lesson_id, number = excluded.number,
  prompt = excluded.prompt, prompt_extra = excluded.prompt_extra, marks = excluded.marks,
  model_answer = excluded.model_answer, model_answer_extra = excluded.model_answer_extra,
  model_answer_note = excluded.model_answer_note, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('4d3f0da1-4dc5-5795-a5c5-a4ac38b6ba50'::uuid, 'b4f6f8ee-5f5c-583a-9211-08dcda957295'::uuid, 'grid-template-columns: 1fr 2fr', 1, 0)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('ea068c3f-e012-5a8a-9b49-aa0696a5e1b7'::uuid, 'b4f6f8ee-5f5c-583a-9211-08dcda957295'::uuid, 'grid-template-areas معرّفة', 1, 1)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('9bb47582-8fdd-5d51-adb2-b7210cb966e8'::uuid, 'b4f6f8ee-5f5c-583a-9211-08dcda957295'::uuid, 'كل عنصر واخد grid-area', 1, 2)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('1778aa63-5e5f-5de4-934f-6f958a3f704f'::uuid, 'b4f6f8ee-5f5c-583a-9211-08dcda957295'::uuid, 'الصف الأول ممتد على العمودين', 1, 3)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_questions
  (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order)
values (
  '038e61b7-a48c-566f-bfb5-e87c2286cd23'::uuid, '3a5df5e5-fc05-5b02-a0b6-fa4f1dabeb6b'::uuid, '59f66723-4500-4289-af08-c8f7c24f4e90'::uuid, 'II.1.a', 'Add code to this element so its content changes to upper case when the user clicks on it: <h1>Click on this text!</h1>', null, 0.5, '<h1 onclick="this.innerHTML = this.innerHTML.toUpperCase()">Click on this text!</h1>', null, null, 10)
on conflict (id) do update set
  paper_id = excluded.paper_id, lesson_id = excluded.lesson_id, number = excluded.number,
  prompt = excluded.prompt, prompt_extra = excluded.prompt_extra, marks = excluded.marks,
  model_answer = excluded.model_answer, model_answer_extra = excluded.model_answer_extra,
  model_answer_note = excluded.model_answer_note, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('16fcd880-502d-589f-a56a-29be63d3fffe'::uuid, '038e61b7-a48c-566f-bfb5-e87c2286cd23'::uuid, 'استخدمت onclick', 1, 0)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('e5244275-900d-53c1-ac70-4e90dd837378'::uuid, '038e61b7-a48c-566f-bfb5-e87c2286cd23'::uuid, 'this.innerHTML', 1, 1)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('51ef0722-9b78-5183-9dd3-ae61bfa43e94'::uuid, '038e61b7-a48c-566f-bfb5-e87c2286cd23'::uuid, 'toUpperCase()', 1, 2)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_questions
  (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order)
values (
  '1915ebcb-041c-5981-b1c0-5d678d486e28'::uuid, '3a5df5e5-fc05-5b02-a0b6-fa4f1dabeb6b'::uuid, '59f66723-4500-4289-af08-c8f7c24f4e90'::uuid, 'II.1.b', 'Add code to this button so it changes its content to the date of the day when it is clicked: <button>The time is?</button>', null, 0.5, '<button onclick="this.innerHTML = Date()">The time is?</button>', null, null, 11)
on conflict (id) do update set
  paper_id = excluded.paper_id, lesson_id = excluded.lesson_id, number = excluded.number,
  prompt = excluded.prompt, prompt_extra = excluded.prompt_extra, marks = excluded.marks,
  model_answer = excluded.model_answer, model_answer_extra = excluded.model_answer_extra,
  model_answer_note = excluded.model_answer_note, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('b644cb61-58db-5b31-9006-e74aa758b51b'::uuid, '1915ebcb-041c-5981-b1c0-5d678d486e28'::uuid, 'onclick', 1, 0)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('de9ad43a-235a-5b4a-bb2f-68220e1ea887'::uuid, '1915ebcb-041c-5981-b1c0-5d678d486e28'::uuid, 'this.innerHTML = Date()', 1, 1)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_questions
  (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order)
values (
  'da24b939-0b92-527d-aef3-2c757412a25b'::uuid, '3a5df5e5-fc05-5b02-a0b6-fa4f1dabeb6b'::uuid, '59f66723-4500-4289-af08-c8f7c24f4e90'::uuid, 'II.1.c', 'Write a function named greetings() that displays "Hello World!" in a <p> element with id="para", then show the code that runs it when a button is clicked.', null, 0.5, '<p id="para"></p>
<script>
  function greetings() {
    document.getElementById("para").innerHTML = "Hello World!";
  }
</script>

<button onClick="greetings()">Click</button>', null, null, 12)
on conflict (id) do update set
  paper_id = excluded.paper_id, lesson_id = excluded.lesson_id, number = excluded.number,
  prompt = excluded.prompt, prompt_extra = excluded.prompt_extra, marks = excluded.marks,
  model_answer = excluded.model_answer, model_answer_extra = excluded.model_answer_extra,
  model_answer_note = excluded.model_answer_note, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('443071ad-8843-51dc-b398-ba8d52074b68'::uuid, 'da24b939-0b92-527d-aef3-2c757412a25b'::uuid, 'function greetings()', 1, 0)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('dfbfa260-5ea1-5a9f-8d7d-b1303d49ade5'::uuid, 'da24b939-0b92-527d-aef3-2c757412a25b'::uuid, 'document.getElementById("para")', 1, 1)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('54b2d597-d8c6-5878-ae4a-499913a7c08a'::uuid, 'da24b939-0b92-527d-aef3-2c757412a25b'::uuid, '"Hello World!"', 1, 2)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('6f858418-6511-54d6-a340-7c8d4b4d9a1c'::uuid, 'da24b939-0b92-527d-aef3-2c757412a25b'::uuid, 'الاستدعاء greetings() على زرار', 1, 3)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_questions
  (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order)
values (
  '96f9b9c7-eec0-50a0-897e-fb0657786801'::uuid, '3a5df5e5-fc05-5b02-a0b6-fa4f1dabeb6b'::uuid, 'fbb339cc-7b64-4ecf-a758-d2733165a478'::uuid, 'II.2', 'The form below collects First Name, Last Name and Gender. When the Click button is pressed, getInfo() is called. Write getInfo() so that: if a gender is selected it shows an <h2> "Your Information:" then all the collected information in a paragraph below the button; otherwise it shows an alert "No gender is selected". Finally, show how getInfo() is called.', '<body>
<form name="myform" action="" METHOD="GET">
  First Name: <input type="text" name="firstName" VALUE=""><P>
  Last Name:  <input type="text" name="lastName"  VALUE=""><P>
  Gender:<P>
  <input type="radio" name="gender" value="Male">Male
  <input type="radio" name="gender" value="Female">Female<p>
  <input type="button" NAME="button" Value="Click" onClick="…">
  <p id="info"></p>
</form>
</body>', 3.5, 'function getInfo(form) {
  var firstName = form.firstName.value;
  var lastName  = form.lastName.value;
  var selected  = false;

  for (var i = 0; i < form.gender.length; i++) {
    if (form.gender[i].checked) {
      selected = true;
      break;
    }
  }

  if (selected) {
    var gender = form.gender[i].value;
    var input = "<h2>Your Information: </h2>" +
                "Name: " + firstName + " " + lastName + "<br>" +
                "Gender: " + gender;
    document.getElementById("info").innerHTML = input;
  } else {
    alert("No gender is selected");
  }
}', '<input type="button" NAME="button" Value="Click" onClick="getInfo(this.form)">', null, 13)
on conflict (id) do update set
  paper_id = excluded.paper_id, lesson_id = excluded.lesson_id, number = excluded.number,
  prompt = excluded.prompt, prompt_extra = excluded.prompt_extra, marks = excluded.marks,
  model_answer = excluded.model_answer, model_answer_extra = excluded.model_answer_extra,
  model_answer_note = excluded.model_answer_note, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('1761ea88-e0aa-5753-9719-c1c61072c03f'::uuid, '96f9b9c7-eec0-50a0-897e-fb0657786801'::uuid, 'الدالة بتستقبل الفورم (form) أو بتوصل لعناصره', 1, 0)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('4e50acf0-c43c-5514-9ef9-f9f5c3d6b910'::uuid, '96f9b9c7-eec0-50a0-897e-fb0657786801'::uuid, 'قراءة firstName و lastName من قيم الحقول', 1, 1)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('79ad043e-bccd-5549-800f-2b287e079058'::uuid, '96f9b9c7-eec0-50a0-897e-fb0657786801'::uuid, 'لف على radio buttons وتشيك checked', 1, 2)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('b09ee6c8-4c1d-54d3-901d-f5ef92d821d6'::uuid, '96f9b9c7-eec0-50a0-897e-fb0657786801'::uuid, 'لو فيه اختيار: h2 + البيانات في #info', 1, 3)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('552665cc-7cab-5e8d-a44f-9e89b053291d'::uuid, '96f9b9c7-eec0-50a0-897e-fb0657786801'::uuid, 'لو مفيش اختيار: alert بالنص المطلوب', 1, 4)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('cef01710-2ec5-592e-a43b-08244962ca3d'::uuid, '96f9b9c7-eec0-50a0-897e-fb0657786801'::uuid, 'الاستدعاء getInfo(this.form)', 1, 5)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_questions
  (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order)
values (
  '93d771ca-33f6-58b0-ae18-97d865ea4bdd'::uuid, 'ef0becbe-7cae-59d5-a989-ef22293df65b'::uuid, 'f9dc0da0-cabe-48f5-890e-84c119d9dc6d'::uuid, 'Q1 A(i)', 'Define a process.', null, 3, 'A process is an instance of an executing program, including the current values of the program counter, registers and variables.', null, 'الإجابة من ورقة الامتحان الرسمية.', 14)
on conflict (id) do update set
  paper_id = excluded.paper_id, lesson_id = excluded.lesson_id, number = excluded.number,
  prompt = excluded.prompt, prompt_extra = excluded.prompt_extra, marks = excluded.marks,
  model_answer = excluded.model_answer, model_answer_extra = excluded.model_answer_extra,
  model_answer_note = excluded.model_answer_note, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('23f44ae8-6ae7-52a1-9be2-4172861dea32'::uuid, '93d771ca-33f6-58b0-ae18-97d865ea4bdd'::uuid, 'إنها برنامج أثناء التنفيذ (instance of an executing program)', 1, 0)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('8fe2f949-0890-566a-809c-f401de4843cc'::uuid, '93d771ca-33f6-58b0-ae18-97d865ea4bdd'::uuid, 'ذكرت program counter والـ registers والـ variables', 1, 1)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('8faf9d3b-2619-5d90-b1b8-697b4cf87fb5'::uuid, '93d771ca-33f6-58b0-ae18-97d865ea4bdd'::uuid, 'فرّقت إنها كيان active مش ملف على الديسك', 1, 2)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_questions
  (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order)
values (
  '75f4bc79-9e8c-5d57-b31f-4f5584a7f278'::uuid, 'ef0becbe-7cae-59d5-a989-ef22293df65b'::uuid, '96f184e5-39ca-4154-8ac5-b05e5cb5aa38'::uuid, 'Q1 A(ii)', 'Define an operating system.', null, 3, 'An operating system is a program whose job is to provide user programs with a better, simpler, cleaner model of the computer, and to handle managing all the resources in the computer. It provides abstractions (it hides hardware details) and manages resources.', null, 'الإجابة من ورقة الامتحان الرسمية.', 15)
on conflict (id) do update set
  paper_id = excluded.paper_id, lesson_id = excluded.lesson_id, number = excluded.number,
  prompt = excluded.prompt, prompt_extra = excluded.prompt_extra, marks = excluded.marks,
  model_answer = excluded.model_answer, model_answer_extra = excluded.model_answer_extra,
  model_answer_note = excluded.model_answer_note, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('3275ca3f-2e00-5cac-a1f5-72a2acf091fb'::uuid, '75f4bc79-9e8c-5d57-b31f-4f5584a7f278'::uuid, 'إنه برنامج (program) مش هاردوير', 1, 0)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('c7611286-28f4-5f4f-9042-190f4b23a709'::uuid, '75f4bc79-9e8c-5d57-b31f-4f5584a7f278'::uuid, 'بيوفّر للمستخدم model أبسط وأنظف للكمبيوتر', 1, 1)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('f4fb8487-bc63-5c58-ae49-63e06fccd46a'::uuid, '75f4bc79-9e8c-5d57-b31f-4f5584a7f278'::uuid, 'بيخفي تفاصيل الهاردوير (abstraction)', 1, 2)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('a362938e-8363-5801-bf46-d427e0de0096'::uuid, '75f4bc79-9e8c-5d57-b31f-4f5584a7f278'::uuid, 'بيدير كل موارد الجهاز', 1, 3)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_questions
  (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order)
values (
  'a8d42b5a-f949-573b-b880-e279f406ce08'::uuid, 'ef0becbe-7cae-59d5-a989-ef22293df65b'::uuid, '4502b16f-0dcc-48f6-a524-e2bbcaabc625'::uuid, 'Q1 A(iii)', 'Define a thread.', null, 3, 'A thread is a lightweight process of the running program.', null, 'الإجابة من ورقة الامتحان الرسمية.', 16)
on conflict (id) do update set
  paper_id = excluded.paper_id, lesson_id = excluded.lesson_id, number = excluded.number,
  prompt = excluded.prompt, prompt_extra = excluded.prompt_extra, marks = excluded.marks,
  model_answer = excluded.model_answer, model_answer_extra = excluded.model_answer_extra,
  model_answer_note = excluded.model_answer_note, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('bd0e64c3-74bc-5a17-b14d-3251fbd2503d'::uuid, 'a8d42b5a-f949-573b-b880-e279f406ce08'::uuid, 'lightweight process', 1, 0)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('7e4db702-5142-5d81-b6e8-98cd5611afad'::uuid, 'a8d42b5a-f949-573b-b880-e279f406ce08'::uuid, 'جوه برنامج شغال (of the running program)', 1, 1)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_questions
  (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order)
values (
  'd1bd4662-9143-5bff-8392-0e3bc245c179'::uuid, 'ef0becbe-7cae-59d5-a989-ef22293df65b'::uuid, '96f184e5-39ca-4154-8ac5-b05e5cb5aa38'::uuid, 'Q1 A(iv)', 'Define an interrupt.', null, 3, 'An interrupt temporarily pauses a process''s normal operation.', null, 'الإجابة من ورقة الامتحان الرسمية.', 17)
on conflict (id) do update set
  paper_id = excluded.paper_id, lesson_id = excluded.lesson_id, number = excluded.number,
  prompt = excluded.prompt, prompt_extra = excluded.prompt_extra, marks = excluded.marks,
  model_answer = excluded.model_answer, model_answer_extra = excluded.model_answer_extra,
  model_answer_note = excluded.model_answer_note, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('5b6f6926-c471-5ec7-bd92-6bd06991b6c8'::uuid, 'd1bd4662-9143-5bff-8392-0e3bc245c179'::uuid, 'بيوقف العملية مؤقتًا (temporarily)', 1, 0)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('c10db90f-425d-528c-9923-24e8dc503f11'::uuid, 'd1bd4662-9143-5bff-8392-0e3bc245c179'::uuid, 'مش بيوقفها نهائي', 1, 1)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('5a69b9d2-ab52-5db9-ab56-4b536c6801cd'::uuid, 'd1bd4662-9143-5bff-8392-0e3bc245c179'::uuid, 'بيخلّي المعالج يتعامل مع حدث خارجي', 1, 2)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_questions
  (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order)
values (
  '718cdf2a-10e6-5f02-9666-f2669abb973f'::uuid, 'ef0becbe-7cae-59d5-a989-ef22293df65b'::uuid, 'f9dc0da0-cabe-48f5-890e-84c119d9dc6d'::uuid, 'Q1 A(v)', 'Define a process control block (PCB).', null, 3, 'A process control block is an instance that contains three types of attributes: process identification (PID, UID, parent PID); process control information (process state, scheduling information, etc.); and process state information (user registers, program counter, stack pointer, program status word, memory management information, files, etc.).', null, 'الإجابة من ورقة الامتحان الرسمية.', 18)
on conflict (id) do update set
  paper_id = excluded.paper_id, lesson_id = excluded.lesson_id, number = excluded.number,
  prompt = excluded.prompt, prompt_extra = excluded.prompt_extra, marks = excluded.marks,
  model_answer = excluded.model_answer, model_answer_extra = excluded.model_answer_extra,
  model_answer_note = excluded.model_answer_note, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('a4cc20f7-e03e-58d7-aea1-39579737f091'::uuid, '718cdf2a-10e6-5f02-9666-f2669abb973f'::uuid, 'عرّفت إنه البلوك اللي بيمثل العملية', 1, 0)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('8104c65c-5a04-5110-ac25-06fe0b61ea1e'::uuid, '718cdf2a-10e6-5f02-9666-f2669abb973f'::uuid, 'Process identification: PID / UID / parent PID', 1, 1)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('e6062027-9887-5e06-96bd-62439ad7c5ab'::uuid, '718cdf2a-10e6-5f02-9666-f2669abb973f'::uuid, 'Process control information: الحالة ومعلومات الجدولة', 1, 2)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('a7cb4486-c7df-56fd-920e-498b856829cd'::uuid, '718cdf2a-10e6-5f02-9666-f2669abb973f'::uuid, 'Process state information: registers, PC, stack pointer, files', 1, 3)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_questions
  (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order)
values (
  '2699ff71-b0bd-542b-a21d-93945966cea4'::uuid, 'ef0becbe-7cae-59d5-a989-ef22293df65b'::uuid, 'f9dc0da0-cabe-48f5-890e-84c119d9dc6d'::uuid, 'Q1 B', 'Explain in detail the various process states and the transitions between them.', null, 12, 'States: a new process has just been created (it has a PCB) and is waiting to be admitted, and it may not be in memory yet; a ready process is waiting for the CPU to become available; a running process owns the CPU; a blocked process cannot continue, for example it is waiting for I/O; a terminated process is no longer executable (its PCB may be kept temporarily); a suspended process is swapped out.

Transitions:
1) New to ready: the process is admitted and committed to execution.
2) Running to blocked: for example it waits for input or makes a system call.
3) Ready to running: the process is selected by the scheduler.
4) Blocked to ready: the event happened, for example the I/O finished.
5) Running to ready: the process is preempted, for example by a timer interrupt.
6) Running to exit: the process finished, for example the program ended or an exception was raised.

Interrupts, traps and system calls are the basis of these transitions.', null, 'الإجابة من ورقة الامتحان الرسمية.', 19)
on conflict (id) do update set
  paper_id = excluded.paper_id, lesson_id = excluded.lesson_id, number = excluded.number,
  prompt = excluded.prompt, prompt_extra = excluded.prompt_extra, marks = excluded.marks,
  model_answer = excluded.model_answer, model_answer_extra = excluded.model_answer_extra,
  model_answer_note = excluded.model_answer_note, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('970147ef-12b7-5ad6-a25e-d92c317e8a56'::uuid, '2699ff71-b0bd-542b-a21d-93945966cea4'::uuid, 'عدّدت الحالات: new / ready / running / blocked / terminated', 1, 0)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('9614ab47-5cf3-5238-bd25-fdb2171529df'::uuid, '2699ff71-b0bd-542b-a21d-93945966cea4'::uuid, 'شرحت معنى كل حالة', 1, 1)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('f886a156-8d83-5cc6-a198-7c360c9fe963'::uuid, '2699ff71-b0bd-542b-a21d-93945966cea4'::uuid, 'الستة انتقالات الأساسية', 1, 2)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('50d092a0-94d8-51bd-b76f-298db27bbe1e'::uuid, '2699ff71-b0bd-542b-a21d-93945966cea4'::uuid, 'مثال حقيقي لكل انتقال (I/O, timer interrupt, system call)', 1, 3)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('696ea202-d606-5f2f-a683-6947b15caf2f'::uuid, '2699ff71-b0bd-542b-a21d-93945966cea4'::uuid, 'ذكرت إن الـ interrupts والـ system calls أساس الانتقالات', 1, 4)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_questions
  (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order)
values (
  '6f16a27c-e3a4-5177-b029-ab064b1b889e'::uuid, 'ef0becbe-7cae-59d5-a989-ef22293df65b'::uuid, 'f9dc0da0-cabe-48f5-890e-84c119d9dc6d'::uuid, 'Q2 A', 'State the context switching steps for processes.', null, 6, '1) Save the process state (program counter, registers).
2) Update the PCB (running to ready or blocked).
3) Move the PCB to the appropriate queue (ready or blocked).
4) Run the scheduler and select a new process.
5) Update the new PCB to the running state.
6) Update the memory management unit (MMU).
7) Restore the new process.', null, 'الإجابة من ورقة الامتحان الرسمية.', 20)
on conflict (id) do update set
  paper_id = excluded.paper_id, lesson_id = excluded.lesson_id, number = excluded.number,
  prompt = excluded.prompt, prompt_extra = excluded.prompt_extra, marks = excluded.marks,
  model_answer = excluded.model_answer, model_answer_extra = excluded.model_answer_extra,
  model_answer_note = excluded.model_answer_note, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('8b43efa8-d649-5e98-a7c6-9679eacfdb84'::uuid, '6f16a27c-e3a4-5177-b029-ab064b1b889e'::uuid, 'حفظ حالة العملية القديمة (PC + registers)', 1, 0)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('7b92ed52-a7e5-5c3a-9814-5e8123a1c22a'::uuid, '6f16a27c-e3a4-5177-b029-ab064b1b889e'::uuid, 'تحديث PCB ونقلها للطابور المناسب', 1, 1)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('e11469f1-df5e-57ee-9340-d8556e8bea80'::uuid, '6f16a27c-e3a4-5177-b029-ab064b1b889e'::uuid, 'تشغيل الـ scheduler واختيار عملية جديدة', 1, 2)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('a3767734-26b4-55f7-bd65-06298bce5fae'::uuid, '6f16a27c-e3a4-5177-b029-ab064b1b889e'::uuid, 'تحديث الـ MMU', 1, 3)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('24921369-69c6-56f6-ad5f-9ec5aec1ef75'::uuid, '6f16a27c-e3a4-5177-b029-ab064b1b889e'::uuid, 'استعادة العملية الجديدة', 1, 4)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_questions
  (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order)
values (
  'fa91856a-af57-5283-8cf4-3f46f6ec4200'::uuid, 'ef0becbe-7cae-59d5-a989-ef22293df65b'::uuid, 'cad14f5a-4065-4166-833f-73e54402ed7c'::uuid, 'Q2 B', 'List the system calls for process creation and termination.', null, 5, 'Creation: Unix fork() (an exact copy of the parent) and exec(); Windows NTCreateProcess(); Linux clone().
Termination: UNIX/Linux exit() and kill(); Windows TerminateProcess().', null, 'الإجابة من ورقة الامتحان الرسمية.', 21)
on conflict (id) do update set
  paper_id = excluded.paper_id, lesson_id = excluded.lesson_id, number = excluded.number,
  prompt = excluded.prompt, prompt_extra = excluded.prompt_extra, marks = excluded.marks,
  model_answer = excluded.model_answer, model_answer_extra = excluded.model_answer_extra,
  model_answer_note = excluded.model_answer_note, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('cb687967-aef2-509a-82dd-cf7ffbff7784'::uuid, 'fa91856a-af57-5283-8cf4-3f46f6ec4200'::uuid, 'fork() في Unix', 1, 0)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('3fc23cd8-6dd5-5ba1-8ac0-dd04218cfed0'::uuid, 'fa91856a-af57-5283-8cf4-3f46f6ec4200'::uuid, 'exec()', 1, 1)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('738bff48-7e6e-51d1-b53c-174de2d41e8e'::uuid, 'fa91856a-af57-5283-8cf4-3f46f6ec4200'::uuid, 'NTCreateProcess() في Windows', 1, 2)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('a978a875-2490-5e19-a789-0ee8a4248a2b'::uuid, 'fa91856a-af57-5283-8cf4-3f46f6ec4200'::uuid, 'exit() / kill() للإنهاء', 1, 3)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order)
values ('70e1cb56-5291-5be5-bbe0-3d6bea728cd6'::uuid, 'fa91856a-af57-5283-8cf4-3f46f6ec4200'::uuid, 'TerminateProcess() في Windows', 1, 4)
on conflict (id) do update set label = excluded.label, weight = excluded.weight, sort_order = excluded.sort_order;
