-- 043: more written questions (SA, DB, Kotlin) + paper label fix.
-- Additive only: inserts into written_* tables from migration 037.
begin;
insert into public.written_papers (id, subject_id, label, kind, academic_year, exam_date, marks_total, duration, source_url, source_note, sort_order) values ('38b7da37-50e8-5d62-a665-c999d7a85578'::uuid, 'f8a509c8-3800-499f-8bc1-381a77cf847f'::uuid, $q$Final 2023-2024$q$, $q$final$q$, $q$2023-2024$q$, null, null, $q$2 hours$q$, null, $q$ورقة الامتحان الرسمية (من ملف Final 23-24 & 24-25 IT302-SA). Q3 (التطبيع) بس الجدول في الصورة مش واضح 100% فالإجابة بالشكل العام. الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من ملخص الدرس في الموقع ومن الكتاب المقرر، وراجعها مع المحاضرة.$q$, 23) on conflict (id) do nothing;
insert into public.written_papers (id, subject_id, label, kind, academic_year, exam_date, marks_total, duration, source_url, source_note, sort_order) values ('50034439-2e3e-5abe-88a1-9e6eee4d95c3'::uuid, 'f8a509c8-3800-499f-8bc1-381a77cf847f'::uuid, $q$Final (Wheelies case, year not shown)$q$, $q$final$q$, null, null, null, null, null, $q$ورقة من ملف Final 23-24 & 24-25 IT302-SA، السنة مش مكتوبة على الصفحة. الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من ملخص الدرس في الموقع ومن الكتاب المقرر، وراجعها مع المحاضرة.$q$, 24) on conflict (id) do nothing;
insert into public.written_papers (id, subject_id, label, kind, academic_year, exam_date, marks_total, duration, source_url, source_note, sort_order) values ('4be66c43-260f-5407-8804-9a51b109fede'::uuid, 'f8a509c8-3800-499f-8bc1-381a77cf847f'::uuid, $q$Midterm 2021$q$, $q$midterm$q$, $q$2021$q$, null, null, $q$1 hour$q$, null, $q$ورقة الامتحان الرسمية (ملف Midterm 2021 IT302-SA). الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من ملخص الدرس في الموقع ومن الكتاب المقرر، وراجعها مع المحاضرة.$q$, 25) on conflict (id) do nothing;
insert into public.written_papers (id, subject_id, label, kind, academic_year, exam_date, marks_total, duration, source_url, source_note, sort_order) values ('d8669f4d-36f1-5001-a463-3b75819d7b61'::uuid, 'ee8d692b-d08e-4344-9113-a55b55b79b91'::uuid, $q$Final 2022-2023 (selected questions)$q$, $q$final$q$, $q$2022-2023$q$, null, null, $q$2 hours$q$, null, $q$ورقة الامتحان الرسمية (ملف IT301 Final 22-23). اخترنا الأسئلة المقالية/البرمجية بس. الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 26) on conflict (id) do nothing;
insert into public.written_papers (id, subject_id, label, kind, academic_year, exam_date, marks_total, duration, source_url, source_note, sort_order) values ('e99c89db-084b-54f4-a4b2-b4c73dfbe3ed'::uuid, 'e7ae3091-985d-43d5-8ec0-74c7d40d0ea5'::uuid, $q$Final Jan 2022 (Q1, Q3, Q4)$q$, $q$final$q$, $q$2021-2022$q$, null, null, $q$2 hours$q$, null, $q$ورقة الامتحان الرسمية (ملف Database Final - 22 / IT304 يناير 2022). السؤال الأول (جزء) والتالت والرابع. التاني True/False متسابش. الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 27) on conflict (id) do nothing;
insert into public.written_papers (id, subject_id, label, kind, academic_year, exam_date, marks_total, duration, source_url, source_note, sort_order) values ('221d804b-12fd-5a2d-9771-f8d306d60a32'::uuid, 'e7ae3091-985d-43d5-8ec0-74c7d40d0ea5'::uuid, $q$Final Sep 2022 (Q1, Q5)$q$, $q$final$q$, $q$2021-2022$q$, null, null, $q$2 hours$q$, null, $q$ورقة الدور التاني (ملف Database Final - Summer - 22 / 22 سبتمبر 2022). الأسئلة الكتابية: الأول (جزء) والخامس. الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 28) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('57d33ee0-797c-5cfe-8947-dcdf57f050bd'::uuid, '8c5905db-2378-5ab6-94c1-3ef450fa98dd'::uuid, '043e4b77-1add-4770-aebc-7bdc397b8f87'::uuid, $q$Q2-A$q$, $q$Golden Racquet case study, section A: Produce (only) two use case(s) representing the management of Golden Racquet tennis club (described in the case study).$q$, $q$Case study: Golden Racquet is a tennis club. The club has a number of playing courts. Most members are local people. The club is open daily from 10:00am to 8:00pm. New members are approved and registered by the club manager. When registered, new members provide their name, address, telephone number, etc. and after the registration they are given a unique member number. The club encourages its members to join teams, although each member can only belong to one team. When a member decides to join a team, he/she should contact a receptionist either by phone or at the club, and he/she will carry out the appropriate procedure. Playing sessions (one hour long) can be booked by either a team leader or by an individual member. Each session belongs to a specific price band according to its time, day of the week, etc. The session booking may subsequently be cancelled by the person who booked it. In such a case the session will become available for rebooking. Session records are created by the manager a few weeks in advance i.e. members have a couple of weeks to book sessions. Each session is identified by its date, time and court number. Session records are deleted 6 months after their dates.$q$, null, $q$Use case 1: Register New Member.
Actor: Club manager. Trigger: a new member applies to join the club.
Preconditions: the manager is logged in.
Normal course: 1) Manager enters the applicant's name, address, telephone number and other details. 2) Manager approves the application. 3) System creates the member record and generates a unique member number. 4) System shows the member number to give to the member.
Alternative: the applicant is already a member, so the system shows the existing record.
Exception: required details are missing, so the system rejects the record.
Postcondition: a new member exists with a unique member number.

Use case 2: Create Session Records.
Actor: Club manager. Trigger: a few weeks before the playing dates, the manager prepares new sessions.
Preconditions: the courts and price bands are defined.
Normal course: 1) Manager chooses the date range. 2) For each date, time and court number the system creates a one-hour session record. 3) System assigns each session its price band (by time and day of the week). 4) System saves the records and marks them available for booking.
Exception: a session with the same date, time and court already exists, so the system rejects the duplicate.
Postcondition: sessions are available for members to book.

(Other valid management use cases: Delete Old Session Records after 6 months, Approve Membership, Manage Teams.)$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من ملخص الدرس في الموقع ومن الكتاب المقرر، وراجعها مع المحاضرة.$q$, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('553b6b02-8d47-56f2-8027-217ff2cf1c45'::uuid, '57d33ee0-797c-5cfe-8947-dcdf57f050bd'::uuid, $q$Two use cases about management (the manager is the main actor)$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('09f8d187-70a4-5f7a-97e9-126fb8aa9ad8'::uuid, '57d33ee0-797c-5cfe-8947-dcdf57f050bd'::uuid, $q$Each has name, actor and trigger$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('353c2a23-78e8-5359-8be3-01f9cab3d897'::uuid, '57d33ee0-797c-5cfe-8947-dcdf57f050bd'::uuid, $q$Each has a normal course with clear steps$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('07455775-9031-561f-84da-9c79bc54d27b'::uuid, '57d33ee0-797c-5cfe-8947-dcdf57f050bd'::uuid, $q$Mentions preconditions or postconditions, and an alternative or exception$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('257bfd9e-1e9f-5785-aadd-a9c05b161354'::uuid, '8c5905db-2378-5ab6-94c1-3ef450fa98dd'::uuid, 'aff91ca6-261f-4b8e-9c1d-d572bb35e79e'::uuid, $q$Q2-B$q$, $q$Section B: List the processes and the external entities that you would include on a top-level data flow diagram (DFD) of the Golden Racquet tennis club. (You do not need to draw the DFD.)$q$, null, null, $q$Processes (Level 0 DFD children, verb phrases):
1) Register member (manager approves, member number issued)
2) Manage team membership (member joins a team)
3) Book session
4) Cancel session booking
5) Create session records
6) Delete old session records (older than 6 months)

External entities: Member (an individual member), Team leader, Club manager, Receptionist.

Data stores (if asked): Members, Teams, Sessions, Bookings, Price bands.$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من ملخص الدرس في الموقع ومن الكتاب المقرر، وراجعها مع المحاضرة.$q$, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('6aa7ebfa-59d3-5246-8970-b095b07d0a38'::uuid, '257bfd9e-1e9f-5785-aadd-a9c05b161354'::uuid, $q$Lists the main processes (register member, join team, book session, cancel booking, create/delete session records)$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('1926d861-1e1e-5457-b34c-5015a5c4afba'::uuid, '257bfd9e-1e9f-5785-aadd-a9c05b161354'::uuid, $q$Process names are verb phrases$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('2dc9903b-54c1-5e3d-8a06-9560ea160a92'::uuid, '257bfd9e-1e9f-5785-aadd-a9c05b161354'::uuid, $q$Lists the external entities (member, team leader, manager, receptionist)$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('77bcd8a5-4253-527b-942d-e9a2e21a6142'::uuid, '257bfd9e-1e9f-5785-aadd-a9c05b161354'::uuid, $q$Does not put a data store or a process as an external entity$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('6077b857-b0fd-5030-857c-f3f2f4556a74'::uuid, '8c5905db-2378-5ab6-94c1-3ef450fa98dd'::uuid, '10f4b1f3-2b18-4c6b-9121-04f6a670529a'::uuid, $q$Q2-C$q$, $q$Section C: Two common techniques for gathering requirements are interviews and questionnaires. Choose one of these techniques and describe how an analyst would prepare for it and carry it out.$q$, null, null, $q$Chosen technique: Interviews.

Preparing:
1) Decide what information is needed and who to interview (the manager, receptionist, team leaders, some members). Start with the top level and move down.
2) Read the background first (existing forms, booking records).
3) Prepare the questions: open-ended questions for opinions and detail, closed-ended questions for facts. Order them from general to specific.
4) Schedule the interview, tell the person the purpose and how long it will take, and confirm the time.

Carrying it out:
1) Open: introduce yourself, state the purpose, ask permission to take notes.
2) Ask the prepared questions, listen carefully, and ask follow-up questions. Separate facts from opinions.
3) Take notes (or record with permission).
4) Close: summarize what you heard, ask if anything was missed, and thank the person.

After: write the interview report quickly, send it to the interviewee to confirm, and follow up on open points.$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من ملخص الدرس في الموقع ومن الكتاب المقرر، وراجعها مع المحاضرة.$q$, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('39afa054-817d-5262-90c8-3d8ca17b42f9'::uuid, '6077b857-b0fd-5030-857c-f3f2f4556a74'::uuid, $q$Chooses one technique (interview or questionnaire)$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('1db7812f-6cb8-5e8e-a587-6b238ff5838f'::uuid, '6077b857-b0fd-5030-857c-f3f2f4556a74'::uuid, $q$Preparation: choose interviewees, prepare questions (open/closed), schedule$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('0eb4ac98-6510-557c-91f9-d59a731c9f53'::uuid, '6077b857-b0fd-5030-857c-f3f2f4556a74'::uuid, $q$Carrying out: opening, asking and listening, taking notes, closing$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('40d6a5f7-58af-590b-ace1-1e1917b1b1c3'::uuid, '6077b857-b0fd-5030-857c-f3f2f4556a74'::uuid, $q$Follow-up: write the report and confirm it with the interviewee$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('c2543ff9-8e23-5edf-9ab1-481d54fa9629'::uuid, '38b7da37-50e8-5d62-a665-c999d7a85578'::uuid, 'aff91ca6-261f-4b8e-9c1d-d572bb35e79e'::uuid, $q$Q1-A$q$, $q$Golden Racquet tennis club case study (the same scenario as in the 2024-2025 final). A: List the processes and the external entities that you would include on a top-level data flow diagram (DFD) of the Golden Racquet tennis club. (You do not need to draw the DFD.)$q$, $q$Case study: Golden Racquet is a tennis club. The club has a number of playing courts. Most members are local people. The club is open daily from 10:00am to 8:00pm. New members are approved and registered by the club manager. When registered, new members provide their name, address, telephone number, etc. and after the registration they are given a unique member number. The club encourages its members to join teams, although each member can only belong to one team. When a member decides to join a team, he/she should contact a receptionist either by phone or at the club, and he/she will carry out the appropriate procedure. Playing sessions (one hour long) can be booked by either a team leader or by an individual member. Each session belongs to a specific price band according to its time, day of the week, etc. The session booking may subsequently be cancelled by the person who booked it. In such a case the session will become available for rebooking. Session records are created by the manager a few weeks in advance i.e. members have a couple of weeks to book sessions. Each session is identified by its date, time and court number. Session records are deleted 6 months after their dates.$q$, null, $q$Processes (Level 0 DFD children, verb phrases):
1) Register member (manager approves, member number issued)
2) Manage team membership (member joins a team)
3) Book session
4) Cancel session booking
5) Create session records
6) Delete old session records (older than 6 months)

External entities: Member (an individual member), Team leader, Club manager, Receptionist.

Data stores (if asked): Members, Teams, Sessions, Bookings, Price bands.$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من ملخص الدرس في الموقع ومن الكتاب المقرر، وراجعها مع المحاضرة.$q$, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('9eecd0de-87ba-5d36-999d-8a3eef6ce1a5'::uuid, 'c2543ff9-8e23-5edf-9ab1-481d54fa9629'::uuid, $q$Lists the main processes (register member, join team, book session, cancel booking, create/delete session records)$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('d4b1c172-95b9-5547-8a8d-13afdb98f30c'::uuid, 'c2543ff9-8e23-5edf-9ab1-481d54fa9629'::uuid, $q$Process names are verb phrases$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('433d6546-9eec-55ba-bb3e-0864912e4235'::uuid, 'c2543ff9-8e23-5edf-9ab1-481d54fa9629'::uuid, $q$Lists the external entities (member, team leader, manager, receptionist)$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('b995a38d-f4d2-59dd-add4-5097f569e959'::uuid, 'c2543ff9-8e23-5edf-9ab1-481d54fa9629'::uuid, $q$Does not put a data store or a process as an external entity$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('42800061-393d-53b7-a3e4-c07330910920'::uuid, '38b7da37-50e8-5d62-a665-c999d7a85578'::uuid, '74815546-7fa1-440c-a102-436c8b3faedd'::uuid, $q$Q1-B$q$, $q$B: Create the ERD of the Golden Racquet tennis system.$q$, null, null, $q$Entities and attributes:
- MEMBER (member_number [PK], name, address, telephone, team_id [FK])
- TEAM (team_id [PK], team_name, team_leader [FK to MEMBER])
- PRICE_BAND (band_id [PK], description, price)
- SESSION (date + time + court_number [composite PK], band_id [FK])
- BOOKING (booking_id [PK], member_number [FK], date, time, court_number [FK to SESSION], booking_date, status)

Relationships:
- TEAM 1:M MEMBER (a member belongs to only one team, a team has many members). The team leader is one of the members.
- PRICE_BAND 1:M SESSION (each session has one price band).
- MEMBER 1:M BOOKING (a member or team leader books many sessions).
- SESSION 1:M BOOKING over time (a session can be booked again after a cancellation, but only one active booking at a time).

A cancelled booking keeps its record with status = cancelled, or is deleted, and the session becomes available again.$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من ملخص الدرس في الموقع ومن الكتاب المقرر، وراجعها مع المحاضرة.$q$, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('82d452ff-5d56-5762-b380-4ddd15998337'::uuid, '42800061-393d-53b7-a3e4-c07330910920'::uuid, $q$Entities Member, Team, Session, Price band (and Booking)$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('e7d14efa-d5d8-52ec-a21e-2b226ba5126c'::uuid, '42800061-393d-53b7-a3e4-c07330910920'::uuid, $q$Correct keys: member number, session identified by date + time + court number$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('463eea0c-17c3-5d0b-a323-11ca66eadb57'::uuid, '42800061-393d-53b7-a3e4-c07330910920'::uuid, $q$Team 1:M Member (a member belongs to only one team)$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('05ed15b5-30c4-5aba-911a-5b1ed6604b41'::uuid, '42800061-393d-53b7-a3e4-c07330910920'::uuid, $q$Price band 1:M Session$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('aef6b665-499c-54dc-9d92-093ef482efaa'::uuid, '42800061-393d-53b7-a3e4-c07330910920'::uuid, $q$Member books Session through a Booking (M:N resolved)$q$, 1, 5) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('fb7c1097-0172-5c18-934d-3d2122574c85'::uuid, '38b7da37-50e8-5d62-a665-c999d7a85578'::uuid, '043e4b77-1add-4770-aebc-7bdc397b8f87'::uuid, $q$Q2$q$, $q$Create a single use case for a dentist office system. This use case represents the following scenario: When a patient calls to schedule a new appointment, the receptionist checks the appointment file for an available time. Once a good time is found for the patient, the appointment is scheduled. If the patient is a new patient, an incomplete entry is made in the patient file; the patient information (name, address, phone, date of birth) will be collected when he arrives for the appointment. Write the use case which identifies the major information and steps of the above scenario. Identify the input/output information for each use case step.$q$, null, null, $q$Use case name: Schedule Appointment. ID: UC-1.
Actor: Receptionist (the patient is a secondary actor by phone). Trigger: a patient calls to schedule a new appointment.
Preconditions: the receptionist is logged in and the appointment file is available.

Normal course (input / output for each step):
1. The patient calls and asks for an appointment. Input: patient name, preferred date and time. Output: none.
2. The receptionist checks the appointment file for an available time. Input: requested date/time range. Output: list of available times.
3. The receptionist offers a time and the patient accepts. Input: chosen time. Output: confirmation of the slot.
4. The system schedules the appointment. Input: patient name, date, time. Output: appointment record and confirmation.

Alternative course:
- 2a. No available time at the requested time: the receptionist offers other times (back to step 2).
- 3a. New patient: the system makes an incomplete entry in the patient file with the name and phone. Output: new patient record (incomplete). The full information (name, address, phone, date of birth) is collected when the patient arrives.

Exception: the patient does not accept any time, so no appointment is scheduled.

Postconditions: the appointment is saved in the appointment file; for a new patient an incomplete patient record exists.$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من ملخص الدرس في الموقع ومن الكتاب المقرر، وراجعها مع المحاضرة.$q$, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('5e5145c9-8010-566e-8c3a-dbdbccef6303'::uuid, 'fb7c1097-0172-5c18-934d-3d2122574c85'::uuid, $q$Use case name, actor and trigger$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('29584e47-47ad-592a-9705-24b38a7b0da8'::uuid, 'fb7c1097-0172-5c18-934d-3d2122574c85'::uuid, $q$Preconditions and postconditions$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('0b0effdd-ae47-55a9-aaa7-9f9348169ad8'::uuid, 'fb7c1097-0172-5c18-934d-3d2122574c85'::uuid, $q$Normal course as numbered steps$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('373ca51c-d7fa-5864-a6a8-c368091f30b5'::uuid, 'fb7c1097-0172-5c18-934d-3d2122574c85'::uuid, $q$Input and output information for each step$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('70b77b77-94ec-5ab7-9f96-5302d6d9b86a'::uuid, 'fb7c1097-0172-5c18-934d-3d2122574c85'::uuid, $q$Alternative course for a new patient (incomplete patient entry, details collected on arrival)$q$, 1, 5) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('4c600933-be0d-567b-a0b2-f5b214351f56'::uuid, 'fb7c1097-0172-5c18-934d-3d2122574c85'::uuid, $q$Alternative or exception for no available time$q$, 1, 6) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('6cabc791-609e-5cd1-8450-b1878eb96e59'::uuid, '38b7da37-50e8-5d62-a665-c999d7a85578'::uuid, '74815546-7fa1-440c-a102-436c8b3faedd'::uuid, $q$Q3$q$, $q$The table shows an example of a list of appointments arranged with doctors (Doctor no. 1 Smith J room G5 with appointments, Doctor no. 3 Mills D room G2, Doctor no. 4 Fitzgerald J room G3, each appointment has date, time, patient no. and patient name). A: Normalize the above table (i.e., create the appropriate tables) to produce a set of relations in the second normal form. B: Draw an entity relationship diagram (ERD) based on the relations produced in part A.$q$, null, null, $q$A) Second normal form: remove partial dependencies. The key of the repeating appointment data is (doctor_no, appointment_date, appointment_time).

- DOCTOR (doctor_no [PK], doctor_name, doctor_room_no) because name and room depend only on doctor_no.
- PATIENT (patient_no [PK], patient_name) because patient name depends only on patient_no.
- APPOINTMENT (doctor_no [PK, FK], appointment_date [PK], appointment_time [PK], patient_no [FK]).

B) ERD: DOCTOR 1:M APPOINTMENT (a doctor has many appointments). PATIENT 1:M APPOINTMENT (a patient can have many appointments). APPOINTMENT is the associative entity between DOCTOR and PATIENT (M:N).$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من ملخص الدرس في الموقع ومن الكتاب المقرر، وراجعها مع المحاضرة. ملحوظة: الجدول في صورة الامتحان مش واضح بالكامل، فالأعمدة مأخوذة من اللي ظاهر.$q$, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('2d5e30d1-87cf-57e5-a93a-d81a8157a6be'::uuid, '6cabc791-609e-5cd1-8450-b1878eb96e59'::uuid, $q$Starts from the unnormalized table and removes the repeating group (1NF)$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('92968629-a099-58da-94a7-363518d5d2ce'::uuid, '6cabc791-609e-5cd1-8450-b1878eb96e59'::uuid, $q$Removes partial dependencies: doctor name and room depend on doctor_no only$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('37505369-1316-5e3d-a072-0a1f00fdc799'::uuid, '6cabc791-609e-5cd1-8450-b1878eb96e59'::uuid, $q$Separates patient (patient_no, patient_name)$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('4ff8f213-d67f-55a0-bc9c-a4bef4e1109e'::uuid, '6cabc791-609e-5cd1-8450-b1878eb96e59'::uuid, $q$Appointment table has the composite key and a foreign key to patient$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('562a7d20-45b2-5832-9c42-f3ec93204a1b'::uuid, '6cabc791-609e-5cd1-8450-b1878eb96e59'::uuid, $q$ERD: Doctor 1:M Appointment and Patient 1:M Appointment$q$, 1, 5) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('0cecaa8b-9151-5524-bce4-5c49a5709313'::uuid, '50034439-2e3e-5abe-88a1-9e6eee4d95c3'::uuid, '043e4b77-1add-4770-aebc-7bdc397b8f87'::uuid, $q$Q4-A$q$, $q$Produce a use case for the normal scenario of the use case 'Place an order'.$q$, $q$Scenario: Wheelies is a bicycle manufacturing company based in Holland. Wheelies buy all the parts for its bicycles from various suppliers around the world. The parts are then assembled in the factory in Holland to produce a number of different bicycle models. Customers of Wheelies place orders for the bicycles they require, and delivery is estimated to take three weeks. Each customer order can consist of more than one model of bicycle, and the required quantity of each model is also recorded on the order. At the end of each week a forecast is produced so the manufacturing department knows how many of each bicycle model it needs to produce in the following week. The forecast is based on the number of each model in stock and the quantity of each model ordered by customers. The forecast is also used to place purchase orders for parts from the suppliers so that all the necessary parts are available for the week's production. Each individual bicycle that is assembled has a unique code stamped on the frame. When a customer order is ready for dispatch, the frame code of each actual bicycle allocated to that customer order is recorded so that each bicycle can be traced to a particular customer. Deliveries to customers can be arranged for complete or partial orders. The computerized system for Wheelies allows customers to place their orders over the internet. Wheelies sells to cycle shops not individuals, therefore they invoice and collect payment after delivery of the bicycles.$q$, null, $q$Use case: Place an Order. Actor: Customer (cycle shop). Trigger: the customer chooses Place Order on the website.
Preconditions: the customer is registered and logged in. The bicycle models and stock are available.

Normal course:
1. The customer selects Place Order.
2. The system shows the available bicycle models.
3. The customer selects a model and enters the required quantity (repeated for each model on the order).
4. The customer confirms the order.
5. The system records the order with its lines (model, quantity), gives it an order number and shows the estimated delivery (about three weeks).
6. The system shows a confirmation. No payment is taken now, because the shop is invoiced after delivery.

Postconditions: the order is saved and will be used in the weekly forecast.$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من ملخص الدرس في الموقع ومن الكتاب المقرر، وراجعها مع المحاضرة.$q$, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('41618982-393f-513c-a201-83deae4172a4'::uuid, '0cecaa8b-9151-5524-bce4-5c49a5709313'::uuid, $q$Name, actor, trigger$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('1304bd97-dde4-5f00-a10d-714debdb8813'::uuid, '0cecaa8b-9151-5524-bce4-5c49a5709313'::uuid, $q$Preconditions$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('587bab7e-1ecc-5040-bddd-78204540c6cc'::uuid, '0cecaa8b-9151-5524-bce4-5c49a5709313'::uuid, $q$Normal course with steps in order (select model, quantity, confirm, record order, show confirmation)$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('16384bac-6d63-5321-a0b5-da4af5e87f7b'::uuid, '0cecaa8b-9151-5524-bce4-5c49a5709313'::uuid, $q$Order has more than one model and a quantity for each$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('6cac4b27-1214-5783-8312-0bb8f82b6633'::uuid, '0cecaa8b-9151-5524-bce4-5c49a5709313'::uuid, $q$Notes that payment is by invoice after delivery, not at ordering$q$, 1, 5) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('5cb8c595-8adf-5412-9a73-6ba5df5996ea'::uuid, '0cecaa8b-9151-5524-bce4-5c49a5709313'::uuid, $q$Postconditions$q$, 1, 6) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('370356e6-1921-55ac-94e6-dc172830b148'::uuid, '50034439-2e3e-5abe-88a1-9e6eee4d95c3'::uuid, 'aff91ca6-261f-4b8e-9c1d-d572bb35e79e'::uuid, $q$Q4-B$q$, $q$Draw a DFD for the use case in point A.$q$, null, null, $q$Level 0 (context): External entity Customer (cycle shop) sends "Order details" to the process 0 Place order system, and receives "Order confirmation" back.

Level 1:
- 1 Show models: reads D1 Bicycle models (and stock) and sends "Available models" to the Customer.
- 2 Record order: receives "Order details" (model, quantity) from the Customer, validates them, and writes to D2 Orders (order header and order lines).
- 3 Confirm order: reads D2 Orders and sends "Order confirmation" (order number, estimated delivery) to the Customer.

Balance: the flows Order details (in) and Order confirmation (out) are the same at both levels.$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من ملخص الدرس في الموقع ومن الكتاب المقرر، وراجعها مع المحاضرة.$q$, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('bf5a510b-04f0-5713-b944-1a219eb95f6e'::uuid, '370356e6-1921-55ac-94e6-dc172830b148'::uuid, $q$Customer as an external entity$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('be6866df-431c-5d37-980d-405a552ce2ba'::uuid, '370356e6-1921-55ac-94e6-dc172830b148'::uuid, $q$Processes named with verbs (show models, record order, confirm order)$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('121d0e0f-99ab-5688-ac81-23eeda9199cf'::uuid, '370356e6-1921-55ac-94e6-dc172830b148'::uuid, $q$Data stores for Bicycle models and Orders$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('63b1aa1e-a3b3-5f43-8ede-fd4437d5bfe7'::uuid, '370356e6-1921-55ac-94e6-dc172830b148'::uuid, $q$Labeled data flows between all elements with no data store connected to an entity directly$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('6c591424-76e2-550e-b6ce-b6be44596bfb'::uuid, '370356e6-1921-55ac-94e6-dc172830b148'::uuid, $q$Inputs and outputs match the context diagram (balanced)$q$, 1, 5) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('9600ba69-d3db-5794-8faa-88e00fc328f0'::uuid, '50034439-2e3e-5abe-88a1-9e6eee4d95c3'::uuid, '043e4b77-1add-4770-aebc-7bdc397b8f87'::uuid, $q$Q4-C$q$, $q$Explain what an alternative scenario is in a use case description, and why it may occur.$q$, null, null, $q$An alternative scenario (alternative course) is a different but still successful path through the use case. The normal course is the usual path, and the alternative course is a variation that still ends with the goal of the use case achieved.

It may occur because of a choice by the user, a special condition in the data, or a different way to do a step. Example: the customer orders a model that is out of stock, so the system offers a partial order or a later delivery, and the order is still placed.

Do not confuse it with an exception: an exception is a path that ends unsuccessfully (the use case goal is not reached).$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من ملخص الدرس في الموقع ومن الكتاب المقرر، وراجعها مع المحاضرة.$q$, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('fc5f80fd-0af4-5c68-8c29-18b47a682dad'::uuid, '9600ba69-d3db-5794-8faa-88e00fc328f0'::uuid, $q$Defines it as a variation of the normal course that still ends successfully$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('5ceee58d-21d5-5838-ad8c-19bce543c7f8'::uuid, '9600ba69-d3db-5794-8faa-88e00fc328f0'::uuid, $q$Gives a reason it occurs (user choice, special condition, different way to do a step)$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('9d029aac-ece2-5396-a1bb-9edbee521535'::uuid, '9600ba69-d3db-5794-8faa-88e00fc328f0'::uuid, $q$Gives an example$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('5615d73e-76dd-5e04-9cc8-0088f11bc7b8'::uuid, '9600ba69-d3db-5794-8faa-88e00fc328f0'::uuid, $q$Separates it from an exception (ends unsuccessfully)$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('da4fd25f-22eb-5cbb-9cdd-4a7f0af2d177'::uuid, '50034439-2e3e-5abe-88a1-9e6eee4d95c3'::uuid, '043e4b77-1add-4770-aebc-7bdc397b8f87'::uuid, $q$Q4-D$q$, $q$Write the alternative scenarios for the use case description in point A.$q$, null, null, $q$Alternative courses for Place an Order:
- A1 (step 3): the required quantity is more than the stock. The system offers a partial delivery or a later date, the customer accepts, and the order is placed with that choice (complete or partial delivery is allowed).
- A2 (step 3): the customer repeats step 3 to add more than one model to the same order.
- A3 (step 4): the customer chooses Save order as draft instead of confirming, and finishes it later.
- A4 (step 4): the customer asks for a complete delivery or a partial delivery. The choice is saved on the order.

Exception (ends unsuccessfully): the customer is not registered or the session times out. The system does not record the order.$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من ملخص الدرس في الموقع ومن الكتاب المقرر، وراجعها مع المحاضرة.$q$, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('71b353c0-dbbf-5edd-b1e5-3bb4d143b412'::uuid, 'da4fd25f-22eb-5cbb-9cdd-4a7f0af2d177'::uuid, $q$Alternative courses refer to a step in the normal course$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('121b987c-0b0a-5f16-9bf0-6a436c9cd718'::uuid, 'da4fd25f-22eb-5cbb-9cdd-4a7f0af2d177'::uuid, $q$At least two realistic alternative courses (out of stock/partial delivery, more models, complete vs partial delivery)$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('f6471199-1fed-5738-b465-81b80134e0a7'::uuid, 'da4fd25f-22eb-5cbb-9cdd-4a7f0af2d177'::uuid, $q$Each alternative says how the flow continues and ends successfully$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('0a367958-9f67-58a5-b396-2f55b453eb27'::uuid, 'da4fd25f-22eb-5cbb-9cdd-4a7f0af2d177'::uuid, $q$Separates exceptions that end unsuccessfully$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('b1a5c601-5edf-5ee1-b859-9bcbc29b5f31'::uuid, '4be66c43-260f-5407-8804-9a51b109fede'::uuid, '10f4b1f3-2b18-4c6b-9121-04f6a670529a'::uuid, $q$Q1$q$, $q$What are the basic steps of an interview during the analysis phase?$q$, null, null, $q$1) Select interviewees: identify the people who know the area and cover the different levels (managers, users).
2) Design the interview questions: open-ended, closed-ended, and probing questions.
3) Prepare for the interview: read the background, set the agenda, and schedule the time.
4) Conduct the interview: open, ask the questions, listen, take notes, and close with a summary.
5) Post-interview follow-up: write the interview report and send it to the interviewee to confirm and correct.$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من ملخص الدرس في الموقع ومن الكتاب المقرر، وراجعها مع المحاضرة.$q$, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('09fb93af-9520-5323-a119-b55897b1bbf1'::uuid, 'b1a5c601-5edf-5ee1-b859-9bcbc29b5f31'::uuid, $q$Selecting interviewees$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('88dd8b15-52a0-5723-8e65-55043904726c'::uuid, 'b1a5c601-5edf-5ee1-b859-9bcbc29b5f31'::uuid, $q$Designing interview questions$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('73fbaa38-803e-548c-a67e-19b840a2288c'::uuid, 'b1a5c601-5edf-5ee1-b859-9bcbc29b5f31'::uuid, $q$Preparing for the interview$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('b051e757-a221-56ed-834d-701a6161ed73'::uuid, 'b1a5c601-5edf-5ee1-b859-9bcbc29b5f31'::uuid, $q$Conducting the interview$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('21155dcf-53ea-5262-86fc-1befec3f9cb0'::uuid, 'b1a5c601-5edf-5ee1-b859-9bcbc29b5f31'::uuid, $q$Post-interview follow-up (report and confirmation)$q$, 1, 5) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('c196a893-ca72-5894-bce0-78e483a9096b'::uuid, '4be66c43-260f-5407-8804-9a51b109fede'::uuid, '10f4b1f3-2b18-4c6b-9121-04f6a670529a'::uuid, $q$Q2$q$, $q$What are the differences between closed-ended and open-ended questions?$q$, null, null, $q$Open-ended questions ask for an unstructured answer in the person's own words (for example: "What do you think about the current system?"). Advantages: they give rich detail, reveal new information and the interviewee's feelings. Disadvantages: they take a long time and can give irrelevant answers.

Closed-ended questions have a limited set of answers, such as yes/no or a choice from a list (for example: "How many orders do you process per day?"). Advantages: fast, easy to compare and analyze, and keep control of the interview. Disadvantages: they give little detail and can miss new information.$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من ملخص الدرس في الموقع ومن الكتاب المقرر، وراجعها مع المحاضرة.$q$, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('abd7348c-22c7-5798-8532-63295d7a4dc1'::uuid, 'c196a893-ca72-5894-bce0-78e483a9096b'::uuid, $q$Open-ended: free answer in own words, gives detail$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('9a94f032-e047-5fc2-a2ef-24bf152b3ca4'::uuid, 'c196a893-ca72-5894-bce0-78e483a9096b'::uuid, $q$Closed-ended: limited choices (yes/no, a number, a list)$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('942d2247-875e-5f63-98ff-4aff2ba4083b'::uuid, 'c196a893-ca72-5894-bce0-78e483a9096b'::uuid, $q$Gives an example of each$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('4d859d0e-b66c-50c1-b142-b6100ff80a95'::uuid, 'c196a893-ca72-5894-bce0-78e483a9096b'::uuid, $q$Advantage and disadvantage of each$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('fd3192ef-a5c5-5db1-952f-d2be78fd712c'::uuid, '4be66c43-260f-5407-8804-9a51b109fede'::uuid, '10f4b1f3-2b18-4c6b-9121-04f6a670529a'::uuid, $q$Q3$q$, $q$How can we separate facts from opinions during an interview?$q$, null, null, $q$Treat what people say as claims to check, not as facts. Ask for evidence and examples (documents, numbers, reports). Ask the same question to several people and compare the answers. Use probing questions ("How do you know?", "Can you show me?"). Observe the real process and check records and forms. Facts can be checked and proven ("We process 200 orders a day"). Opinions are a person's feeling or belief ("The system is too slow") and need to be confirmed.$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من ملخص الدرس في الموقع ومن الكتاب المقرر، وراجعها مع المحاضرة.$q$, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('575ba46e-5911-5b16-96e8-197533f1191f'::uuid, 'fd3192ef-a5c5-5db1-952f-d2be78fd712c'::uuid, $q$Defines fact versus opinion$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('4af03e89-89d2-58ba-8132-f54986c9710d'::uuid, 'fd3192ef-a5c5-5db1-952f-d2be78fd712c'::uuid, $q$Ask for evidence or documents$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('4d43220f-174c-571b-8ab5-78e228feec32'::uuid, 'fd3192ef-a5c5-5db1-952f-d2be78fd712c'::uuid, $q$Cross-check with other people$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('cceab38b-b836-5575-bd89-f10197acb487'::uuid, 'fd3192ef-a5c5-5db1-952f-d2be78fd712c'::uuid, $q$Observe or check real records$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('f0cf849b-b6a4-5cfe-9a05-71b58e02d784'::uuid, '4be66c43-260f-5407-8804-9a51b109fede'::uuid, '10f4b1f3-2b18-4c6b-9121-04f6a670529a'::uuid, $q$Q4$q$, $q$Define the meaning of "facilitator" and list the tasks which he is responsible for during E-JAD sessions.$q$, null, null, $q$A facilitator is the neutral person (usually a trained analyst) who leads a JAD session. He does not take sides in the discussion.

Tasks: plan and organize the session and the agenda; keep the discussion on topic and on time; make sure everyone takes part and nobody dominates; help the group to reach agreement and resolve conflicts; make sure the issues and decisions are recorded; handle the technology in an electronic JAD (E-JAD), such as the electronic tools for anonymous input.$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من ملخص الدرس في الموقع ومن الكتاب المقرر، وراجعها مع المحاضرة.$q$, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('da12112f-dff9-5b40-850d-4a71e70a999d'::uuid, 'f0cf849b-b6a4-5cfe-9a05-71b58e02d784'::uuid, $q$Defines the facilitator as the neutral session leader$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('4b7fe5ee-9ced-5d2b-bcda-7c2a97b931eb'::uuid, 'f0cf849b-b6a4-5cfe-9a05-71b58e02d784'::uuid, $q$Plans and organizes the session$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('d9c6cab8-bedd-574c-a212-e9cea67eca5f'::uuid, 'f0cf849b-b6a4-5cfe-9a05-71b58e02d784'::uuid, $q$Keeps the session on topic and manages the participants$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('7de7341b-6a83-5930-85f8-93873cfbc9bc'::uuid, 'f0cf849b-b6a4-5cfe-9a05-71b58e02d784'::uuid, $q$Helps resolve conflicts and reach agreement$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('355e6cf0-c0f6-513d-8a5b-ae8a054f1ab5'::uuid, 'f0cf849b-b6a4-5cfe-9a05-71b58e02d784'::uuid, $q$Makes sure decisions are recorded$q$, 1, 5) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('ead84a76-2cab-5263-ac46-09fcfb7f6646'::uuid, '4be66c43-260f-5407-8804-9a51b109fede'::uuid, '10f4b1f3-2b18-4c6b-9121-04f6a670529a'::uuid, $q$Q5$q$, $q$Describe the steps used to conduct the questionnaires during the analysis phase.$q$, null, null, $q$1) Select the participants (a sample of the people who will answer).
2) Design the questionnaire: clear questions, mostly closed-ended, with some open-ended, in a logical order.
3) Administer the questionnaire (paper, email or web) and set a deadline.
4) Follow up with those who did not respond (response rate is usually low).
5) Collect and analyze the answers, then report the results and use them to find areas that need more investigation.$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من ملخص الدرس في الموقع ومن الكتاب المقرر، وراجعها مع المحاضرة.$q$, 5) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('c3ca294f-56cd-50c4-8d8d-56dd3877871b'::uuid, 'ead84a76-2cab-5263-ac46-09fcfb7f6646'::uuid, $q$Select participants$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('a518f5a9-e0f7-5e0d-86b8-28481a7b263f'::uuid, 'ead84a76-2cab-5263-ac46-09fcfb7f6646'::uuid, $q$Design the questionnaire$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('89860390-fd70-5f6f-9f3b-60ad08d646a5'::uuid, 'ead84a76-2cab-5263-ac46-09fcfb7f6646'::uuid, $q$Administer it$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('f73ab161-f8a5-5c07-b326-8cd9119b9229'::uuid, 'ead84a76-2cab-5263-ac46-09fcfb7f6646'::uuid, $q$Follow up on non-responses$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('dc89b305-a9f0-5309-8228-952c427553a6'::uuid, 'ead84a76-2cab-5263-ac46-09fcfb7f6646'::uuid, $q$Analyze the answers and report$q$, 1, 5) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('d5f489a1-7064-5536-b560-59fc43b29ead'::uuid, '4be66c43-260f-5407-8804-9a51b109fede'::uuid, '10f4b1f3-2b18-4c6b-9121-04f6a670529a'::uuid, $q$Q6$q$, $q$What is informal benchmarking?$q$, null, null, $q$Benchmarking is studying how other organizations do the same process, to compare them with your own system and find improvements. Informal benchmarking means the analyst does this without a formal study, by asking a few similar organizations or by looking at what is generally known about their processes and best practices, in order to get ideas for the new system.$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من ملخص الدرس في الموقع ومن الكتاب المقرر، وراجعها مع المحاضرة.$q$, 6) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('507ed8bd-9793-5b41-b917-0330ec58eb21'::uuid, 'd5f489a1-7064-5536-b560-59fc43b29ead'::uuid, $q$Defines benchmarking as comparing with other organizations$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('26388302-f582-5bfe-8271-06f66a34b271'::uuid, 'd5f489a1-7064-5536-b560-59fc43b29ead'::uuid, $q$Informal means no formal study or contract, using general knowledge or a few contacts$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('45dabe0d-4831-5eb1-8745-1c3cd0bc17bd'::uuid, 'd5f489a1-7064-5536-b560-59fc43b29ead'::uuid, $q$States the purpose: ideas and improvements for the new system$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('e30ae086-274f-5146-b011-525c2eb8f339'::uuid, '4be66c43-260f-5407-8804-9a51b109fede'::uuid, '10f4b1f3-2b18-4c6b-9121-04f6a670529a'::uuid, $q$Q7$q$, $q$List and describe the systems analyst skills.$q$, null, null, $q$Technical skills: knowledge of hardware, software, databases and programming. Business skills: knowledge of how the organization and its processes work. Analytical skills: problem solving and finding the root of a problem. Interpersonal skills: communication, listening, and working with users. Management skills: managing a project, resources and change. Ethical skills: honesty and respect for privacy and for the people affected.$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من ملخص الدرس في الموقع ومن الكتاب المقرر، وراجعها مع المحاضرة.$q$, 7) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('f09a23c5-6c21-5be2-b8e0-b6febe160db9'::uuid, 'e30ae086-274f-5146-b011-525c2eb8f339'::uuid, $q$Technical skills$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('8f1b9282-f9dd-5553-aca9-338d9d48a61f'::uuid, 'e30ae086-274f-5146-b011-525c2eb8f339'::uuid, $q$Business skills$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('e438ea9f-705b-5162-9285-7d4e6bcf2af7'::uuid, 'e30ae086-274f-5146-b011-525c2eb8f339'::uuid, $q$Analytical skills$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('a42867a6-ee02-5609-aa95-413c2798830f'::uuid, 'e30ae086-274f-5146-b011-525c2eb8f339'::uuid, $q$Interpersonal / communication skills$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('09103660-e258-5be5-8834-37700f0f580e'::uuid, 'e30ae086-274f-5146-b011-525c2eb8f339'::uuid, $q$Management skills$q$, 1, 5) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('d9c79b95-2156-511a-b965-40e69a0034a1'::uuid, 'e30ae086-274f-5146-b011-525c2eb8f339'::uuid, $q$Ethical skills$q$, 1, 6) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('6467b9a1-4766-57b9-bdee-f645f48a466c'::uuid, 'd8669f4d-36f1-5001-a463-3b75819d7b61'::uuid, '3e34c4b6-f74f-4939-8c83-eb30c84b52ce'::uuid, $q$Q2-a$q$, $q$Rewrite the following program using a do-while statement instead of using while statement.

fun main(args: Array<String>) {
  var n: Int
  var count = 0
  println("enter the even value or odd value to stop ")
  n = readLine()!!.toInt()
  var sum = 0
  while (n % 2 == 0) {
    sum += n
    count++
    println("enter the even value or odd value to stop ")
    n = readLine()!!.toInt()
  }
  println("sum= $sum n= $n")
}$q$, null, 5, $q$fun main(args: Array<String>) {
  var n: Int
  var count = 0
  var sum = 0
  println("enter the even value or odd value to stop ")
  do {
    n = readLine()!!.toInt()
    if (n % 2 == 0) {
      sum += n
      count++
      println("enter the even value or odd value to stop ")
    }
  } while (n % 2 == 0)
  println("sum= $sum n= $n")
}

A do-while runs its body once before testing the condition. So the first read happens inside the loop, and the sum and the count must be updated only when the number is even (the `if`). The loop condition is the same as the while version. The output is the same.$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('9e475388-74e8-5f7c-889e-10c89a454db6'::uuid, '6467b9a1-4766-57b9-bdee-f645f48a466c'::uuid, $q$Uses do { ... } while (n % 2 == 0)$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('15495ec2-5679-5408-b9c4-13525952b59e'::uuid, '6467b9a1-4766-57b9-bdee-f645f48a466c'::uuid, $q$Reads n inside the loop body$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('372e610f-6bf0-50b9-aae3-d638cf330008'::uuid, '6467b9a1-4766-57b9-bdee-f645f48a466c'::uuid, $q$Adds to sum and increases count only if n is even (the if check)$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('695b2756-ea9f-5b32-b716-b152f659fce9'::uuid, '6467b9a1-4766-57b9-bdee-f645f48a466c'::uuid, $q$Same condition and same final println as the original$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('eb1fade4-7076-5fc4-9f50-9e6caa785f33'::uuid, 'd8669f4d-36f1-5001-a463-3b75819d7b61'::uuid, '3e34c4b6-f74f-4939-8c83-eb30c84b52ce'::uuid, $q$Q3$q$, $q$1. Write a function iseven that accepts any integer value, then returns true if the value is even, or false if the value is odd. 2. Write a main program that: i. Reads even numbers from the user until the user enters an odd number (Hint: use the function iseven to determine whether the number is even or not). ii. Calculates and prints the total sum of even numbers. iii. Prints the number of even values that user entered.$q$, null, 10, $q$fun iseven(x: Int): Boolean {
  return x % 2 == 0
}

fun main(args: Array<String>) {
  var sum = 0
  var count = 0
  println("Enter a number (an odd number stops the program)")
  var n = readLine()!!.toInt()
  while (iseven(n)) {
    sum += n
    count++
    println("Enter a number (an odd number stops the program)")
    n = readLine()!!.toInt()
  }
  println("Sum of even numbers = $sum")
  println("Count of even numbers = $count")
}

The function returns the Boolean result of x % 2 == 0. The main program keeps reading while iseven(n) is true. The odd number that stops the loop is not added to the sum or the count.$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('bddb0bab-ea40-5f67-ab37-28561474ab75'::uuid, 'eb1fade4-7076-5fc4-9f50-9e6caa785f33'::uuid, $q$Function iseven(x: Int): Boolean returns x % 2 == 0$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('4aa0493f-cadc-5051-b374-a30094245f23'::uuid, 'eb1fade4-7076-5fc4-9f50-9e6caa785f33'::uuid, $q$Loop reads numbers from the user until an odd number$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('72e6ba05-8b14-5166-b589-8c5b06d33179'::uuid, 'eb1fade4-7076-5fc4-9f50-9e6caa785f33'::uuid, $q$Uses iseven() in the loop condition$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('c9969eb0-9f67-54cd-92b1-c905e9ab8082'::uuid, 'eb1fade4-7076-5fc4-9f50-9e6caa785f33'::uuid, $q$Sum of the even numbers is calculated and printed$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('adc55e0a-b7b5-5a5c-9727-90fc8246c02d'::uuid, 'eb1fade4-7076-5fc4-9f50-9e6caa785f33'::uuid, $q$Count of the even numbers is calculated and printed$q$, 1, 5) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('4ef582ad-97cd-505d-8b05-68c590f30360'::uuid, 'eb1fade4-7076-5fc4-9f50-9e6caa785f33'::uuid, $q$The odd stop number is not counted$q$, 1, 6) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('5b5b0848-7c3e-561c-9da4-9b5cf5062f04'::uuid, 'e99c89db-084b-54f4-a4b2-b4c73dfbe3ed'::uuid, 'd19f9f27-898c-4cce-a543-0209ce50e1c3'::uuid, $q$Q1-b,e,f$q$, $q$Fill in the spaces. (b) You cannot remove a row if the view contains: ........, ........, ........, ........ (e) The three reasons that cause gaps in sequence values can occur when: ........ (f) Consider the transaction statements below (commit; delete...; savepoint A; create...; insert...; savepoint B; rollback;). A ROLLBACK statement will undo the changes to statement ........$q$, null, null, $q$(b) You cannot remove a row from a view if it contains: group functions, a GROUP BY clause, the DISTINCT keyword, or the ROWNUM pseudocolumn.

(e) Gaps in sequence values occur when: a ROLLBACK happens (the number was already used), the system crashes, or the sequence is used in another table.

(f) The INSERT statement. CREATE is a DDL statement, so it makes an automatic (implicit) commit, which also commits the delete. A ROLLBACK with no savepoint name then undoes only what came after the last commit, which is the insert.$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('99bcb729-e8e4-5bfd-aa5c-c3e1e3134ca1'::uuid, '5b5b0848-7c3e-561c-9da4-9b5cf5062f04'::uuid, $q$(b) group functions, GROUP BY, DISTINCT, ROWNUM$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('a521ff77-c7be-542f-ac14-18d998cfbaa2'::uuid, '5b5b0848-7c3e-561c-9da4-9b5cf5062f04'::uuid, $q$(e) rollback, system crash, sequence used in another table$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('3e9512d0-e996-5c1d-a18e-9fb99ea3dac0'::uuid, '5b5b0848-7c3e-561c-9da4-9b5cf5062f04'::uuid, $q$(f) the INSERT statement$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('2b246a4b-2328-51b8-bc5d-accb6160d76c'::uuid, '5b5b0848-7c3e-561c-9da4-9b5cf5062f04'::uuid, $q$Explains that CREATE (DDL) commits automatically$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('ee54def0-8848-548f-b221-d58df05acb7a'::uuid, 'e99c89db-084b-54f4-a4b2-b4c73dfbe3ed'::uuid, 'd19f9f27-898c-4cce-a543-0209ce50e1c3'::uuid, $q$Q3$q$, $q$Consider the following CREATE TABLE statement: CREATE TABLE employees ( employee_id NUMBER(6), department_id NUMBER(4), last_name VARCHAR2(25), salary NUMBER(8,2) ). (a) Rewrite the CREATE TABLE statement to define a table level FOREIGN KEY constraint on DEPARTMENT_ID column in the EMPLOYEES table that references to the corresponding DEPARTMENT_ID column in the DEPARTMENTS table, name the constraint "fk". (b) Assume the table has been created without defining the "fk" constraint at creation time, write a SQL statement to add the "fk" constraint after creating the table. (c) Change the "fk" constraint settings so that the dependent rows in the child table will be deleted when a row in the parent table is deleted. (d) Delete the constraint "fk".$q$, null, null, $q$(a)
CREATE TABLE employees (
  employee_id NUMBER(6),
  department_id NUMBER(4),
  last_name VARCHAR2(25),
  salary NUMBER(8,2),
  CONSTRAINT fk FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);

(b)
ALTER TABLE employees
ADD CONSTRAINT fk FOREIGN KEY (department_id)
  REFERENCES departments(department_id);

(c) A constraint cannot be changed in place. Drop it, then add it again with ON DELETE CASCADE:
ALTER TABLE employees DROP CONSTRAINT fk;
ALTER TABLE employees
ADD CONSTRAINT fk FOREIGN KEY (department_id)
  REFERENCES departments(department_id) ON DELETE CASCADE;

(d)
ALTER TABLE employees DROP CONSTRAINT fk;$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('c56efe36-666e-57ea-a038-38bbe218a47f'::uuid, 'ee54def0-8848-548f-b221-d58df05acb7a'::uuid, $q$(a) CONSTRAINT fk FOREIGN KEY (department_id) REFERENCES departments(department_id) inside CREATE TABLE$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('69554765-dea9-5740-a336-d68c7188f3db'::uuid, 'ee54def0-8848-548f-b221-d58df05acb7a'::uuid, $q$(b) ALTER TABLE ... ADD CONSTRAINT fk FOREIGN KEY ...$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('24ed4473-3052-50ce-9109-c4552cc26c83'::uuid, 'ee54def0-8848-548f-b221-d58df05acb7a'::uuid, $q$(c) drops the constraint and adds it again with ON DELETE CASCADE$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('4368d9d4-ac4d-53fb-9d8a-fd4dfd9b2050'::uuid, 'ee54def0-8848-548f-b221-d58df05acb7a'::uuid, $q$(d) ALTER TABLE employees DROP CONSTRAINT fk$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('077e010b-9392-5fd3-bccf-6005aa119421'::uuid, 'e99c89db-084b-54f4-a4b2-b4c73dfbe3ed'::uuid, '9cde8e49-9e73-4dcd-8aba-21cd0572f2d0'::uuid, $q$Q4-A to F$q$, $q$Consider the HR schema (EMPLOYEES, DEPARTMENTS, JOBS, JOB_HISTORY, LOCATIONS, COUNTRIES, REGIONS), write the SQL statements: A. Display the employee id and last name for all employees who earn more than the average salary. B. Display employee id, last name, and salary for the employees whose salary is within the range of smallest salary and 2500. C. Display employee id and his/her manager id. D. Write a query to display the third highest salary. E. If Dept30 is an empty table with three fields (id, name, salary), use the INSERT statement to fill the Dept30 table with the same data of the Employees table fields (employee_id, last_name, salary) for those employees with department 30. F. Create a sequence NewSeq, set its increment value to 10, initial value 50, and end value 1000. NewSeq doesn't cache or cycle.$q$, null, null, $q$A.
SELECT employee_id, last_name
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

B.
SELECT employee_id, last_name, salary
FROM employees
WHERE salary BETWEEN (SELECT MIN(salary) FROM employees) AND 2500;

C.
SELECT employee_id, manager_id
FROM employees;

D. (the salaries that have exactly two higher distinct salaries)
SELECT DISTINCT salary
FROM employees e
WHERE 3 = (SELECT COUNT(DISTINCT salary)
           FROM employees
           WHERE salary >= e.salary);

E.
INSERT INTO Dept30 (id, name, salary)
SELECT employee_id, last_name, salary
FROM employees
WHERE department_id = 30;

F.
CREATE SEQUENCE NewSeq
  INCREMENT BY 10
  START WITH 50
  MAXVALUE 1000
  NOCACHE
  NOCYCLE;$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('e83fc448-9506-5153-8e1e-026d2907a9b3'::uuid, '077e010b-9392-5fd3-bccf-6005aa119421'::uuid, $q$A: subquery with AVG(salary)$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('475965b0-40bc-520c-ba4b-e0fdbe1f3ba8'::uuid, '077e010b-9392-5fd3-bccf-6005aa119421'::uuid, $q$B: BETWEEN with a MIN(salary) subquery and 2500$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('5a2b40c9-1069-5f5a-9c44-d6cd256b37ee'::uuid, '077e010b-9392-5fd3-bccf-6005aa119421'::uuid, $q$C: selects employee_id and manager_id$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('36906de1-7d57-5bb5-a6a3-0095098b8f79'::uuid, '077e010b-9392-5fd3-bccf-6005aa119421'::uuid, $q$D: third highest distinct salary (COUNT DISTINCT or rank approach)$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('b6c2bb95-903f-5e85-b08a-d86784d23e57'::uuid, '077e010b-9392-5fd3-bccf-6005aa119421'::uuid, $q$E: INSERT INTO Dept30 ... SELECT ... WHERE department_id = 30 (no VALUES keyword)$q$, 1, 5) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('83483520-fb09-5d92-88e3-5e602a5c5668'::uuid, '077e010b-9392-5fd3-bccf-6005aa119421'::uuid, $q$F: INCREMENT BY 10, START WITH 50, MAXVALUE 1000, NOCACHE, NOCYCLE$q$, 1, 6) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('9e61094b-b247-5373-be51-c391cebc0613'::uuid, 'e99c89db-084b-54f4-a4b2-b4c73dfbe3ed'::uuid, 'd19f9f27-898c-4cce-a543-0209ce50e1c3'::uuid, $q$Q4-G$q$, $q$G. Create a view NewEmp that contains the employee id, department id, employee last name, and salary for all employees in departments 10, 20, 30, 40, and 50 and earn less than $5000, include the WITH CHECK OPTION clause. (Assuming that the Employees table does not have any fields with NOT NULL constraint.) Specify which of the following queries are valid or not, then answer the query if valid: a. Insert a new employee to NewEmp with employee id 202, department id 50, last name 'Steve', and salary 4500. b. Insert a new employee to NewEmp with employee id 205, department id 20, last name 'Morgan', and salary 6000. c. Add to NewEmp all employees from the employees table who earn $3000 and in department 70. d. Modify the department id for employee 300 to department 10. e. Modify NewEmp view to include all fields from the employees table for all employees who earn more than $10000.$q$, null, null, $q$CREATE VIEW NewEmp AS
SELECT employee_id, department_id, last_name, salary
FROM employees
WHERE department_id IN (10, 20, 30, 40, 50)
  AND salary < 5000
WITH CHECK OPTION;

a. Valid. Department 50 and salary 4500 pass the view's WHERE condition. (The other columns of employees can be null, so the insert is allowed.)
INSERT INTO NewEmp VALUES (202, 50, 'Steve', 4500);

b. Not valid. Salary 6000 is not less than 5000, so the row violates the WITH CHECK OPTION and Oracle rejects it.

c. Not valid. Department 70 is not one of the view's departments, so the inserted rows would be outside the view and violate WITH CHECK OPTION.

d. Valid as a statement: UPDATE NewEmp SET department_id = 10 WHERE employee_id = 300; Department 10 is allowed by the view. It changes the row only if employee 300 is visible through the view (department 10 to 50 and salary under 5000).

e. A view cannot be changed with ALTER to have a different query. You redefine it with CREATE OR REPLACE VIEW NewEmp AS SELECT * FROM employees WHERE salary > 10000. (If it is meant as an insert or update through the existing view, it is not valid, because those rows do not pass the view condition.)$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة. الجزء e في الورقة فيه غموض في الصياغة، وكتبنا الحالتين.$q$, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('cc2d99b2-be58-5801-943a-642aa5ea6694'::uuid, '9e61094b-b247-5373-be51-c391cebc0613'::uuid, $q$View uses IN (10,20,30,40,50), salary < 5000 and WITH CHECK OPTION$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('8e392f68-bf8b-51d9-bb65-ae239dc5c4fa'::uuid, '9e61094b-b247-5373-be51-c391cebc0613'::uuid, $q$a is valid (passes the check)$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('b46c0d20-bc44-5bda-8a1b-1e81bd772772'::uuid, '9e61094b-b247-5373-be51-c391cebc0613'::uuid, $q$b is not valid (salary violates the check option)$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('c68d2ff9-c1e9-53d5-8391-c6e9c402cd58'::uuid, '9e61094b-b247-5373-be51-c391cebc0613'::uuid, $q$c is not valid (department 70 is outside the view)$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('26bc8f5d-f612-5535-93b6-fb26d1b9be31'::uuid, '9e61094b-b247-5373-be51-c391cebc0613'::uuid, $q$d is valid only for rows visible through the view$q$, 1, 5) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('c8f41d17-5d10-57c7-9a71-7acd1c537324'::uuid, '9e61094b-b247-5373-be51-c391cebc0613'::uuid, $q$e uses CREATE OR REPLACE VIEW (a view definition is replaced, not altered)$q$, 1, 6) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('2da6cc27-3506-5f1a-9175-5aa80c45164e'::uuid, '221d804b-12fd-5a2d-9771-f8d306d60a32'::uuid, 'd19f9f27-898c-4cce-a543-0209ce50e1c3'::uuid, $q$Q1$q$, $q$Fill in the spaces. (a) List five valid constraint types in Oracle. (b) ROUND(2345, -3) = ........ (c) TRIM('M' from 'MADAM') = ........ (d) ........ is an example of a DML statement, ........ is an example of a DDL statement.$q$, null, null, $q$(a) PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL, CHECK.
(b) ROUND(2345, -3) = 2000 (rounds to the nearest thousand, and 345 is below 500).
(c) TRIM('M' from 'MADAM') = ADA (it removes the leading and trailing M).
(d) DML example: INSERT (or UPDATE, DELETE). DDL example: CREATE TABLE (or ALTER, DROP).$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('db890dd5-1249-5eb7-b75c-cd5127a9fde4'::uuid, '2da6cc27-3506-5f1a-9175-5aa80c45164e'::uuid, $q$(a) five constraint types: PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL, CHECK$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('cdd95259-b29f-559e-a853-bf8bf05b9c59'::uuid, '2da6cc27-3506-5f1a-9175-5aa80c45164e'::uuid, $q$(b) 2000$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('cc53b898-19b4-52b8-815c-48d99076af2d'::uuid, '2da6cc27-3506-5f1a-9175-5aa80c45164e'::uuid, $q$(c) ADA$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('e580e333-517c-51f6-bbee-aeab4dee16e2'::uuid, '2da6cc27-3506-5f1a-9175-5aa80c45164e'::uuid, $q$(d) a DML example and a DDL example$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('501ef548-d0c0-5c67-b4c2-32d93ce022b2'::uuid, '221d804b-12fd-5a2d-9771-f8d306d60a32'::uuid, '9cde8e49-9e73-4dcd-8aba-21cd0572f2d0'::uuid, $q$Q5$q$, $q$Consider the HR Schema ER diagram (DEPARTMENTS and EMPLOYEES), write the appropriate SQL statements: A. Display the employee id and last name for all employees who earn more than the average salary. B. Display employee id, last name, and salary for the employees whose salary is within the range of smallest salary and 2500. C. Display employee id, job id, and salary for all employees with salary less than every employee with job id 'IT_PROG'. D. Display the department id and job id, group the result according to department id and job id. E. Display the employee id and last name for all employees whose last name contains a 'T'.$q$, null, null, $q$A.
SELECT employee_id, last_name
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

B.
SELECT employee_id, last_name, salary
FROM employees
WHERE salary BETWEEN (SELECT MIN(salary) FROM employees) AND 2500;

C.
SELECT employee_id, job_id, salary
FROM employees
WHERE salary < ALL (SELECT salary
                    FROM employees
                    WHERE job_id = 'IT_PROG');

D.
SELECT department_id, job_id
FROM employees
GROUP BY department_id, job_id;

E.
SELECT employee_id, last_name
FROM employees
WHERE UPPER(last_name) LIKE '%T%';
(If the exam means a capital T only: WHERE last_name LIKE '%T%'.)$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('f95b1d70-56dc-5f3b-9171-73a2ee13122a'::uuid, '501ef548-d0c0-5c67-b4c2-32d93ce022b2'::uuid, $q$A: subquery with AVG(salary)$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('080e8d65-f71a-5e8d-9c46-aa2bdbf210e5'::uuid, '501ef548-d0c0-5c67-b4c2-32d93ce022b2'::uuid, $q$B: BETWEEN with MIN(salary) subquery and 2500$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('9248c78d-0786-51f1-b910-8a4bb89c48df'::uuid, '501ef548-d0c0-5c67-b4c2-32d93ce022b2'::uuid, $q$C: < ALL with a subquery on job_id = 'IT_PROG'$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('c740742b-d4ed-5e2c-a6b4-9bef3c6d5fef'::uuid, '501ef548-d0c0-5c67-b4c2-32d93ce022b2'::uuid, $q$D: GROUP BY department_id, job_id$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('a81f7618-a037-57e5-a42b-c68ee686f520'::uuid, '501ef548-d0c0-5c67-b4c2-32d93ce022b2'::uuid, $q$E: LIKE '%T%'$q$, 1, 5) on conflict (id) do nothing;
update public.written_papers set label='Final 2024-2025', source_note=replace(source_note,'السؤال الأول بس (النموذج المنطقي للبيانات). ','السؤال الأول (النموذج المنطقي للبيانات) والتاني (Golden Racquet). ') where id='8c5905db-2378-5ab6-94c1-3ef450fa98dd'::uuid;
commit;
