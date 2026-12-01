-- =============================================
-- 015 — OS lessons + quiz bank seed (IT303)
-- Source: https://ali-aahmed.github.io/OperatingSystemsLab/
--         https://github.com/Ali-Aahmed/OperatingSystemsLab
-- 188 MCQ + 47 essay questions, split across 8 lessons.
-- Published with the author's permission, as confirmed by Ahmed on 2026-12-02.
-- Safe to re-run.
-- =============================================

-- Lessons 1..8, with 3 and 4 merged into one lesson (the doctor teaches them as one lecture)
INSERT INTO public.lessons (subject_id, number, code, title, sort_order)
SELECT s.id, v.number, v.code, v.title, v.number
FROM public.grade_subjects AS s
CROSS JOIN (VALUES
(1, NULL, 'Intro, Computer Organization & Interrupts'),
(2, NULL, 'System Types, Services, System Calls & Structure'),
(3, '3&4', 'Processes — States, PCB, Scheduling & IPC + تابع (Scheduling & IPC)'),
(5, NULL, 'Threads & Multithreading Models'),
(6, NULL, 'CPU Scheduling'),
(7, NULL, 'Process Synchronization'),
(8, NULL, 'Deadlocks')
) AS v(number, code, title)
WHERE s.slug = 'operating-systems-it303'
ON CONFLICT (subject_id, number) DO UPDATE SET title = EXCLUDED.title, code = EXCLUDED.code;

-- Drop the old standalone lesson 4 if this file was run before the merge
DELETE FROM public.lessons
WHERE subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303')
  AND number = 4;

-- Lesson 1 — Intro, Computer Organization & Interrupts
DELETE FROM public.quizzes WHERE subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND lesson_id = (SELECT id FROM public.lessons WHERE subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND number = 1);
INSERT INTO public.quizzes (subject_id, lesson_id, covers_lessons, title, author, source_url, attribution)
SELECT s.id, l.id, '{1}'::int[], 'OS — L1: Intro, Computer Organization & Interrupts', 'Dr. Ali Ahmed', 'https://ali-aahmed.github.io/OperatingSystemsLab/', 'الأسئلة من موقع دكتور المادة علي أحمد — مستخدمة بإذنه.'
FROM public.grade_subjects AS s
JOIN public.lessons AS l ON l.subject_id = s.id AND l.number = 1
WHERE s.slug = 'operating-systems-it303';

INSERT INTO public.quiz_questions (quiz_id, kind, question, options, answer, explanation, sort_order)
SELECT quiz.id, v.kind, v.question, v.options::jsonb, v.answer, v.explanation, v.sort_order
FROM public.quizzes AS quiz
CROSS JOIN (VALUES
('mcq', 'What is the main job of an operating system?', '["To act as a go-between for the user and the computer hardware","To store all the files of the user","To make the CPU run faster by changing its clock","To write programs for the user"]', 'To act as a go-between for the user and the computer hardware', 'الـ OS وسيط بين المستخدم والـ hardware، زي موظف الاستقبال في الفندق. تخزين الملفات حاجة من حاجات كتير بيعملها، وتغيير سرعة الـ CPU مش وظيفته الأساسية.', 1),
('mcq', 'Which one is NOT a goal of an operating system?', '["Make the computer easy to use","Use the hardware efficiently","Run user programs","Remove the need for hardware"]', 'Remove the need for hardware', 'الأهداف: تنفيذ برامج المستخدم، سهولة الاستخدام، وكفاءة استخدام الـ hardware. الـ OS محتاج hardware يشتغل عليه، فمستحيل يلغيه.', 2),
('mcq', 'You are using a laptop. As a user, what matters most to you?', '["Ease of use and good performance","Tracking how much CPU every program used","How the memory chips are connected","Writing interrupt handlers"]', 'Ease of use and good performance', 'ده الـ User view: المستخدم مهتم بالسهولة والأداء ومش فارق معاه استهلاك الموارد. النقط التانية بتهم النظام نفسه مش المستخدم.', 3),
('mcq', 'From the system point of view, the OS is mainly a:', '["Resource allocator","Text editor","Web server","Spreadsheet program"]', 'Resource allocator', 'الـ System view: الـ OS بيوزّع الـ CPU والذاكرة والـ storage والأجهزة بين البرامج، وكمان control program بيمنع الأخطاء.', 4),
('mcq', 'Two programs ask for the printer at the same moment, and the OS decides who goes first. Which role is this?', '["Resource allocator","User interface","Compiler","Device driver"]', 'Resource allocator', 'لما فيه طلبات متعارضة على نفس المورد، الـ OS بيحلها بكفاءة وعدل. ده بالظبط دور الـ resource allocator.', 5),
('mcq', 'True or False: The kernel is loaded first when the computer starts, and it stays in RAM.', '["True","False"]', 'True', 'True. الـ Kernel أول حاجة بتتحمّل وبتفضل في الـ RAM طول الوقت وبتدير الـ CPU والذاكرة والأجهزة.', 6),
('mcq', 'Why is RAM called volatile?', '["It loses its contents when the power goes off","It is very fast","It can only be read, never written","It is cheaper than a disk"]', 'It loses its contents when the power goes off', 'Volatile يعني بتضيع محتوياتها لما الكهربا تقطع. السرعة حاجة تانية، والـ "read only" ده وصف الـ ROM.', 7),
('mcq', 'What is a device controller?', '["A small chip on a device that manages its low-level work and local buffer","The program that decides which process runs next","A part of the kernel stored in ROM","A cable that joins two computers"]', 'A small chip on a device that manages its low-level work and local buffer', 'الـ controller شريحة صغيرة متركّبة على الجهاز (disk, USB, graphics) بتدير شغله البسيط وعنده buffer محلي.', 8),
('mcq', 'What does a device driver do?', '["It lets the OS talk to one specific device controller","It stores the boot program","It moves data without the CPU","It chooses the next interrupt"]', 'It lets the OS talk to one specific device controller', 'الـ driver software مترجم بين الـ OS والـ controller بتاع جهاز معيّن. اللي بينقل من غير CPU هو الـ DMA.', 9),
('mcq', 'The disk controller is reading a big file. What can the CPU do in the meantime?', '["Run other work until the controller sends an interrupt","Nothing, it must wait without doing anything","Shut itself down","Read the file byte by byte as well"]', 'Run other work until the controller sends an interrupt', 'الـ controller بيشتغل لوحده، والـ CPU بيكمّل شغل تاني، ولما الـ controller يخلص بيبعت interrupt.', 10),
('mcq', 'What is an interrupt?', '["A signal that asks the CPU to stop and give attention to something","A key on the keyboard","A type of memory chip","A command typed by the user"]', 'A signal that asks the CPU to stop and give attention to something', 'الـ Interrupt إشارة من hardware أو software للـ CPU بتطلب انتباه الـ OS دلوقتي.', 11),
('mcq', 'Which one is a hardware interrupt?', '["The disk controller finishes reading a file","A program divides by zero","A program calls open()","A program asks the OS for a service"]', 'The disk controller finishes reading a file', 'الـ hardware interrupt بييجي من جهاز. القسمة على صفر خطأ (trap)، والـ open() طلب خدمة (system call).', 12),
('mcq', 'A program divides a number by zero. What is generated?', '["A trap","A DMA transfer","A keyboard interrupt","A new bootstrap program"]', 'A trap', 'الـ Trap هو software-generated interrupt بيحصل بسبب خطأ (زي القسمة على صفر) أو بسبب طلب من البرنامج للـ OS.', 13),
('mcq', 'Where does the CPU find the address of the right interrupt service routine?', '["In the interrupt vector","In the hard disk boot sector","In the cache of the printer","In the user''s source code"]', 'In the interrupt vector', 'الـ Interrupt Vector جدول فيه عناوين كل الـ service routines، والـ CPU بيقرا العنوان منه مباشرة.', 14),
('mcq', 'Why must the CPU save the state of the interrupted program?', '["So the program can continue exactly where it stopped","So the program is deleted safely","So the disk can be formatted","So the RAM becomes non-volatile"]', 'So the program can continue exactly where it stopped', 'من غير حفظ الحالة (PC والـ registers) البرنامج مش هيعرف يكمّل من نفس المكان بعد ما الـ ISR يخلص.', 15),
('mcq', 'Which is the correct order of interrupt handling?', '["CPU interrupted, stops current process, jumps to fixed location, runs the ISR, resumes the process","CPU runs the ISR, is interrupted, stops the process, jumps, resumes","CPU resumes the process, stops it, runs the ISR, is interrupted","CPU jumps to a fixed location, is interrupted, resumes, runs the ISR"]', 'CPU interrupted, stops current process, jumps to fixed location, runs the ISR, resumes the process', 'الترتيب: interrupt ← وقف الـ process ← انتقال لمكان ثابت (من الـ vector) ← تنفيذ الـ ISR ← استئناف الـ process. شوف تجربة ٤.', 16),
('mcq', 'Which storage is the fastest?', '["Registers","Main memory","Hard disk","Magnetic tape"]', 'Registers', 'الـ Registers في قمة الهرم: الأسرع والأصغر والأغلى.', 17),
('mcq', 'Going down the storage pyramid from registers to tapes, what usually happens?', '["Capacity gets bigger and speed gets slower","Capacity gets smaller and speed gets slower","Both capacity and speed get bigger","Nothing changes"]', 'Capacity gets bigger and speed gets slower', 'كل ما تنزل: السعة بتكبر، السرعة بتقل، والسعر لكل byte بيرخص.', 18),
('mcq', 'Why does DMA help the system?', '["It moves blocks of data between a device and memory without the CPU copying every piece","It makes RAM keep data after power off","It removes the need for device drivers","It lets user programs run in kernel mode"]', 'It moves blocks of data between a device and memory without the CPU copying every piece', 'الـ DMA controller بينقل الـ blocks بنفسه، والـ CPU بيدّي أمر واحد وبيستلم interrupt واحد في الآخر.', 19),
('mcq', 'Why is the bootstrap program stored in ROM?', '["It must survive power-off, and RAM loses its contents","ROM is faster than the cache","It is too big for RAM","Users need to edit it often"]', 'It must survive power-off, and RAM loses its contents', 'الـ Bootstrap لازم يفضل موجود بعد ما الجهاز يتقفل. الـ ROM بتحتفظ بمحتواها، والـ RAM لأ.', 20),
('mcq', 'A student says: DMA is useless if the CPU is fast enough. What is the best reply?', '["Even a fast CPU wastes useful time if it must handle every small piece of a transfer, and DMA avoids that","He is right, DMA is only needed for slow CPUs","DMA is needed only to make the screen brighter","DMA makes the CPU slower on purpose"]', 'Even a fast CPU wastes useful time if it must handle every small piece of a transfer, and DMA avoids that', 'حتى لو الـ CPU سريع، الوقت اللي بيضيعه في معالجة مئات الـ interrupts وفي النقل هو وقت ضايع كان ممكن يشتغل فيه برامج. الـ DMA بيوفره (تجربة ٦).', 21),
('mcq', 'The OS spends most of its time waiting for events and reacts when they arrive. What do we call such an OS?', '["Interrupt-driven","Batch-driven","Register-driven","ROM-driven"]', 'Interrupt-driven', 'الـ OS interrupt-driven: بيقعد مستني، وكل حدث (interrupt أو trap) بيشغّله. حتى الـ init بعد الـ boot بيستنى حدث.', 22),
('mcq', 'At the end of booting, the kernel starts the first process. What is it and what does it do?', '["init, which waits for an event (interrupt) to occur","bootstrap, which formats the disk","explorer, which draws icons only","cache, which stores registers"]', 'init, which waits for an event (interrupt) to occur', 'بعد ما الـ bootstrap يحمّل الـ kernel، الـ kernel بيبدأ أول process اسمها init، وهي بتستنى حدث.', 23),
('mcq', 'Which sentence compares a trap with a hardware interrupt correctly?', '["A trap is generated by software (an error or a request), a hardware interrupt comes from a device","A trap comes only from the keyboard, a hardware interrupt comes from programs","They are the same thing","A trap never transfers control to the OS"]', 'A trap is generated by software (an error or a request), a hardware interrupt comes from a device', 'الـ Trap بيتولّد من software بسبب خطأ أو طلب (system call)، والـ hardware interrupt بييجي من جهاز. الاتنين بيودّوا التحكم للـ OS.', 24),
('mcq', 'Why is looking up the handler in an interrupt vector better than examining the interrupt and searching for the right routine?', '["The address is read directly from a table, so no searching is needed","It uses less disk space","It removes the need for the CPU","It makes interrupts impossible"]', 'The address is read directly from a table, so no searching is needed', 'الـ vector جدول مؤشرات بنقرا منه العنوان مباشرة بالـ index، والـ generic mechanism لازم يفحص المعلومات الأول ويختار الروتين. وده مستخدم في UNIX و DOS.', 25),
('essay', 'Q1. Define an operating system. Explain the user view and the system view with examples.', NULL, 'التعريف: الـ OS برنامج بيشتغل كوسيط بين المستخدم والـ hardware، وهو مدير الكمبيوتر. أهدافه: تنفيذ برامج المستخدم، سهولة الاستخدام، واستخدام الـ hardware بكفاءة.

 • User view: التركيز على سهولة الاستخدام والأداء (PC)، لمس وصوت (Mobile)، وتشغيل من غير تدخل (Embedded).
• System view: الـ OS هو resource allocator بيدير CPU وذاكرة وstorage وI/O ويحل الطلبات المتعارضة، وهو كمان control program بيمنع الأخطاء والاستخدام الغلط.

 كلمات مفتاحية: intermediary – goals – user view – system view – resource allocator – control program', NULL, 1),
('essay', 'Q2. Describe the main hardware components of a computer system. What are a device controller and a device driver?', NULL, '• CPU: بينفّذ التعليمات (registers, ALU, control unit).
• Main memory (RAM): volatile وبيحتفظ بالبرامج والبيانات الجارية.
• I/O devices + controllers: كل جهاز له controller وbuffer محلي.
• System bus: بيوصّل الكل ببعض.

 Device controller: شريحة على الجهاز بتدير شغله. Device driver: software بيكلّم controller محدد.

 رحلة I/O: البرنامج يطلب من الـ OS، الـ OS يأمر الـ controller، الـ CPU يكمّل شغل تاني، والـ controller يبعت interrupt لما يخلص.

 كلمات مفتاحية: CPU – RAM – controller – driver – bus – buffer – interrupt', NULL, 2),
('essay', 'Q3. What is an interrupt? Explain the steps of interrupt handling and the role of the interrupt vector.', NULL, 'الـ Interrupt إشارة من hardware أو software للـ CPU بتطلب انتباه الـ OS. نوعين: Hardware (من جهاز) وSoftware/Trap (خطأ أو system call).

 • الـ CPU يتقاطع.
• يوقّف الـ process الحالية ويحفظ حالتها.
• ينتقل لمكان ثابت.
• ينفّذ الـ interrupt service routine.
• يستأنف الـ process.

 Interrupt vector: جدول عناوين الـ ISRs بيسمح بالوصول المباشر للروتين من غير بحث (UNIX وDOS). ولازم الـ interrupt يتعالج بسرعة وتتحفظ حالة الـ process.

 كلمات مفتاحية: signal – hardware vs trap – save state – ISR – interrupt vector – fast handling', NULL, 3),
('essay', 'Q4. Draw and explain the storage-device hierarchy. Why do we need several levels?', NULL, 'Registers 
 كل ما تنزل: السعة بتزيد والسرعة بتقل والتكلفة لكل byte بتقل. فوق الخط (Registers, Cache, RAM) volatile، وتحته nonvolatile.

 محتاجين مستويات كتير لأن مفيش وسيط واحد سريع وكبير ورخيص، فبنوازن بين السرعة والسعة والتكلفة.

 كلمات مفتاحية: speed vs capacity – cost – volatile – primary / secondary / tertiary', NULL, 4),
('essay', 'Q5. Explain DMA and why it is needed. Then list the steps of the boot process.', NULL, 'المشكلة: مقاطعة الـ CPU لكل byte في نقل كبير بتضيّع وقت. الحل: DMA controller بينقل blocks بين الجهاز والذاكرة من غير الـ CPU. الـ CPU بيدّي أمر واحد (source, destination, length) وبيجيله interrupt واحد في النهاية فيفضل حر لشغل تاني.

 Boot:

 • Power on.
• الـ Bootstrap بيشتغل (مخزّن في ROM).
• بيجهّز الـ CPU registers والـ device controllers والذاكرة ثم يحمّل الـ kernel.
• الـ kernel يبدأ أول process: init.
• init يستنى حدث (interrupt).

 الـ Bootstrap في ROM لأنه لازم يفضل بعد انقطاع الكهربا.

 كلمات مفتاحية: DMA controller – block transfer – one interrupt – bootstrap – ROM – kernel – init', NULL, 5)
) AS v(kind, question, options, answer, explanation, sort_order)
WHERE quiz.subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND quiz.lesson_id = (SELECT id FROM public.lessons WHERE subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND number = 1);

-- Lesson 2 — System Types, Services, System Calls & Structure
DELETE FROM public.quizzes WHERE subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND lesson_id = (SELECT id FROM public.lessons WHERE subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND number = 2);
INSERT INTO public.quizzes (subject_id, lesson_id, covers_lessons, title, author, source_url, attribution)
SELECT s.id, l.id, '{2}'::int[], 'OS — L2: System Types, Services, System Calls & Structure', 'Dr. Ali Ahmed', 'https://ali-aahmed.github.io/OperatingSystemsLab/', 'الأسئلة من موقع دكتور المادة علي أحمد — مستخدمة بإذنه.'
FROM public.grade_subjects AS s
JOIN public.lessons AS l ON l.subject_id = s.id AND l.number = 2
WHERE s.slug = 'operating-systems-it303';

INSERT INTO public.quiz_questions (quiz_id, kind, question, options, answer, explanation, sort_order)
SELECT quiz.id, v.kind, v.question, v.options::jsonb, v.answer, v.explanation, v.sort_order
FROM public.quizzes AS quiz
CROSS JOIN (VALUES
('mcq', 'What is the main idea of a batch system?', '["Group similar jobs together to reduce setup time","Let many users type at the same time","Run one job on many computers","Finish every task within a strict deadline"]', 'Group similar jobs together to reduce setup time', 'الـ Batch بيجمّع jobs متشابهة عشان يقلل وقت التجهيز، وبتتنفّذ في طابور من غير تفاعل مع المستخدم.', 1),
('mcq', 'Why does a multiprogrammed system keep several jobs in memory?', '["So the CPU can switch to another job when one waits for I/O","So each job runs faster by itself","So the user can type commands","So the disk is not needed"]', 'So the CPU can switch to another job when one waits for I/O', 'لما job تستنى I/O الـ CPU مبيقعدش فاضي، بيروح لـ job تانية. الهدف: رفع الـ CPU utilization (جرّب تجربة ١).', 2),
('mcq', 'What makes time-sharing different from simple multiprogramming?', '["The CPU switches so fast that users can interact with their jobs online","It uses no memory","It runs only one job","It needs many CPUs"]', 'The CPU switches so fast that users can interact with their jobs online', 'الـ Time-sharing = تبديل سريع جداً بين jobs فالمستخدم يتفاعل online ويشوف رد فوري.', 3),
('mcq', 'In a multiprocessor system, "tightly coupled" means that the processors:', '["Share memory and a clock","Each have their own memory and talk by network","Work one after the other","Are in different countries"]', 'Share memory and a clock', 'Tightly coupled = بيشاركوا الذاكرة والـ clock. اللي ليه ذاكرة خاصة وبيتواصل بالشبكة ده الـ distributed (loosely coupled).', 4),
('mcq', 'Which one is NOT an advantage of multiprocessor systems?', '["Increased throughput","Lower cost than separate systems","Increased reliability (graceful degradation)","Processors do not share anything"]', 'Processors do not share anything', 'المزايا: throughput أعلى، اقتصادي، reliability. الـ multiprocessor بيشارك الذاكرة والـ clock، فعدم المشاركة مش ميزة ولا حقيقة فيه.', 5),
('mcq', 'A distributed system is called loosely coupled because:', '["Each processor has its own local memory and they communicate over a network","All processors share one clock","They all share one RAM","They sit on the same chip"]', 'Each processor has its own local memory and they communicate over a network', 'ذاكرة محلية لكل processor + تواصل بالشبكة أو الـ buses = loosely coupled.', 6),
('mcq', 'In the client-server model:', '["Clients send requests and a server responds","Every node is both client and server","There is no server","Only LAN is allowed"]', 'Clients send requests and a server responds', 'الـ client-server: العميل يطلب والسيرفر يرد. أما كل node عميل وسيرفر فده الـ peer-to-peer.', 7),
('mcq', 'Two servers share one storage. One runs the application and the other waits to take over. This is:', '["Asymmetric clustering","Symmetric clustering","Batch processing","Peer-to-peer"]', 'Asymmetric clustering', 'Asymmetric clustering: server واحد يشتغل والباقي standby كـ backup. في الـ symmetric كل الـ hosts بتشغّل التطبيق.', 8),
('mcq', 'An airbag controller must inflate within a strict deadline. What kind of system is this?', '["Hard real-time","Soft real-time","Batch","Desktop"]', 'Hard real-time', 'فوات الـ deadline كارثة، فهو Hard real-time. في الـ Soft الفوات بيأثر على الجودة بس.', 9),
('mcq', 'Which of these is a good example of a soft real-time use?', '["Video streaming or virtual reality","An airplane flight controller","A pacemaker","Anti-lock brakes"]', 'Video streaming or virtual reality', 'الـ Soft real-time مفيد للـ multimedia والـ VR: محتاج رد سريع لكن لو اتأخر شوية الجودة بس بتقل. الباقي كوارث لو اتأخر.', 10),
('mcq', 'Which is a main challenge of handheld systems?', '["Limited memory, slower processors and small screens","Huge memory","Many CPUs","No users at all"]', 'Limited memory, slower processors and small screens', 'الموبايل والـ PDA: ذاكرة أقل، معالج أبطأ، وشاشة صغيرة بتحدّد تصميم الـ interface.', 11),
('mcq', 'Which OS service is directly for the user?', '["File-system manipulation","Accounting","Resource allocation","Logging"]', 'File-system manipulation', 'File-system manipulation بتفيد المستخدم مباشرة. الـ Accounting والـ Allocation والـ Logging والـ Protection لكفاءة النظام.', 12),
('mcq', 'Which feature lets the hardware know whether the CPU is running user code or OS code?', '["The mode bit","The program counter","The ROM","The system bus"]', 'The mode bit', 'الـ mode bit بيحدد User mode ولا Kernel mode، وبيه الـ OS بيحمي نفسه.', 13),
('mcq', 'What happens if a program tries to run a privileged instruction in user mode?', '["It causes a trap to the OS instead of executing","It runs normally","The computer reboots every time","The CPU quietly executes it"]', 'It causes a trap to the OS instead of executing', 'الـ hardware بيعمل Trap للـ OS بدل التنفيذ (جرّب الزرار التاني في تجربة ٤).', 14),
('mcq', 'What is a system call?', '["The interface a process uses to request a service from the kernel","A phone call between two users","An interrupt sent by a disk","A library of games"]', 'The interface a process uses to request a service from the kernel', 'الـ System Call هو البوابة المنظّمة اللي البرنامج بيطلب منها خدمة من الـ kernel، وغالباً بيعمل trap للتحوّل لـ kernel mode.', 15),
('mcq', 'In the layered approach, which layers can layer N use?', '["Only layer N-1, the one below it","Any layer","Only the hardware","Only layer N+1"]', 'Only layer N-1, the one below it', 'الطبقة N بتستخدم خدمات الطبقة N-1 بس. ده بيسهّل الـ debugging لكن بيزوّد overhead لكل نداء.', 16),
('mcq', 'Which services run as user-space servers in a microkernel?', '["Device drivers and file systems","Basic IPC","Basic scheduling","Basic memory management"]', 'Device drivers and file systems', 'في الـ microkernel بيفضل في الـ kernel الأساسيات (scheduling, memory, IPC)، والـ drivers والـ file systems servers في user space.', 17),
('mcq', 'Which description fits loadable kernel modules?', '["A small core kernel loads services such as drivers at run time","Everything is compiled into one huge block and never changes","They are used only in phones","All services talk only by messages"]', 'A small core kernel loads services such as drivers at run time', 'kernel صغير بيحمّل الـ drivers وfile systems وقت التشغيل. أمثلة: Linux, Solaris, FreeBSD.', 18),
('mcq', 'Windows NT and macOS (XNU) are examples of which structure?', '["Hybrid","Pure layered","Pure microkernel","Batch"]', 'Hybrid', 'الـ Hybrid بيجمع core بأسلوب monolithic للسرعة مع أجزاء microkernel أو modular للمرونة.', 19),
('mcq', 'Three jobs each need CPU 2, then I/O 3, then CPU 1. Run one after another (batch), the total time is 18 units and the CPU works 9 of them. What is the CPU utilization?', '["50%","90%","33%","100%"]', '50%', '9 ÷ 18 = 50%. نص الوقت الـ CPU فاضي مستني I/O. شوف تجربة ١ على Batch.', 20),
('mcq', 'The same three jobs are run with multiprogramming and finish in 10 units with 9 units of CPU work. What is the utilization?', '["90%","50%","18%","100%"]', '90%', '9 ÷ 10 = 90%. التبديل بين الـ jobs ملّى فراغات الـ I/O وخلّى الـ CPU أكثر انشغالاً.', 21),
('mcq', 'A device driver crashes. Which design is most likely to keep the rest of the system alive?', '["Microkernel","Monolithic kernel","Both would always crash","Neither has drivers"]', 'Microkernel', 'في الـ microkernel الـ driver server في user space، فبيتعمله restart. في الـ monolithic الـ driver جوه الـ kernel فممكن يوقّع النظام كله (تجربة ٧).', 22),
('mcq', 'Why do modern operating systems mix several structures instead of using one pure design?', '["To balance speed, flexibility and reliability","Because pure designs cannot run any program","Because hardware forbids it","Only for marketing"]', 'To balance speed, flexibility and reliability', 'كل تصميم له مميزات وعيوب (سرعة، مرونة، موثوقية)، فالأنظمة الحديثة بتجمع أفكار منهم.', 23),
('mcq', 'Why is time-sharing (with swapping jobs to disk) a poor fit for hard real-time systems?', '["Swapping and switching make response time unpredictable, so deadlines can be missed","Time-sharing is too cheap","Hard real-time systems have unlimited disks","Time-sharing never switches jobs"]', 'Swapping and switching make response time unpredictable, so deadlines can be missed', 'الـ Hard real-time محتاج توقيت مضمون. الـ swapping من وإلى الـ disk بيخلّي زمن الاستجابة غير متوقّع، ولهذا الـ hard real-time بيتجنّب secondary storage كبير ومش مدعوم في الـ general-purpose OS.', 24),
('mcq', 'Which statement about system calls and the mode bit is correct?', '["A system call lets a user program ask the kernel to do privileged work in a controlled way","A system call lets user programs run privileged instructions directly","Normal applications run in kernel mode","A system call skips validation"]', 'A system call lets a user program ask the kernel to do privileged work in a controlled way', 'البرنامج مبينفّذش privileged instruction بنفسه، بيطلبها بـ system call فالـ kernel يتأكد (validation) وينفّذ وبعدين يرجع لـ user mode.', 25),
('essay', 'Q1. Compare batch, multiprogrammed and time-sharing systems.', NULL, 'المعيار | Batch | Multiprogramming | Time-sharing

 الفكرة | تجميع jobs متشابهة | عدة jobs في الذاكرة والـ CPU يتبدّل | الـ CPU يتبدّل بسرعة بين jobs في الذاكرة والـ disk

 التفاعل | لا يوجد | محدود | online وتفاعل مباشر

 الهدف | تقليل وقت التجهيز | رفع CPU utilization | سرعة استجابة للمستخدم

 ملاحظات | Automatic job sequencing، أول OS بدائي | التبديل لما job تستنى I/O | Swap in/out بين RAM والـ disk

 كلمات مفتاحية: job sequencing – setup time – I/O wait – utilization – online – swapping', NULL, 1),
('essay', 'Q2. Compare multiprocessor, distributed and clustered systems. Mention the coupling and the advantages.', NULL, '• Multiprocessor: أكتر من CPU بيشاركوا الذاكرة والـ clock (tightly coupled). مزاياه: throughput أعلى، اقتصادي، reliability (graceful degradation).
• Distributed: كل processor ذاكرته المحلية ويتواصلوا بشبكة (loosely coupled). مزاياه: resource sharing، computation speed-up، reliability. نماذجه: client-server وpeer-to-peer، وشبكات LAN وWAN.
• Clustered: جهازين أو أكتر بيشاركوا storage لخدمات عالية الموثوقية. Asymmetric: واحد يشتغل والباقي backup. Symmetric: كلهم يشغّلوا التطبيق.

 كلمات مفتاحية: tightly vs loosely coupled – shared memory – network – shared storage – asymmetric / symmetric', NULL, 2),
('essay', 'Q3. What is a real-time system? Differentiate between hard and soft real-time with examples.', NULL, 'Real-time system: نظام تحكم لتطبيقات مخصصة وليه قيود زمنية محددة، والمهمة لازم تخلص قبل deadline.

 المعيار | Hard | Soft

 لو فات الـ deadline | كارثة | جودة أقل

 Storage | محدود أو معدوم، البيانات في ROM أو ذاكرة قصيرة | ممكن يتكامل مع time-sharing

 الدعم | غير مدعوم في general-purpose OS | مفيد للـ multimedia والـ VR

 مثال | airbag، تحكم في طائرة | video streaming، VR

 كلمات مفتاحية: deadline – catastrophic vs minor drop – ROM – time-sharing conflict – multimedia', NULL, 3),
('essay', 'Q4. Explain dual-mode operation and describe how a system call works. Why is it needed?', NULL, 'الـ hardware فيه mode bit: برامج المستخدم في user mode، والـ privileged instructions (I/O، التحكم في interrupts، تغيير الـ mode) مسموحة في kernel mode بس. لو برنامج حاول ينفّذ privileged instruction في user mode بيحصل trap للـ OS.

 خطوات الـ system call:

 • البرنامج يطلب خدمة (مثلاً read()).
• Trap وتحوّل لـ kernel mode.
• الـ kernel يعمل validation للطلب.
• ينفّذ الخدمة.
• الرجوع لـ user mode.

 الحاجة ليه: حماية الـ OS والـ hardware من البرامج الغلطانة وإعطاء البرامج بوابة منظمة للخدمات.

 كلمات مفتاحية: mode bit – privileged – trap – validation – kernel mode – protection', NULL, 4),
('essay', 'Q5. Compare monolithic, layered, microkernel, loadable-module and hybrid structures with examples.', NULL, 'التصميم | الفكرة | الميزة | العيب | مثال

 Monolithic | كل الخدمات في kernel واحد | سريع | صعب الصيانة، bug يوقّع النظام | UNIX, Linux

 Layered | طبقة N تستخدم N-1 | سهل البناء والـ debugging | صعب تحديد الطبقات، overhead | THE

 Microkernel | الأساسيات في الـ kernel والباقي user-space servers | موثوق | message passing أبطأ | Mach, QNX, MINIX

 Loadable modules | core صغير يحمّل خدمات وقت التشغيل | مرن ونداءات مباشرة | — | Linux, Solaris, FreeBSD

 Hybrid | مزيج من التصاميم | توازن سرعة ومرونة | أعقد | Windows NT, macOS/iOS (XNU)

 كلمات مفتاحية: performance vs safety – address space – N-1 – user-space servers – run-time loading – hybrid', NULL, 5)
) AS v(kind, question, options, answer, explanation, sort_order)
WHERE quiz.subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND quiz.lesson_id = (SELECT id FROM public.lessons WHERE subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND number = 2);

-- Lesson 3 — Processes — States, PCB, Scheduling & IPC
DELETE FROM public.quizzes WHERE subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND lesson_id = (SELECT id FROM public.lessons WHERE subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND number = 3);
INSERT INTO public.quizzes (subject_id, lesson_id, covers_lessons, title, author, source_url, attribution)
SELECT s.id, l.id, '{3}'::int[], 'OS — L3&4: Processes — States, PCB, Scheduling & IPC', 'Dr. Ali Ahmed', 'https://ali-aahmed.github.io/OperatingSystemsLab/', 'الأسئلة من موقع دكتور المادة علي أحمد — مستخدمة بإذنه.'
FROM public.grade_subjects AS s
JOIN public.lessons AS l ON l.subject_id = s.id AND l.number = 3
WHERE s.slug = 'operating-systems-it303';

INSERT INTO public.quiz_questions (quiz_id, kind, question, options, answer, explanation, sort_order)
SELECT quiz.id, v.kind, v.question, v.options::jsonb, v.answer, v.explanation, v.sort_order
FROM public.quizzes AS quiz
CROSS JOIN (VALUES
('mcq', 'What is a process?', '["A program stored on the hard disk","A program in execution","A file that contains source code","A hardware component inside the CPU"]', 'A program in execution', 'الـ Process = برنامج بيتنفّذ فعلاً (Program in execution). البرنامج المخزّن على الـ Disk ده اسمه Program وهو ساكن، وملف الـ source code مجرد ملف، والـ Process مش hardware.', 1),
('mcq', 'Which statement correctly compares a program and a process?', '["A program is active, a process is passive","A program is passive, a process is active","Both are active entities","Both exist only on the disk"]', 'A program is passive, a process is active', 'الـ Program ساكن (passive) على الـ Disk، لكن الـ Process نشط (active) وليه PC و registers وحالة وذاكرة. عشان كده من Program واحد ممكن تعمل Processes كتير.', 2),
('mcq', 'Which part of a process''s memory stores local variables and function return addresses?', '["Heap","Text","Stack","Data"]', 'Stack', 'الـ Stack بيخزّن الـ local variables والـ parameters والـ return address لكل function. الـ Heap للـ dynamic memory، والـ Text للكود، والـ Data للـ global variables.', 3),
('mcq', 'Memory allocated at run time using malloc() or new comes from the:', '["Heap","Stack","Text section","CPU registers"]', 'Heap', 'الـ malloc() و new بيحجزوا من الـ Heap وقت التشغيل، وإنت المسؤول تحررها بـ free/delete. الـ Stack بيتعامل مع الـ local variables أوتوماتيك.', 4),
('mcq', 'The Text section of a process contains:', '["Global variables","Local variables","The executable code (instructions)","Dynamically allocated memory"]', 'The executable code (instructions)', 'الـ Text section فيها الكود التنفيذي (machine instructions) وغالباً read-only. الـ global variables في Data، والـ dynamic memory في Heap، والـ local في Stack.', 5),
('mcq', 'Where are global and static variables stored?', '["Stack","Data section","Heap","PCB"]', 'Data section', 'الـ global و static variables بتتخزن في الـ Data section. الـ PCB ده جدول بتاع الـ OS مش جزء من memory layout بتاع البرنامج.', 6),
('mcq', 'Which of the following is NOT a state in the five-state process model?', '["Ready","Running","Waiting","Compiling"]', 'Compiling', 'الحالات الخمسة: New, Ready, Running, Waiting, Terminated. الـ Compiling مرحلة بتحصل قبل ما البرنامج يبقى Process أصلاً.', 7),
('mcq', 'A process is waiting for the user to type on the keyboard. Its state is:', '["Running","Ready","Waiting (Blocked)","Terminated"]', 'Waiting (Blocked)', 'الـ Process مستنية حدث خارجي (إدخال) فهي Waiting (Blocked). لو Running كانت على الـ CPU، ولو Ready كانت جاهزة وناقصها الـ CPU بس، وهنا هي مش جاهزة لأنها مستنية الـ I/O.', 8),
('mcq', 'A process in the Ready state is:', '["Currently executing on the CPU","In memory, waiting to be assigned to the CPU","Waiting for an I/O operation to finish","Finished its execution"]', 'In memory, waiting to be assigned to the CPU', 'Ready يعني الـ Process جاهزة في الـ RAM وناقصها الـ CPU بس. اللي بتتنفذ حالياً Running، واللي مستنية I/O هي Waiting، واللي خلصت Terminated.', 9),
('mcq', 'A Running process is moved back to Ready when:', '["It requests an I/O operation","Its time slice expires (timer interrupt)","It finishes execution","It is created"]', 'Its time slice expires (timer interrupt)', 'لما الـ time quantum يخلص بيحصل Timer interrupt والـ OS بيرجّع الـ Process لـ Ready عشان غيرها ياخد دور. طلب الـ I/O بيودّيها Waiting، والـ exit بيودّيها Terminated.', 10),
('mcq', 'A Waiting process moves to which state when its I/O completes?', '["Running","Ready","Terminated","New"]', 'Ready', 'بعد ما الـ I/O يخلص بتروح Ready (مش Running على طول)، وبعدين الـ Scheduler هو اللي يدّيها الـ CPU لما يجي دورها.', 11),
('mcq', 'Can a process move directly from Waiting to Running?', '["Yes, as soon as the I/O finishes","Yes, if it has the highest priority","No, it must go to Ready first","No, it must be terminated first"]', 'No, it must go to Ready first', 'لأ. أي Process خارجة من Waiting لازم تدخل الـ Ready queue الأول، والـ Scheduler هو اللي يختار مين ياخد الـ CPU. مفيش سهم Waiting → Running في الرسمة.', 12),
('mcq', 'PCB stands for:', '["Program Counter Block","Process Control Block","Processor Control Bus","Primary Core Buffer"]', 'Process Control Block', 'PCB = Process Control Block، ملف الـ Process اللي فيه كل معلومات الـ OS عنها.', 13),
('mcq', 'Which of the following is NOT stored in the PCB?', '["Process ID (PID)","Values of CPU registers","The Program Counter","The full source code typed by the programmer"]', 'The full source code typed by the programmer', 'الـ PCB فيها معلومات إدارة الـ Process (PID, State, PC, registers…) لكن مش بتخزن كود البرنامج نفسه، ده مكانه الـ Text section.', 14),
('mcq', 'The Program Counter (PC) holds:', '["The number of instructions in the program","The address of the next instruction to execute","The process ID","The size of the stack"]', 'The address of the next instruction to execute', 'الـ PC فيه عنوان الـ instruction الجاية. زي علامة الصفحة في الكتاب: لما الـ Process تتوقف وترجع تكمل، نعرف منين نبدأ.', 15),
('mcq', 'What is a context switch?', '["Copying a program from disk to RAM","Saving the state of the current process and loading the state of another process","Changing the CPU clock speed","Creating a brand-new process"]', 'Saving the state of the current process and loading the state of another process', 'Context switch = حفظ حالة الـ Process الحالية (في الـ PCB) وتحميل حالة Process تانية على الـ CPU. نسخ البرنامج من الـ Disk ده loading، وإنشاء Process جديدة حاجة تانية خالص.', 16),
('mcq', 'Context-switch time is considered:', '["Useful work done for the user","Pure overhead","Time spent on I/O","The burst time of a process"]', 'Pure overhead', 'وقت الـ context switch Overhead: الـ CPU بيكون مشغول بحفظ وتحميل بدل ما يشتغل في برنامج مفيد. عشان كده Quantum صغير أوي = Switches كتير = أداء أسوأ.', 17),
('mcq', 'On a single-core CPU, how many processes can be in the Running state at the same moment?', '["At most one","Two","As many as are in memory","Exactly three"]', 'At most one', 'الـ core الواحد بيشغّل Process واحدة بس في اللحظة (أو ولا واحدة لو idle). التبديل السريع بينهم هو اللي بيدّي إحساس إنهم شغالين مع بعض.', 18),
('mcq', 'Which scheduler selects a process from the Ready queue and gives it the CPU?', '["Long-term scheduler","Medium-term scheduler","Short-term (CPU) scheduler","Disk scheduler"]', 'Short-term (CPU) scheduler', 'الـ Short-term (CPU) scheduler بيختار من الـ Ready queue ويدّي الـ CPU، وبيشتغل كتير جداً. الـ Long-term بيدخّل Jobs للـ Memory.', 19),
('mcq', 'The long-term scheduler controls:', '["Which process runs next on the CPU","The degree of multiprogramming","The speed of context switching","Page replacement"]', 'The degree of multiprogramming', 'الـ Long-term (Job scheduler) بيقرر مين يدخل الـ Memory، فبيتحكم في عدد الـ Processes الموجودة فيها = degree of multiprogramming.', 20),
('mcq', 'A CPU-bound process is one that:', '["Spends most of its time doing I/O","Spends most of its time doing computations on the CPU","Never uses the CPU","Always has the highest priority"]', 'Spends most of its time doing computations on the CPU', 'الـ CPU-bound بتقضي معظم وقتها في حسابات على الـ CPU (زي معالجة فيديو). عكسها I/O-bound بتقضي معظم وقتها مستنية I/O.', 21),
('mcq', 'Which are the two fundamental models of Inter-Process Communication (IPC)?', '["Stack and Heap","Shared Memory and Message Passing","Fork and Exec","Ready and Waiting"]', 'Shared Memory and Message Passing', 'الـ IPC بيتم بطريقتين: Shared Memory (منطقة ذاكرة مشتركة) وMessage Passing (send/receive عن طريق الـ Kernel).', 22),
('mcq', 'True or False: Two processes created from the same program have the same PID.', '["True","False"]', 'False', 'False. كل Process ليها PID فريد حتى لو من نفس البرنامج. زي تجربة ١: Chrome مفتوح كذا مرة = PIDs مختلفة.', 23),
('mcq', 'True or False: Each process has its own separate address space.', '["True","False"]', 'True', 'True. كل Process ليها address space مستقل (Text, Data, Heap, Stack) والـ OS بيحمي كل واحدة من التانية، وعشان كده محتاجين IPC للتواصل.', 24),
('mcq', 'During a context switch, the CPU state (PC and registers) of the old process is saved in:', '["Its PCB","The hard disk boot sector","The Text section of the new process","Nowhere; it is discarded"]', 'Its PCB', 'الحالة بتتحفظ في الـ PCB بتاع الـ Process القديمة، وبتتحمّل منه لما ييجي دورها تاني. لو اتمسحت الـ Process مش هتعرف تكمل من مكانها.', 25),
('essay', 'Q1. Define a process. What is the difference between a program and a process? Give an example.', NULL, 'التعريف: الـ Process هو برنامج أثناء التنفيذ (Program in execution)، وبيشمل: الكود (Text)، الـ Data، الـ Heap، الـ Stack، بالإضافة للـ Program Counter وقيم الـ registers.

 الفرق:
• الـ Program كيان passive (ملف على الـ Disk)، والـ Process كيان active (في الـ RAM وليه state و PC).
• الـ Program ثابت، والـ Process ديناميكي بيتغير مع التنفيذ.
• الـ Process بتستهلك موارد (CPU, memory, files, I/O) والـ Program لأ.
• من Program واحد ممكن تطلع Processes كتير، كل واحدة ليها PID مختلف.

 مثال: الملف chrome.exe = Program. لما تفتحه 3 مرات يبقى عندك 3 Processes.

 كلمات مفتاحية: program in execution – passive vs active – disk vs memory – PID – مثال', NULL, 1),
('essay', 'Q2. Draw and explain the five-state process model.', NULL, 'New --admitted--> Ready --dispatch--> Running --exit--> Terminated
 ^ | |
 |---- interrupt ----| |
 | | I/O or event wait
 |---- I/O done ---- Waiting <--
 • New: الـ Process بتتعمل.
• Ready: جاهزة في الـ Memory ومستنية الـ CPU.
• Running: بتتنفذ على الـ CPU.
• Waiting: مستنية I/O أو حدث.
• Terminated: خلصت.

 الانتقالات: New → Ready (admitted) • Ready → Running (scheduler dispatch) • Running → Ready (interrupt / انتهاء الـ quantum) • Running → Waiting (طلب I/O) • Waiting → Ready (انتهاء I/O) • Running → Terminated (exit).

 كلمات مفتاحية: 5 states – dispatch – interrupt – I/O wait – I/O completion – Waiting يرجع Ready مش Running', NULL, 2),
('essay', 'Q3. What is a PCB? List five fields stored in it and explain why the OS needs it.', NULL, 'PCB (Process Control Block) هي هيكل بيانات بيحتفظ بيه الـ OS لكل Process، وفيه كل المعلومات اللازمة لإدارتها.

 أهم الحقول:
• Process ID (PID)
• Process State
• Program Counter
• CPU Registers
• CPU-scheduling info (priority)
• Memory-management info
• Accounting info و I/O status info

 ليه الـ OS محتاجها؟ عشان لما يوقف Process (Context Switch) يحفظ حالتها في الـ PCB، ولما يرجّعها يحمّل حالتها منها فتكمل من نفس المكان. كمان بيستخدمها الـ Scheduler في اتخاذ القرارات.

 كلمات مفتاحية: data structure – PID – state – PC – registers – save/restore – context switch', NULL, 3),
('essay', 'Q4. Explain the steps of a context switch. Why is it considered overhead?', NULL, '• حصول Interrupt أو system call فيتحول التحكم للـ OS.
• Save: حفظ حالة الـ Process الحالية (PC + registers + state) في الـ PCB بتاعها.
• Select: الـ Scheduler بيختار الـ Process الجاية من الـ Ready queue.
• Load: تحميل حالة الـ Process الجديدة من الـ PCB بتاعها على الـ CPU.
• الـ Process الجديدة بتكمل من آخر نقطة وقفت عندها.

 ليه Overhead؟ لأن الـ CPU بيقضي وقت في الحفظ والتحميل وماحدش بيشتغل في برنامج مفيد خلال الوقت ده. كل ما زادت الـ switches قلّ الشغل المفيد.

 كلمات مفتاحية: interrupt – save state – PCB – scheduler – load state – overhead / no useful work', NULL, 4),
('essay', 'Q5. Describe the memory layout of a process.', NULL, 'الـ Process في الـ Memory بتتقسم لأربعة أجزاء (من الأسفل للأعلى):

 • Text: الكود التنفيذي (instructions)، ثابت وغالباً read-only.
• Data: الـ global و static variables.
• Heap: الذاكرة الديناميكية (malloc/new)، بتكبر لفوق.
• Stack: الـ local variables والـ parameters والـ return addresses، بتكبر لتحت وبتشتغل LIFO.

 بين الـ Heap والـ Stack في مساحة فاضية، ولو اتقابلوا بيحصل خطأ (Stack Overflow / Out of memory).

 كلمات مفتاحية: Text – Data – Heap – Stack – dynamic – local vs global – grows up/down', NULL, 5),
('essay', 'Q6. Compare long-term, short-term and medium-term schedulers.', NULL, 'المعيار | Long-term | Short-term | Medium-term

 الوظيفة | اختيار Jobs من الـ Pool ودخولها الـ Memory | اختيار Process من الـ Ready queue لإعطائها الـ CPU | عمل Swap out / Swap in للـ Processes

 التكرار | نادر | كتير جداً (ms) | حسب الحاجة

 السرعة المطلوبة | ممكن يبقى بطيء | لازم سريع جداً | متوسطة

 بيتحكم في | degree of multiprogramming | مين يشتغل دلوقتي | تقليل الحمل على الـ Memory

 كلمات مفتاحية: job scheduler – CPU scheduler – swapping – degree of multiprogramming – frequency', NULL, 6),
('essay', 'Q7. Compare shared memory and message passing as IPC models.', NULL, 'المعيار | Shared Memory | Message Passing

 الفكرة | منطقة ذاكرة مشتركة بتقرا وتكتب فيها الـ Processes مباشرة | تبادل رسايل بـ send() و receive() عن طريق الـ Kernel

 السرعة | أسرع (الـ Kernel بيتدخل في الإعداد بس) | أبطأ (system call لكل رسالة)

 التنسيق | لازم Synchronization بيد المبرمج | الـ OS بيتولى الإدارة، أسهل

 مناسب لـ | تبادل كمية بيانات كبيرة على نفس الجهاز | رسايل صغيرة، وأنظمة موزعة

 كلمات مفتاحية: shared region – kernel involvement – synchronization – send/receive – speed – distributed', NULL, 7)
) AS v(kind, question, options, answer, explanation, sort_order)
WHERE quiz.subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND quiz.lesson_id = (SELECT id FROM public.lessons WHERE subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND number = 3);

-- Lesson 5 — Threads & Multithreading Models
DELETE FROM public.quizzes WHERE subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND lesson_id = (SELECT id FROM public.lessons WHERE subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND number = 5);
INSERT INTO public.quizzes (subject_id, lesson_id, covers_lessons, title, author, source_url, attribution)
SELECT s.id, l.id, '{5}'::int[], 'OS — L5: Threads & Multithreading Models', 'Dr. Ali Ahmed', 'https://ali-aahmed.github.io/OperatingSystemsLab/', 'الأسئلة من موقع دكتور المادة علي أحمد — مستخدمة بإذنه.'
FROM public.grade_subjects AS s
JOIN public.lessons AS l ON l.subject_id = s.id AND l.number = 5
WHERE s.slug = 'operating-systems-it303';

INSERT INTO public.quiz_questions (quiz_id, kind, question, options, answer, explanation, sort_order)
SELECT quiz.id, v.kind, v.question, v.options::jsonb, v.answer, v.explanation, v.sort_order
FROM public.quizzes AS quiz
CROSS JOIN (VALUES
('mcq', 'What is a thread?', '["The smallest unit of CPU scheduling inside a process","A whole program stored on the disk","A type of memory chip","A command typed by the user"]', 'The smallest unit of CPU scheduling inside a process', 'الـ Thread هو أصغر وحدة بيجدولها الـ CPU، وهو وحدة تنفيذ جوه الـ process.', 1),
('mcq', 'Which of these is shared by all the threads of one process?', '["Code, data and open files","The stack","The program counter","The registers"]', 'Code, data and open files', 'الكود والبيانات والملفات مشتركة. الـ stack والـ PC والـ registers خاصة بكل thread (تجربة ٢).', 2),
('mcq', 'Which of these does each thread own privately?', '["Its own stack, registers and program counter","The code of the program","The open files","The whole address space"]', 'Its own stack, registers and program counter', 'كل thread لها stack وregisters وPC وThread ID خاصين بيها، عشان تكمّل من مكانها هي.', 3),
('mcq', 'A web browser loads a page, plays a video and reacts to your clicks at the same time. Which kind of process is it?', '["A modern multithreaded process","A traditional single-threaded process","A batch job","A kernel module"]', 'A modern multithreaded process', 'المتصفح بيستخدم أكتر من thread لمهام مختلفة في نفس الوقت = modern process. الآلة الحاسبة هي مثال الـ single thread.', 4),
('mcq', 'Why is creating a new process called heavy?', '["It needs copying page tables, a separate memory space and a lot of OS bookkeeping","It needs no memory","It only needs one register","It is always done by the user"]', 'It needs copying page tables, a separate memory space and a lot of OS bookkeeping', 'إنشاء process فيها نسخ page tables وحجز ذاكرة منفصلة وشغل إداري للـ OS، وده بيخلي الـ threads الخفيفة بديل أحسن.', 5),
('mcq', 'How do the threads of the same process usually exchange data?', '["Directly through shared memory and variables","Only through the network","By rebooting the computer","They cannot exchange data"]', 'Directly through shared memory and variables', 'بيقروا ويكتبوا في نفس الذاكرة المشتركة فالتواصل سريع جداً. أما الـ processes فمحتاجة IPC بدعم الـ OS.', 6),
('mcq', 'True or False: If one thread of a process crashes badly, the whole process may go down.', '["True","False"]', 'True', 'True. الـ threads بتشارك نفس الـ address space، فغلطة thread ممكن تبوّظ الذاكرة المشتركة وتوقّع الـ process كلها (تجربة ١).', 7),
('mcq', 'Which one is NOT a benefit of multithreading?', '["Each thread gets its own private copy of all the code and data","Responsiveness","Economy","Scalability"]', 'Each thread gets its own private copy of all the code and data', 'الفوايد: Responsiveness, Resource sharing, Economy, Scalability. الـ threads بتشارك الكود والبيانات، مش بتاخد نسخ خاصة منهم.', 8),
('mcq', 'A text editor keeps accepting your typing while it saves a big file in the background. Which benefit is this?', '["Responsiveness","Economy","Scalability","Resource sharing"]', 'Responsiveness', 'البرنامج كمّل شغل رغم إن جزء منه مشغول = Responsiveness، وده مهم للـ user interfaces.', 9),
('mcq', 'On a single-core system, how do four threads make progress?', '["By taking turns, so only one runs at any instant (concurrency)","All four run at the same instant","They cannot run at all","They run only on the disk"]', 'By taking turns, so only one runs at any instant (concurrency)', 'ده الـ concurrency: التبديل السريع بيخلّي الكل يتقدّم، لكن في كل لحظة thread واحدة بس بتتنفّذ (تجربة ٣).', 10),
('mcq', 'What does parallelism mean?', '["Tasks really run at the same instant on multiple cores","Tasks take turns on one core","Tasks never finish","Tasks wait for each other forever"]', 'Tasks really run at the same instant on multiple cores', 'الـ parallelism = تنفيذ فعلي في نفس اللحظة على أكتر من core.', 11),
('mcq', 'Core 0 adds the first half of two arrays and core 1 adds the second half. What kind of parallelism is this?', '["Data parallelism","Task parallelism","No parallelism","Batch parallelism"]', 'Data parallelism', 'نفس العملية (الجمع) على أجزاء مختلفة من البيانات = data parallelism.', 12),
('mcq', 'One thread sorts the data, another computes the average and a third draws a graph. What kind of parallelism is this?', '["Task parallelism","Data parallelism","Memory parallelism","Disk parallelism"]', 'Task parallelism', 'عمليات مختلفة على نفس البيانات = task parallelism. وأغلب البرامج بتستخدم النوعين.', 13),
('mcq', 'Who creates user threads?', '["The programmer, using a threads library in the application code","The BIOS","The disk controller","The printer"]', 'The programmer, using a threads library in the application code', 'الـ user threads بيعملها المبرمج بـ threads library، أما الـ kernel threads فبيديرها الـ OS مباشرة.', 14),
('mcq', 'In the many-to-one model, many user threads are mapped to:', '["A single kernel thread","One kernel thread each","Four kernel threads exactly","No kernel thread"]', 'A single kernel thread', 'Many-to-One: كل الـ user threads على kernel thread واحدة.', 15),
('mcq', 'In the many-to-one model, one user thread blocks while waiting for I/O. What happens?', '["All the threads block","Only that thread waits and the rest continue","The computer reboots","The kernel creates ten new threads"]', 'All the threads block', 'لأن كلهم على kernel thread واحدة، لو اتحجزت الكل بيتحجز (تجربة ٥). ده عيب في الموديل ده.', 16),
('mcq', 'What is the main advantage of the one-to-one model?', '["Threads can run in parallel on multicore CPUs, and a blocked thread does not stop the others","It needs the fewest kernel threads","It is the easiest model to build inside the OS","It works only with one core"]', 'Threads can run in parallel on multicore CPUs, and a blocked thread does not stop the others', 'كل user thread لها kernel thread: يعني true concurrency، ولو واحدة اتحجزت الباقي يكمّل.', 17),
('mcq', 'What is the cost of the one-to-one model?', '["Creating kernel threads uses more memory and CPU overhead","It cannot use multiple cores","One blocked thread blocks all","It needs a telephone line"]', 'Creating kernel threads uses more memory and CPU overhead', 'كل kernel thread بتاخد ذاكرة وCPU overhead، فعدد الـ threads الكبير جداً ممكن يبقى مكلف.', 18),
('mcq', '20 incoming calls are routed to 4 free customer service representatives as soon as any becomes free. Which model is this like?', '["Many-to-many","Many-to-one","One-to-one","None of them"]', 'Many-to-many', 'المكالمات = user threads والممثلين = kernel threads، والتوزيع ديناميكي = Many-to-Many.', 19),
('mcq', 'Which model do modern systems such as Windows and Linux use?', '["One-to-one","Many-to-one","No threads at all","Batch model"]', 'One-to-one', 'Windows و Linux بيستخدموا one-to-one. والـ many-to-one قليل الاستخدام حالياً.', 20),
('mcq', 'Why can a many-to-one program not use several cores at once, even on an 8-core CPU?', '["Only one thread can access the kernel at a time, because there is just one kernel thread","The cores are too slow","User threads cannot be created","The cache is too small"]', 'Only one thread can access the kernel at a time, because there is just one kernel thread', 'فيه kernel thread واحدة بس، والـ kernel هو اللي بيجدول على الـ cores، فمفيش غير thread واحدة بتتنفّذ في اللحظة (مفيش true concurrency).', 21),
('mcq', 'A program wants to create 10,000 user threads but not waste OS resources, and it also wants a blocked thread not to stop the others. Which model fits best?', '["Many-to-many","Many-to-one","One-to-one","None, it is impossible"]', 'Many-to-many', 'الـ Many-to-Many بيوزّع threads كتير على عدد أصغر من kernel threads، فمفيش هدر موارد، وlو واحدة اتحجزت الباقي بيكمّل. (والتمن: تعقيد التنفيذ).', 22),
('mcq', 'A CPU-heavy program is split into 4 threads and run on a single-core computer. Will it finish about 4 times faster?', '["No, the threads only take turns, so there is no real parallel speed-up","Yes, always exactly 4 times faster","Yes, because threads are free","It will never finish"]', 'No, the threads only take turns, so there is no real parallel speed-up', 'على core واحد الـ threads بتتبدّل بس (concurrency)، فمفيش تنفيذ حقيقي متوازي. الفايدة هنا غالباً responsiveness مش سرعة، وفيه overhead بسيط للتبديل.', 23),
('mcq', 'Two threads each add 1 to a shared counter 1000 times, but the final value is sometimes less than 2000. What is the most likely reason?', '["A race condition on the shared variable because the threads were not coordinated","The stack is shared","The program counter is shared","The CPU is too hot"]', 'A race condition on the shared variable because the threads were not coordinated', 'الـ counter بيتشارك بين الـ threads، ولو الاتنين قرا وكتب في توقيت متداخل بيضيع تحديث. ده race condition ولازم تنسيق (synchronization).', 24),
('mcq', 'Why does a crash in one thread threaten the whole process, while a crashed process rarely harms other processes?', '["Threads share one address space, while processes have separate address spaces","Threads are bigger than processes","Processes have no memory","Threads run in kernel mode only"]', 'Threads share one address space, while processes have separate address spaces', 'الـ threads بتشارك نفس الذاكرة فخطأ فيها بيأثر على الكل. الـ processes كل واحدة في address space منفصل فالـ OS بيعزلها (تجربة ١).', 25),
('essay', 'Q1. Define a thread. What do the threads of one process share and what does each thread own privately? Give examples of traditional and modern processes.', NULL, 'Thread: أصغر وحدة بيجدولها الـ CPU، ووحدة تنفيذ جوه process. الـ process الواحدة فيها thread أو أكتر.

 • مشترك: code, data (وheap) و open files.
• خاص بكل thread: Thread ID, program counter, registers, stack.

 Traditional process: thread واحد (مثال: Calculator). Modern process: أكتر من thread (مثال: المتصفح بيحمّل صفحة ويشغّل فيديو ويستقبل ضغطات المستخدم في نفس الوقت).

 كلمات مفتاحية: smallest unit of CPU scheduling – shared memory – PC/registers/stack – TID – single vs multiple threads', NULL, 1),
('essay', 'Q2. Why do we use threads? Compare a process and a thread.', NULL, 'المشكلة: إنشاء process تقيل (نسخ page tables، ذاكرة منفصلة، bookkeeping). الحل: threads خفيفة بتشارك موارد الـ process، والتواصل بينها مباشر وسريع عبر الذاكرة المشتركة.

 الجانب | Process | Thread

 الذاكرة | address space منفصل | مشترك مع الـ process

 موارده | code, data, heap, files | stack, registers, PC

 الإنشاء | تقيل | خفيف

 التواصل | IPC بدعم الـ OS | متغيرات مشتركة

 لو ضرب | غالباً الباقي مبيتأثرش | الـ process كلها ممكن تقع

 كلمات مفتاحية: heavyweight vs lightweight – shared address space – IPC – crash impact', NULL, 2),
('essay', 'Q3. Differentiate between concurrency and parallelism. Explain data and task parallelism and the challenges of multicore programming.', NULL, '• Concurrency: على core واحد، threads بتتبدّل بسرعة فكلها بتتقدّم لكن واحدة بس في اللحظة.
• Parallelism: على multicore، أكتر من thread بتتنفّذ فعلاً في نفس اللحظة.

 Data parallelism: نفس العملية على أجزاء من البيانات (جمع نصّين من array على core 0 وcore 1). Task parallelism: عمليات مختلفة (sort, average, draw graph). أغلب البرامج بتستخدم النوعين.

 التحديات: dividing work، balance، data splitting، data dependency، testing & debugging (race conditions).

 كلمات مفتاحية: interleaving – simultaneous – same operation / different operations – balance – dependency – race condition', NULL, 3),
('essay', 'Q4. Explain the three multithreading models: many-to-one, one-to-one and many-to-many. Mention user vs kernel threads, pros, cons and an analogy for each.', NULL, 'User threads: بيعملها المبرمج بـ threads library. Kernel threads: بيديرها الـ OS. الهدف ربط الـ user threads بالـ kernel threads.

 النموذج | الفكرة | الميزة | العيب | التشبيه

 Many-to-One | كتير على kernel thread واحد | بسيط | blocking يوقف الكل، ومفيش true parallelism | خط تليفون واحد

 One-to-One | كل user thread لها kernel thread | parallelism، والـ blocking محدود | overhead أعلى (ذاكرة وCPU) | كل موظف له كمبيوتر (Windows, Linux)

 Many-to-Many | كتير على عدد أصغر أو مساوي من kernel threads | أحسن ما في الاتنين | معقد التنفيذ | ٢٠ مكالمة على ٤ ممثلين

 كلمات مفتاحية: mapping – blocking – true concurrency – overhead – multiplexing', NULL, 4),
('essay', 'Q5. List and explain the benefits of multithreading with an example for each.', NULL, '• Responsiveness: الاستمرار في الشغل لو جزء اتحجز (واجهة المستخدم فضلت شغالة أثناء حفظ ملف).
• Resource sharing: الـ threads بتشارك موارد الـ process، وده أسهل من shared memory أو message passing.
• Economy: أرخص من إنشاء process، والتبديل بين threads overhead أقل من الـ context switching.
• Scalability: الـ process تستفيد من الـ multicore (برنامج بيشغّل threads على كل الـ cores).

 كلمات مفتاحية: responsiveness – resource sharing – economy – scalability – multicore', NULL, 5)
) AS v(kind, question, options, answer, explanation, sort_order)
WHERE quiz.subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND quiz.lesson_id = (SELECT id FROM public.lessons WHERE subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND number = 5);

-- Lesson 6 — CPU Scheduling
DELETE FROM public.quizzes WHERE subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND lesson_id = (SELECT id FROM public.lessons WHERE subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND number = 6);
INSERT INTO public.quizzes (subject_id, lesson_id, covers_lessons, title, author, source_url, attribution)
SELECT s.id, l.id, '{6}'::int[], 'OS — L6: CPU Scheduling', 'Dr. Ali Ahmed', 'https://ali-aahmed.github.io/OperatingSystemsLab/', 'الأسئلة من موقع دكتور المادة علي أحمد — مستخدمة بإذنه.'
FROM public.grade_subjects AS s
JOIN public.lessons AS l ON l.subject_id = s.id AND l.number = 6
WHERE s.slug = 'operating-systems-it303';

INSERT INTO public.quiz_questions (quiz_id, kind, question, options, answer, explanation, sort_order)
SELECT quiz.id, v.kind, v.question, v.options::jsonb, v.answer, v.explanation, v.sort_order
FROM public.quizzes AS quiz
CROSS JOIN (VALUES
('mcq', 'Which component chooses the next process from the Ready Queue?', '["The CPU scheduler","The dispatcher","The interrupt vector","The device driver"]', 'The CPU scheduler', 'الـ Scheduler هو المخ اللي بيختار. الـ Dispatcher بينفّذ التسليم بعد القرار.', 1),
('mcq', 'Which one is NOT a core function of the dispatcher?', '["Choosing the process with the shortest burst","Context switching","Switching to user mode","Jumping to the proper location in the user program"]', 'Choosing the process with the shortest burst', 'وظايف الـ Dispatcher التلاتة: context switch، التحويل لـ user mode، والقفز لمكان الـ PC. الاختيار شغل الـ Scheduler.', 2),
('mcq', 'What is dispatch latency?', '["The time the dispatcher needs to stop one process and start another","The time a process waits in the ready queue","The time between submission and the first response","The length of one CPU burst"]', 'The time the dispatcher needs to stop one process and start another', 'Dispatch latency = زمن التبديل بين عمليتين (وقت ضايع). مدة الانتظار في الطابور اسمها Waiting time.', 3),
('mcq', 'Which transition does NOT exist in the process state diagram?', '["Ready → Waiting","Ready → Running","Running → Waiting","Waiting → Ready"]', 'Ready → Waiting', 'العملية الـ Ready مش شغالة على الـ CPU فمش هتطلب I/O. الطلب بيحصل وهي Running ← Waiting.', 4),
('mcq', 'Which process type has many very short CPU bursts?', '["I/O-bound","CPU-bound","Batch only","Real-time only"]', 'I/O-bound', 'الـ I/O-bound (زي المحررات والـ GUI) bursts قصيرة كتير. الـ CPU-bound عكسها: bursts قليلة وطويلة.', 5),
('mcq', 'Which criterion measures the total time from submission to completion?', '["Turnaround time","Waiting time","Response time","Throughput"]', 'Turnaround time', 'Turnaround = CT − AT. الـ Waiting هو الوقت في الـ ready queue بس، والـ Response لحد أول رد.', 6),
('mcq', 'Which pair of criteria should be MAXIMIZED?', '["CPU utilization and throughput","Turnaround and waiting time","Response and waiting time","Throughput and turnaround time"]', 'CPU utilization and throughput', 'بنعظّم CPU utilization وthroughput، وبنقلّل turnaround وwaiting وresponse.', 7),
('mcq', 'How is waiting time calculated for a process?', '["Turnaround time − Burst time","Completion time − Arrival time","First CPU time − Arrival time","Burst time − Arrival time"]', 'Turnaround time − Burst time', 'WT = TAT − BT. الاختيار التاني هو TAT نفسه، والتالت هو Response time.', 8),
('mcq', 'FCFS is managed with a FIFO queue and is:', '["Non-preemptive","Preemptive","Preemptive only with aging","Priority-based"]', 'Non-preemptive', 'FCFS بتكمّل لآخرها ومحدّش بياخد منها الـ CPU. زي الطابور في السوبر ماركت.', 9),
('mcq', 'Which algorithm gives the minimum average waiting time?', '["SJF / SRTF","FCFS","Round Robin","MLQ"]', 'SJF / SRTF', 'SJF/SRTF هو الـ Optimal في متوسط الانتظار، لكن بيحتاج معرفة طول الـ burst وبيجوّع الطويلة.', 10),
('mcq', 'What problem does aging solve?', '["Starvation of low-priority processes","The convoy effect","High dispatch latency","Race conditions"]', 'Starvation of low-priority processes', 'Aging بيرفع أولوية اللي مستنية من زمان (مثلاً ننقص رقمها 1 كل 15 دقيقة) فمحدّش يتجوّع.', 11),
('mcq', 'In priority scheduling (as in the lecture), which process has the HIGHEST priority?', '["The one with the smallest priority number","The one with the largest priority number","The one that arrived last","The one with the longest burst"]', 'The one with the smallest priority number', 'في المحاضرة: أصغر رقم = أعلى أولوية.', 12),
('mcq', 'If the time quantum of Round Robin becomes extremely large, RR behaves like:', '["FCFS","SJF","Priority scheduling","MLFQ"]', 'FCFS', 'لو q أكبر من أي burst، كل process هتخلص في دورها من غير ما تتقاطع ← FCFS.', 13),
('mcq', 'With q = 10 ms and context-switch time s = 1 ms, the RR CPU efficiency is about:', '["90.9%","50%","10%","100%"]', '90.9%', 'Efficiency = q/(q+s) = 10/11 ≈ 90.9%.', 14),
('mcq', 'In MLFQ, where is a brand-new process placed?', '["In the highest-priority queue (Q0)","In the lowest-priority queue","In a random queue","In the queue that matches its burst length"]', 'In the highest-priority queue (Q0)', 'أي process جديدة بتبدأ في Q0، وبتنزل لو استهلكت الـ quantum كله.', 15),
('mcq', 'Which scheduling design uses separate queues with a FIXED assignment of each process (used in embedded and real-time systems)?', '["Multilevel Queue (MLQ)","Multilevel Feedback Queue (MLFQ)","SRTF","FCFS"]', 'Multilevel Queue (MLQ)', 'MLQ بتثبّت العملية في طابورها. MLFQ هي اللي بتنقلها حسب سلوكها.', 16),
('mcq', 'A CPU-bound job arrives first and runs for a very long time; many short jobs arrive right after it. Which algorithm suffers most from this?', '["FCFS","SRTF","Round Robin","Preemptive priority"]', 'FCFS', 'ده الـ Convoy effect: القصيرة بتستنى ورا الطويلة في FCFS. باقي الخوارزميات بتقدر تقاطع أو تدّي كل واحدة دور.', 17),
('mcq', 'A time-sharing system with many users editing documents should mainly optimize:', '["Response time","Throughput only","Turnaround of the longest job","Idle CPU time"]', 'Response time', 'الأنظمة التفاعلية المستخدم فيها مستني رد سريع ← Response time. الـ Batch هو اللي بيهتم بالـ throughput.', 18),
('mcq', 'Why is SJF hard to implement exactly in a real general-purpose scheduler?', '["The length of the next CPU burst is not known in advance","It needs a very large Gantt chart","It cannot run more than 3 processes","It requires a quantum"]', 'The length of the next CPU burst is not known in advance', 'محدّش يعرف طول الـ burst الجاي، فبنعتمد على تقدير من التاريخ السابق.', 19),
('mcq', 'How can SRTF cause starvation?', '["Short jobs keep arriving and the long job never gets the CPU","The quantum is too small","The dispatcher is slow","Two processes wait for each other"]', 'Short jobs keep arriving and the long job never gets the CPU', 'طول ما بتيجي عمليات أقصر من المتبقي للطويلة، الطويلة بتفضل تتأجّل. (الانتظار المتبادل ده Deadlock، موضوع تاني).', 20),
('mcq', 'In RR with q = 1 ms and a context-switch time of 1 ms, what fraction of CPU time is wasted?', '["50%","10%","1%","0%"]', '50%', 'Efficiency = 1/(1+1) = 50%، يعني نص الوقت ضايع في التبديل.', 21),
('mcq', 'FCFS with all arrivals at 0 and bursts P1 = 24, P2 = 3, P3 = 3 (order P1, P2, P3). The average waiting time is:', '["17 ms","3 ms","13 ms","27 ms"]', '17 ms', 'WT: P1=0، P2=24، P3=27 ← (0+24+27)/3 = 17.', 22),
('mcq', 'Same processes (P1 = 24, P2 = 3, P3 = 3) but the FCFS order is P2, P3, P1. The average waiting time becomes:', '["3 ms","17 ms","9 ms","6 ms"]', '3 ms', 'WT: P2=0، P3=3، P1=6 ← (0+3+6)/3 = 3. نفس العمليات ومتوسط مختلف تماماً: ده معنى الـ Convoy.', 23),
('mcq', 'A process has AT = 2, BT = 5 and finishes at CT = 12. What is its waiting time?', '["5 ms","10 ms","7 ms","3 ms"]', '5 ms', 'TAT = 12−2 = 10، WT = TAT − BT = 10−5 = 5.', 24),
('mcq', 'A process arrives at time 3 and gets the CPU for the first time at time 9. Its response time is:', '["6 ms","9 ms","3 ms","12 ms"]', '6 ms', 'RT = أول CPU − AT = 9 − 3 = 6.', 25),
('mcq', 'RR with q = 2 ms. P1 = 4 ms and P2 = 2 ms, both arrive at 0. The average waiting time is:', '["2 ms","3 ms","4 ms","1 ms"]', '2 ms', 'الشارت: P1(0-2) P2(2-4) P1(4-6). WT(P1) = 6−4 = 2، WT(P2) = 4−2 = 2 ← المتوسط 2.', 26),
('mcq', 'Non-preemptive SJF: P1(AT 0, BT 6), P2(2, 8), P3(4, 7), P4(5, 3). The average waiting time is:', '["5 ms","6.5 ms","7.75 ms","4 ms"]', '5 ms', 'الترتيب P1,P4,P3,P2 ← WT: 0 و1 و5 و14 ← المتوسط (0+1+5+14)/4 = 5.', 27),
('mcq', 'An interactive process that always blocks for I/O before using its whole quantum will tend to stay in which MLFQ queue?', '["A high-priority queue (Q0)","The lowest queue","It leaves the system","It alternates randomly"]', 'A high-priority queue (Q0)', 'الـ demote بيحصل لما تستهلك الـ quantum كله. اللي بتسيب الـ CPU بدري (I/O-bound) بتفضل في الطوابير العليا.', 28),
('mcq', 'Why do preemptive kernels need locks to protect shared kernel data?', '["A process can be preempted in the middle of updating shared data","Because non-preemptive kernels do not have data","Because preemption removes the dispatcher","Because the quantum is shared"]', 'A process can be preempted in the middle of updating shared data', 'لو اتقاطعت العملية في نص تحديث بيانات مشتركة، عملية تانية ممكن تشوف حالة نص-محدّثة. ده ربط مباشر بالـ Race Condition (محاضرة 6).', 29),
('mcq', 'In the MLFQ slide example (Q0: RR q=8, Q1: RR q=16, Q2: FCFS; P1 arrives at 0 with BT=35; P2 arrives at 10 with BT=4), P1 finally finishes at:', '["39 ms","35 ms","28 ms","43 ms"]', '39 ms', 'P1 في Q0 (0-8)، ثم Q1 (8-10) واتقاطعت بوصول P2، P2 في Q0 (10-14)، P1 كمّلت Q1 (14-28) بباقي الـ quantum، ثم Q2 (28-39). الإجمالي 35 + 4 = 39.', 30),
('mcq', 'Which statement about Round Robin is TRUE?', '["It gives the best response time for interactive systems but has context-switch overhead","It guarantees the minimum average waiting time","It is non-preemptive","It starves long jobs"]', 'It gives the best response time for interactive systems but has context-switch overhead', 'RR أحسن response time للتفاعلي، وبتدفع ده من overhead التبديل. وهي Preemptive ومفيهاش Starvation.', 31),
('essay', 'Q1. Differentiate between the CPU scheduler and the dispatcher. List the four points at which scheduling decisions may be made, and compare preemptive and non-preemptive scheduling.', NULL, 'Scheduler: بيختار process من الـ Ready Queue (القرار). Dispatcher: بيدّي الـ CPU فعلاً للمختارة، ووظايفه: context switch (حفظ وتحميل الـ PCB)، التحويل لـ user mode، والقفز لمكان الـ PC. الزمن بتاعه = dispatch latency.

 نقاط القرار: 1) Running ← Waiting 2) Running ← Ready 3) Waiting ← Ready 4) Termination. لو القرار بيحصل في 1 و4 بس ← non-preemptive.

 الجانب | Non-preemptive | Preemptive

 التحكم | العملية تكمّل لحد ما تخلص أو تستنى | الـ OS يسحب الـ CPU

 الاستجابة | ضعيفة للتفاعلي | ممتازة

 Overhead | قليل | أعلى

 البيانات المشتركة | أأمن | تحتاج locks

 أمثلة | MS-DOS | Windows 10/11, Linux, macOS

 كلمات مفتاحية: ready queue – context switch – user mode – PC – dispatch latency – preemption', NULL, 1),
('essay', 'Q2. List the five scheduling criteria and state which should be maximized and which minimized. Why can''t we optimize all of them at once? Give an example of a system that prefers response time and one that prefers throughput.', NULL, '• CPU utilization: نسبة انشغال الـ CPU (عظّم).
• Throughput: عدد العمليات المنتهية في الوحدة (عظّم).
• Turnaround: من التسليم للانتهاء (قلّل).
• Waiting: الوقت في الـ ready queue (قلّل).
• Response: من التسليم لأول رد (قلّل).

 التعارض: مثلاً RR بتحسّن Response لكن بتزوّد context switches فبتقلّل الـ throughput والـ utilization. SJF بتحسّن WT لكن بتأجّل الطويلة.

 أمثلة: نظام تفاعلي (Desktop/Time-sharing) ← Response time. نظام Batch (مرتبات بالليل) ← Throughput.

 كلمات مفتاحية: maximize vs minimize – trade-off – interactive vs batch', NULL, 2),
('essay', 'Q3. (Problem) Processes: P1(AT 0, BT 7), P2(AT 2, BT 4), P3(AT 4, BT 1), P4(AT 5, BT 4). Draw the Gantt chart and compute the average waiting time for: (a) FCFS, (b) non-preemptive SJF, (c) SRTF.', NULL, '(a) FCFS: P1(0-7) P2(7-11) P3(11-12) P4(12-16). WT: P1=0، P2=5، P3=7، P4=7 ← 19/4 = 4.75.

 (b) SJF: P1(0-7)، وعند 7 الجاهزين P2(4) وP3(1) وP4(4) فيتختار P3. الشارت: P1(0-7) P3(7-8) P2(8-12) P4(12-16). WT: P1=0، P3=3، P2=6، P4=7 ← 16/4 = 4.0.

 (c) SRTF: P1(0-2) P2(2-4) P3(4-5) P2(5-7) P4(7-11) P1(11-16). WT: P1=16−0−7=9، P2=7−2−4=1، P3=5−4−1=0، P4=11−5−4=2 ← 12/4 = 3.0.

 الخلاصة: SRTF < SJF < FCFS في متوسط الانتظار، وده متوقع لأن SJF/SRTF Optimal.

 كلمات مفتاحية: Gantt – WT = TAT − BT – shortest remaining – preemption', NULL, 3),
('essay', 'Q4. (Problem) Round Robin with quantum = 3 ms. P1 = 5 ms, P2 = 3 ms, P3 = 8 ms (all arrive at 0). Draw the Gantt chart, then compute turnaround time and waiting time for each process and the averages.', NULL, 'Gantt: P1(0-3) P2(3-6) P3(6-9) P1(9-11) P3(11-14) P3(14-16).

 Process | CT | TAT | WT | RT

 P1 | 11 | 11 | 6 | 0

 P2 | 6 | 6 | 3 | 3

 P3 | 16 | 16 | 8 | 6

 متوسط WT = (6+3+8)/3 ≈ 5.67. متوسط TAT = 33/3 = 11.

 كلمات مفتاحية: circular FIFO queue – quantum – remaining burst – back of the queue', NULL, 4),
('essay', 'Q5. (Problem) Preemptive priority scheduling (smallest number = highest priority): P1(AT 0, BT 5, prio 3), P2(AT 1, BT 3, prio 1), P3(AT 2, BT 2, prio 2). Draw the Gantt chart and compute WT and RT. Then recompute the average WT if the algorithm were non-preemptive.', NULL, 'Preemptive: P1(0-1) ← يوصل P2 (أولوية أعلى) فيسحب ← P2(1-4) ← P3(4-6) (أولوية 2 أعلى من 3) ← P1(6-10).

 Process | CT | TAT | WT | RT

 P1 | 10 | 10 | 5 | 0

 P2 | 4 | 3 | 0 | 0

 P3 | 6 | 4 | 2 | 2

 متوسط WT = 7/3 ≈ 2.33.

 Non-preemptive: P1(0-5) P2(5-8) P3(8-10). WT: P1=0، P2=4، P3=6 ← 10/3 ≈ 3.33. الـ preemption حسّنت وقت العملية عالية الأولوية.

 كلمات مفتاحية: smallest number = highest – preempt on arrival – compare with non-preemptive', NULL, 5),
('essay', 'Q6. Explain the effect of the time quantum on Round Robin. Using efficiency = q/(q+s) with s = 1 ms, compute the efficiency for q = 1, 2, 4, 10 and 20 ms and discuss how to choose q.', NULL, '• q → ∞: RR تتحول لـ FCFS (convoy وresponse وحش).
• q صغير جداً: context switches كتير فالـ overhead بياكل الـ CPU.

 q | q/(q+1)

 1 ms | 50%
2 ms | 66.7%
4 ms | 80%
10 ms | 90.9%
20 ms | 95.2%

 الاختيار: q يكون كبير بما يكفي (الأغلبية الساحقة من الـ bursts تخلص في quantum واحد) وصغير بما يكفي لـ response سريع. المحاضرة بتقول 10–100 ms.

 كلمات مفتاحية: overhead – FCFS limit – efficiency – 10–100 ms – trade-off', NULL, 6),
('essay', 'Q7. What are the convoy effect and starvation? In which algorithms do they appear, and how can each be reduced? Use the FCFS example (P1=21, P2=3, P3=6, P4=2) to show the effect of order.', NULL, 'Convoy effect (FCFS): عمليات قصيرة بتستنى ورا عملية طويلة. بترتيب P1,P2,P3,P4 الـ WT = 0 و21 و24 و30 ← متوسط 18.75. بترتيب P4,P2,P3,P1 الـ WT = 0 و2 و5 و11 ← متوسط 4.5. نفس العمليات، والترتيب عمل الفرق. التخفيف: SJF أو RR.

 Starvation (SJF/SRTF وPriority): عملية طويلة أو أولويتها واطية ممكن متاخدش الـ CPU لو بتيجي عمليات أقصر/أهم باستمرار. الحل: Aging (رفع أولوية اللي مستنية، مثلاً −1 كل 15 دقيقة).

 كلمات مفتاحية: convoy – 18.75 vs 4.5 – starvation – aging', NULL, 7),
('essay', 'Q8. (Problem) MLFQ with Q0: RR q=4, Q1: RR q=8, Q2: FCFS. P1 arrives at 0 with BT=20 and P2 arrives at 5 with BT=3. Follow the MLFQ rules, draw the Gantt chart (with queue names) and find the waiting time of both processes.', NULL, '• P1 في Q0 من 0 لـ 4: استهلكت الـ quantum كله ← تنزل لـ Q1 (متبقي 16).

 • P1 في Q1 من 4 لـ 5، وعند 5 بتوصل P2 في Q0 (أعلى) ← P1 اتقاطعت بعد ما استهلكت 1 من 8، بتفضل في Q1 وباقي الـ quantum = 7.

 • P2 في Q0 من 5 لـ 8 وبتخلص (3 < 4).

 • P1 في Q1 من 8 لـ 15 (7 وحدات = باقي الـ quantum) ← استهلكته ← تنزل لـ Q2 (متبقي 20−4−8 = 8).

 • P1 في Q2 (FCFS) من 15 لـ 23.

 Gantt: P1(Q0) 0-4 | P1(Q1) 4-5 | P2(Q0) 5-8 | P1(Q1) 8-15 | P1(Q2) 15-23.

 WT: P1 = 23−0−20 = 3. P2 = 8−5−3 = 0.

 كلمات مفتاحية: start at Q0 – demote after full quantum – preempted keeps queue and remaining quantum – lower queue only if upper is empty', NULL, 8),
('essay', 'Q9. Choose the most suitable scheduling approach for each system and justify: (a) a smartphone UI, (b) an overnight payroll batch, (c) an embedded real-time controller with fixed task classes. Then mention two situations where an algorithm degenerates into FCFS.', NULL, '• (a) Smartphone UI: Preemptive Round Robin أو MLFQ، لأن المهم Response time، وMLFQ بتفضّل العمليات التفاعلية القصيرة.

 • (b) Payroll batch: FCFS أو SJF (non-preemptive)، لأن المهم الـ throughput وقلة الـ overhead ومفيش تفاعل.

 • (c) Embedded real-time: MLQ (أو priority ثابتة) لأن العمليات مصنّفة وطوابيرها ثابتة، والأهم تنبؤ بالتوقيت.

 التحول لـ FCFS: (1) Round Robin لما q → ∞. (2) Priority لما الأولوية = وقت الوصول.

 كلمات مفتاحية: response vs throughput – MLFQ – MLQ fixed assignment – degenerate to FCFS', NULL, 9)
) AS v(kind, question, options, answer, explanation, sort_order)
WHERE quiz.subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND quiz.lesson_id = (SELECT id FROM public.lessons WHERE subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND number = 6);

-- Lesson 7 — Process Synchronization
DELETE FROM public.quizzes WHERE subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND lesson_id = (SELECT id FROM public.lessons WHERE subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND number = 7);
INSERT INTO public.quizzes (subject_id, lesson_id, covers_lessons, title, author, source_url, attribution)
SELECT s.id, l.id, '{7}'::int[], 'OS — L7: Process Synchronization', 'Dr. Ali Ahmed', 'https://ali-aahmed.github.io/OperatingSystemsLab/', 'الأسئلة من موقع دكتور المادة علي أحمد — مستخدمة بإذنه.'
FROM public.grade_subjects AS s
JOIN public.lessons AS l ON l.subject_id = s.id AND l.number = 7
WHERE s.slug = 'operating-systems-it303';

INSERT INTO public.quiz_questions (quiz_id, kind, question, options, answer, explanation, sort_order)
SELECT quiz.id, v.kind, v.question, v.options::jsonb, v.answer, v.explanation, v.sort_order
FROM public.quizzes AS quiz
CROSS JOIN (VALUES
('mcq', 'What is a race condition?', '["Several processes access and change the same data concurrently and the result depends on the order of access","A process that runs faster than all others","Two processes waiting for each other forever","A scheduling algorithm that favors short jobs"]', 'Several processes access and change the same data concurrently and the result depends on the order of access', 'Race condition = وصول متزامن لبيانات مشتركة والنتيجة بتتحدد بالترتيب. (الانتظار المتبادل للأبد ده Deadlock).', 1),
('mcq', 'Which of these is NOT one of the three key elements of a race condition?', '["A very large amount of memory","Shared data","Concurrent access","The order of execution affects the result"]', 'A very large amount of memory', 'العناصر التلاتة: shared data + concurrent access + الترتيب بيغيّر النتيجة. حجم الذاكرة ملوش علاقة.', 2),
('mcq', 'Why is count++ NOT atomic?', '["It is made of three steps: load, add, store","It is a single hardware instruction","It only works on integers","It needs the kernel mode bit"]', 'It is made of three steps: load, add, store', 'count++ = LOAD ثم ADD ثم STORE. الخطوات دي ممكن تتداخل مع خطوات count-- فيضيع تحديث.', 3),
('mcq', 'In the lecture timeline, count starts at 5, then the Producer and Consumer interleave as shown. What is the final value of count?', '["4","5","6","0"]', '4', 'المنتج كتب 6 وبعده المستهلك كتب 4 (من reg2 اللي قراها قبل كده) ← النتيجة 4 بدل 5.', 4),
('mcq', 'What is a critical section?', '["Code that accesses shared data","The most important function in a program","Memory reserved for the kernel","A section that must run in kernel mode"]', 'Code that accesses shared data', 'الـ Critical section هي الكود اللي بيلمس بيانات مشتركة ولازم يتحمى.', 5),
('mcq', 'What is the correct order of the sections in the general structure of a process?', '["Entry, critical, exit, remainder","Critical, entry, remainder, exit","Remainder, critical, entry, exit","Entry, remainder, critical, exit"]', 'Entry, critical, exit, remainder', 'الترتيب: Entry ← Critical ← Exit ← Remainder (وبعدين الدورة تتكرر).', 6),
('mcq', 'Which set contains the three requirements for a valid critical-section solution?', '["Mutual exclusion, progress, bounded waiting","Mutual exclusion, hold and wait, circular wait","Atomicity, speed, fairness","Progress, preemption, aging"]', 'Mutual exclusion, progress, bounded waiting', 'الشروط التلاتة: Mutual Exclusion, Progress, Bounded Waiting. (Hold and wait وcircular wait من شروط الـ Deadlock).', 7),
('mcq', 'What does the bounded waiting requirement guarantee?', '["A limit on how many times others can enter before a waiting process gets in","That the critical section is always free","That only one process exists","That no process is ever blocked"]', 'A limit on how many times others can enter before a waiting process gets in', 'Bounded waiting = في حد أقصى لعدد مرات دخول الآخرين قبل دورك، يعني مفيش Starvation.', 8),
('mcq', 'What does acquire() do in a mutex lock?', '["Waits if the lock is not available, then takes it","Releases the lock","Creates a new process","Increments a counting semaphore"]', 'Waits if the lock is not available, then takes it', 'acquire() بتستنى لو القفل مش متاح وبعدين بتمسكه. release() هي اللي بتحرّره.', 9),
('mcq', 'Why must acquire() and release() themselves be atomic?', '["Otherwise two threads may pass the while loop together and both enter","To make the lock faster","To avoid using memory","Because they are system calls"]', 'Otherwise two threads may pass the while loop together and both enter', 'لو الاتنين عدّوا الـ while (!available) مع بعض قبل ما حد يكتب available = false هيدخلوا الاتنين.', 10),
('mcq', 'A spinlock is a mutex that:', '["Busy-waits instead of giving up the CPU","Blocks the thread and switches context","Counts up to N","Only works on single-core CPUs"]', 'Busy-waits instead of giving up the CPU', 'الـ Spinlock بيلف في مكانه (busy waiting) بدل ما يسيب الـ CPU.', 11),
('mcq', 'According to the rule of thumb in the lecture, a spinlock is appropriate if the lock is held for less than:', '["Two context switches","One second","One page fault","The time quantum of the scheduler"]', 'Two context switches', 'لو القفل هيتمسك أقل من وقت context switchين، اللف أرخص من التبديل.', 12),
('mcq', 'In a semaphore, wait() is also called:', '["P","V","S","Q"]', 'P', 'wait = P (تنقيص أو استنى)، وsignal = V (زوّد وصحّي مستني).', 13),
('mcq', 'To use a binary semaphore for mutual exclusion, its initial value should be:', '["1","0","2","-1"]', '1', 'القيمة 1 = القفل متاح. أول wait بتخلّيها 0 وتدخل، والتانية بتتبلوك.', 14),
('mcq', 'To force statement S1 (in P1) to run before S2 (in P2) using a semaphore, its initial value should be:', '["0","1","2","The number of processes"]', '0', 'بنبدأ بـ 0 عشان P2 لما تعمل wait() تتبلوك لحد ما P1 تعمل signal() بعد S1.', 15),
('mcq', 'A counting semaphore is best suited to control:', '["A pool of identical resources, such as 5 printers","A single lock","The order of two statements only","A race-free counter"]', 'A pool of identical resources, such as 5 printers', 'بنبدأه بعدد الموارد المتاحة (مثلاً 5 طابعات). كل wait بتاخد واحدة وكل signal بترجّع واحدة.', 16),
('mcq', 'Which feature does a binary semaphore have that a basic mutex lock does not?', '["It can be used for ordering/synchronization, not only mutual exclusion","It never blocks","It cannot be misused","It is always faster"]', 'It can be used for ordering/synchronization, not only mutual exclusion', 'الـ semaphore بيدعم الـ ordering (زي مثال S1 قبل S2) وبيدعم blocking مع queue.', 17),
('mcq', 'What is a contended lock?', '["A lock that a thread has to wait for because another thread holds it","A lock that is free","A lock used by one thread only","A lock stored on disk"]', 'A lock that a thread has to wait for because another thread holds it', 'Contended = في thread اتحجزت عشان غيرها ماسك القفل. Uncontended = متاح فوراً.', 18),
('mcq', 'Two threads each execute balance = balance + 100 with no synchronization, starting from balance = 0. What results are possible?', '["100 or 200","Only 200","Only 100","The program always crashes"]', '100 or 200', 'لو الاتنين قروا 0 قبل ما حد يكتب هيكتبوا 100 (تحديث ضايع). لو اتنفّذوا بالتتابع هتبقى 200.', 19),
('mcq', 'Several threads only READ a shared table and none of them writes. Is there a race condition?', '["No, read-only access is safe","Yes, always","Yes, but only on multicore","Only if the table is big"]', 'No, read-only access is safe', 'مش كل وصول متزامن Race. المشكلة بتحصل لما واحد على الأقل بيكتب والباقي بيقرا أو بيكتب.', 20),
('mcq', 'A process sitting in its remainder section prevents other processes from entering a free critical section. Which requirement is violated?', '["Progress","Bounded waiting","Mutual exclusion","Atomicity"]', 'Progress', 'العملية اللي في الـ remainder section مينفعش تمنع غيرها يدخل الـ C.S. الفاضي. ده شرط الـ Progress.', 21),
('mcq', 'A semaphore is initialized to 0 and P2 calls wait() before P1 calls signal(). What happens?', '["P2 blocks until P1 signals","P2 runs immediately","The semaphore becomes -1 and P2 crashes","P1 is terminated"]', 'P2 blocks until P1 signals', 'S=0 يعني wait بتتبلوك. لما P1 تعمل signal() بتصحّي P2. ده بالظبط الـ ordering.', 22),
('mcq', 'A critical section takes only a few CPU cycles on a multicore machine with low contention. The best lock choice is:', '["A spinlock","A blocking mutex with a context switch","A counting semaphore with value 10","No lock at all"]', 'A spinlock', 'القفل قصير جداً ← اللف أرخص من context switch. وده بالظبط اللي اتقال: spinlocks مع low contention وcritical sections قصيرة.', 23),
('mcq', 'Why is a spinlock a poor choice when the critical section is long?', '["Waiting threads burn CPU cycles while spinning","It cannot protect long code","It causes a compile error","It deletes the shared data"]', 'Waiting threads burn CPU cycles while spinning', 'كل thread منتظرة بتحرق CPU من غير شغل مفيد. في الانتظار الطويل الأفضل blocking.', 24),
('mcq', 'A thread acquires a mutex but forgets to release it. What is the likely effect?', '["Other threads that need the lock wait forever","Nothing, the OS releases it automatically after one second","The lock becomes a semaphore","Mutual exclusion is violated"]', 'Other threads that need the lock wait forever', 'القفل فضل متمسك فكل اللي بيطلبوه هيستنوا للأبد. ولهذا بنستخدم try/finally أو lock اللي بيحرّر أوتوماتيك.', 25),
('mcq', 'A semaphore meant to act as a mutex is mistakenly initialized to 2. What goes wrong?', '["Two processes can enter the critical section together, so mutual exclusion is lost","Nobody can ever enter","The order of statements is reversed","It becomes a spinlock"]', 'Two processes can enter the critical section together, so mutual exclusion is lost', 'القيمة 2 معناها wait تعدّي مرتين قبل ما تتبلوك، فاتنين جوه الـ C.S. في نفس الوقت. للـ mutex لازم 1.', 26),
('mcq', 'The ordering semaphore (S1 must run before S2) is mistakenly initialized to 1 instead of 0. What can happen?', '["P2 may pass wait() and run S2 before P1 runs S1","P1 blocks forever","The semaphore deadlocks immediately","Nothing, it works the same"]', 'P2 may pass wait() and run S2 before P1 runs S1', 'مع القيمة 1 أول wait() بتعدّي من غير ما تستنى signal() ← S2 ممكن تتنفّذ قبل S1.', 27),
('mcq', 'Why is the whole read-modify-write of count++ placed inside the critical section instead of only the final store?', '["Another thread can read the old value between the load and the store, causing a lost update","Because the load is slower than the store","Because stores are not allowed outside locks","Because registers are shared"]', 'Another thread can read the old value between the load and the store, causing a lost update', 'المشكلة بتبدأ لما حد يقرا القيمة القديمة قبل ما التانية تكتب. لازم الـ load والـ add والـ store يبقوا كتلة واحدة.', 28),
('essay', 'Q1. Define a race condition and name its three key elements. Using the Producer–Consumer example (count = 5), show step by step how count can end up as 4. Is every concurrent access a race condition?', NULL, 'Race condition: عدة عمليات بتوصل لنفس البيانات ومعدلاها في نفس الوقت، والنتيجة بتتوقف على ترتيب الوصول (الأسرع بيكسب).

 العناصر: Shared data، Concurrent access، وترتيب التنفيذ بيغيّر النتيجة.

 التتبع: count++ = LOAD/ADD/STORE وcount-- = LOAD/SUB/STORE.

 • T0: Producer reg1 = 5. T1: reg1 = 6.
• T2: Consumer reg2 = 5 (لسه 5!). T3: reg2 = 4.
• T4: Producer يكتب count = 6. T5: Consumer يكتب count = 4 ❌ والصح 5.

 مش كل وصول متزامن Race: لو كل الـ threads بتقرا بس (read-only) مفيش مشكلة. المشكلة لو واحد على الأقل بيكتب.

 كلمات مفتاحية: shared data – concurrent – order – load/add/store – lost update – read-only is safe', NULL, 1),
('essay', 'Q2. Describe the critical-section problem and its general structure. State the three requirements of a valid solution and give an example of a solution that violates each one.', NULL, 'المشكلة: الكود اللي بيلمس بيانات مشتركة (critical section) لازم عملية واحدة بس تنفّذه في المرة. الهيكل: Entry ← Critical ← Exit ← Remainder.

 الشرط | المعنى | مثال انتهاك

 Mutual Exclusion | واحدة بس جوه الـ C.S. | قفل بيسمح بدخول اتنين (semaphore بقيمة 2)

 Progress | الـ C.S. فاضي ← قرار من غير تأجيل، وعملية في remainder متمنعش غيرها | عملية في الـ remainder section ماسكة الدور وبتمنع غيرها

 Bounded Waiting | حد أقصى لعدد مرات تخطّي العملية المنتظرة | عملية بتدخل 1000 مرة وغيرها مستني للأبد

 كلمات مفتاحية: entry/critical/exit/remainder – mutual exclusion – progress – bounded waiting', NULL, 2),
('essay', 'Q3. (Problem) count = 10. The Producer runs count++ and the Consumer runs count-- (each is load, modify, store). List all possible final values of count and give an interleaving that produces each one.', NULL, 'الاحتمالات: 10 أو 9 أو 11.

 • 10 (صح): التتابع الكامل: Producer كله ثم Consumer كله (أو العكس).

 • 9: P: load(10), add(11) ← C: load(10), sub(9) ← P: store(11) ← C: store(9). الـ Consumer بيكتب آخر حاجة فتضيع زيادة الـ Producer.

 • 11: نفس التداخل لكن Producer بيكتب آخر حاجة: ... C: store(9) ← P: store(11).

 الصح لازم يبقى 10 (زوّدنا وقلّلنا واحد). النتايج 9 و11 دليل على lost update.

 كلمات مفتاحية: interleaving – last writer wins – lost update – 9, 10, 11', NULL, 3),
('essay', 'Q4. Explain mutex locks: what are acquire() and release(), why must they be atomic, and what is a spinlock? When is a spinlock appropriate and when is it not? What is lock contention?', NULL, 'Mutex: قفل بيمسكه process واحدة. acquire() تستنى لو القفل مش متاح وبعدين تمسكه، release() تحرّره.

 acquire() { while (!available) ; available = false; }
release() { available = true; }
 ليه Atomic؟ لو اتنين عدّوا الـ while مع بعض قبل available = false هيدخلوا الاتنين فبيضيع الـ mutual exclusion.

 Spinlock: mutex بـ busy waiting. مناسب لو القفل هيتمسك أقل من context switchين (critical sections قصيرة، multicore، low contention). مش مناسب للانتظار الطويل لأنه بيحرق CPU.

 Contention: contended = thread بتتحجز لأن غيرها ماسك القفل. High contention بيوطّي الأداء.

 كلمات مفتاحية: acquire/release – atomic – busy wait – two context switches – contention', NULL, 4),
('essay', 'Q5. Define a semaphore and write the code of wait() and signal(). Compare binary and counting semaphores. If a pool has 5 printers and 6 processes request one each, what happens?', NULL, 'Semaphore: متغير integer بيتلمس بس بعمليتين atomic.

 wait(S) { while (S <= 0) ; S--; }
signal(S) { S++; }
 Binary | Counting

 0 أو 1
مكافئ للـ mutex
mutual exclusion بسيط | أي integer
بيتحكم في موارد متعددة
بنبدأه بعدد الموارد

 طابعات: نبدأ S = 5. أول 5 عمليات بتعمل wait فيدخلوا (S=0). السادسة بتتبلوك. لما حد يخلّص ويعمل signal، السادسة بتتصحّى وتاخد الطابعة.

 كلمات مفتاحية: wait=P – signal=V – atomic – binary vs counting – pool of resources', NULL, 5),
('essay', 'Q6. (Problem) Use semaphores to: (a) guarantee that S1 in P1 runs before S2 in P2, and (b) protect a shared counter used by two threads. Give the initial value and the code, and explain what happens if P2 starts first in (a).', NULL, '(a) الترتيب: semaphore synch قيمته الابتدائية 0.

 // P1: // P2:
S1(); synch.Wait();
synch.Release(); S2();
 لو P2 بدأت الأول: Wait() تلاقي S=0 فتتبلوك. لما P1 تخلّص S1 وتعمل Release() بتصحّيها وتنفّذ S2. من غير busy waiting.

 (b) الحماية: semaphore mutex قيمته 1.

 mutex.Wait();
try { counter++; }
finally { mutex.Release(); }
 أول thread تعمل Wait تخلّي القيمة 0 وتدخل. التانية تتبلوك لحد ما الأولى تعمل Release.

 كلمات مفتاحية: init 0 for ordering – init 1 for mutual exclusion – try/finally – blocking', NULL, 6),
('essay', 'Q7. Compare mutex locks (spinlocks) and binary semaphores in terms of values, busy waiting, blocking, synchronization power and complexity. Then compare busy waiting with blocking.', NULL, 'الجانب | Mutex (Spinlock) | Binary Semaphore

 القيم | Boolean | Integer 0/1

 Busy waiting | آه (عادةً) | اختياري

 Blocking | لأ (الأساسي) | آه (مع queue)

 القدرة | Mutual exclusion بس | Mutual exclusion + Ordering

 التعقيد | بسيط | أكثر مرونة

 Busy waiting: مفيش context switch لكن بيحرق CPU. Blocking: بيوفّر الـ CPU لكن بيدفع تكلفة context switch. الأول للانتظار القصير والتاني للطويل.

 كلمات مفتاحية: Boolean vs integer – busy wait vs block – ordering – flexibility', NULL, 7),
('essay', 'Q8. (Scenario) Two threads concurrently execute deposit and withdraw operations on the same bank balance. Identify the critical section, explain the possible error, and propose two fixes. Which requirements does your lock-based fix satisfy?', NULL, 'الـ Critical section: الكود اللي بيقرا الرصيد ويعدّله ويكتبه (balance = balance ± x).

 الخطأ: لو الاتنين قروا نفس الرصيد قبل ما حد يكتب، واحد من التحديثين بيضيع (race condition).

 الحل ١: lock (_lock) { balance += x; } أو mutex/binary semaphore بقيمة 1 حوالين الـ read-modify-write كله.

 الحل ٢: عملية atomic زي Interlocked.Add (أو Increment للعداد).

 الشروط: Mutual exclusion متحقق لأن واحد بس جوه الـ C.S. Progress متحقق لو خارج الـ C.S. محدّش بيمنع. Bounded waiting بيعتمد على عدالة الـ lock.

 كلمات مفتاحية: critical section – read-modify-write – lock – Interlocked – mutual exclusion', NULL, 8)
) AS v(kind, question, options, answer, explanation, sort_order)
WHERE quiz.subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND quiz.lesson_id = (SELECT id FROM public.lessons WHERE subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND number = 7);

-- Lesson 8 — Deadlocks
DELETE FROM public.quizzes WHERE subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND lesson_id = (SELECT id FROM public.lessons WHERE subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND number = 8);
INSERT INTO public.quizzes (subject_id, lesson_id, covers_lessons, title, author, source_url, attribution)
SELECT s.id, l.id, '{8}'::int[], 'OS — L8: Deadlocks', 'Dr. Ali Ahmed', 'https://ali-aahmed.github.io/OperatingSystemsLab/', 'الأسئلة من موقع دكتور المادة علي أحمد — مستخدمة بإذنه.'
FROM public.grade_subjects AS s
JOIN public.lessons AS l ON l.subject_id = s.id AND l.number = 8
WHERE s.slug = 'operating-systems-it303';

INSERT INTO public.quiz_questions (quiz_id, kind, question, options, answer, explanation, sort_order)
SELECT quiz.id, v.kind, v.question, v.options::jsonb, v.answer, v.explanation, v.sort_order
FROM public.quizzes AS quiz
CROSS JOIN (VALUES
('mcq', 'Which definition describes a deadlock?', '["Every process in a set waits for an event that only another process in the set can cause","One process is never given the CPU","Two processes write to the same variable","A process uses more memory than available"]', 'Every process in a set waits for an event that only another process in the set can cause', 'Deadlock = كل عملية في المجموعة مستنية حدث لا يقدر يعمله غير عملية تانية في المجموعة نفسها، فمحدّش يتحرك.', 1),
('mcq', 'In which order does a process use a resource?', '["Request, use, release","Use, request, release","Release, request, use","Request, release, use"]', 'Request, use, release', 'الترتيب: Request ← Use ← Release.', 2),
('mcq', 'Which set lists the four necessary (Coffman) conditions for deadlock?', '["Mutual exclusion, hold and wait, no preemption, circular wait","Mutual exclusion, progress, bounded waiting, aging","Hold and wait, starvation, preemption, safe state","Circular wait, convoy, aging, atomicity"]', 'Mutual exclusion, hold and wait, no preemption, circular wait', 'شروط Coffman الأربعة: Mutual Exclusion, Hold and Wait, No Preemption, Circular Wait.', 3),
('mcq', 'What does the Hold and Wait condition mean?', '["A process holds a resource while waiting for additional resources held by others","A process waits without holding anything","A resource is shared by everybody","The OS takes resources away"]', 'A process holds a resource while waiting for additional resources held by others', 'ماسكة مورد وطالبة تاني ماسكه غيرها. لو طلبت وهي مش ماسكة حاجة مفيش hold and wait.', 4),
('mcq', 'What does the No Preemption condition mean?', '["A resource can be released only voluntarily by the process holding it, after it finishes its task","A resource can be taken back at any time","Processes cannot be created","Only the kernel can hold resources"]', 'A resource can be released only voluntarily by the process holding it, after it finishes its task', 'المورد مبيتحرّرش غير بإرادة اللي ماسكه بعد ما يخلص شغله.', 5),
('mcq', 'In a resource-allocation graph, an edge from process Pi to resource Rj represents:', '["A request: Pi is waiting for an instance of Rj","An assignment: Pi holds Rj","A release of Rj","A cycle"]', 'A request: Pi is waiting for an instance of Rj', 'Pi ← Rj = request. وRj ← Pi = assignment (Pi ماسكة instance).', 6),
('mcq', 'If a resource-allocation graph contains NO cycle, then:', '["There is no deadlock","There is certainly a deadlock","A deadlock is possible","The system is unsafe"]', 'There is no deadlock', 'مفيش cycle ← مفيش deadlock (حتى لو الموارد متعددة).', 7),
('mcq', 'A cycle exists in a graph where every resource has exactly one instance. The result is:', '["Deadlock for sure","No deadlock","Maybe a deadlock","Starvation only"]', 'Deadlock for sure', 'مع instance واحد لكل مورد، الـ cycle معناه deadlock أكيد.', 8),
('mcq', 'A cycle exists but some resources have several instances. The system:', '["May or may not be deadlocked; more analysis is needed","Is surely deadlocked","Is surely safe","Is surely starving"]', 'May or may not be deadlocked; more analysis is needed', 'الـ cycle شرط لازم لكن مش كافي مع الـ instances المتعددة.', 9),
('mcq', 'Which one is NOT one of the four approaches to handle deadlocks in the lecture?', '["Context switching","Prevention","Avoidance","Detection and recovery"]', 'Context switching', 'الطرق: Prevention, Avoidance, Detection & Recovery، وIgnore (ostrich). الـ context switching ملوش علاقة.', 10),
('mcq', 'Which approach do most general-purpose operating systems use for deadlocks?', '["Ignore it (ostrich)","Prevention of mutual exclusion","Always rollback","Banker-style detection every second"]', 'Ignore it (ostrich)', 'أغلب الأنظمة العامة بتتجاهل المشكلة، فالمبرمج هو اللي لازم ينتبه (مثلاً lock ordering).', 11),
('mcq', 'Requiring every process to request all its resources before it begins execution breaks which condition?', '["Hold and Wait","Mutual Exclusion","No Preemption","Circular Wait"]', 'Hold and Wait', 'لو أخدت كل حاجة مرة واحدة، مبتبقاش ماسكة حاجة وطالبة غيرها ← Hold and Wait اتكسر.', 12),
('mcq', 'Imposing a total order on resource types and requesting them in increasing order breaks which condition?', '["Circular Wait","Hold and Wait","Mutual Exclusion","No Preemption"]', 'Circular Wait', 'الترتيب بيمنع تكوّن دايرة انتظار ← Circular Wait.', 13),
('mcq', 'Which two methods does the lecture list for recovering from a deadlock?', '["Process termination and resource preemption","Aging and priority inversion","Spinlocks and semaphores","Paging and swapping"]', 'Process termination and resource preemption', 'Recovery: إنهاء عمليات (Process Termination) أو سحب موارد (Resource Preemption).', 14),
('mcq', 'Which is NOT one of the three issues that must be addressed in resource preemption?', '["Dispatch latency","Selecting a victim","Rollback","Starvation"]', 'Dispatch latency', 'المشاكل التلاتة: Selecting a victim، Rollback، Starvation.', 15),
('mcq', 'In the traffic-jam analogy, how is the deadlock resolved?', '["One car backs up (preempt resources and roll back)","All cars drive forward at once","The road is widened","The cars swap drivers"]', 'One car backs up (preempt resources and roll back)', 'رجوع عربية لورا = preemption + rollback. وممكن عربيات كتير ترجع، وممكن Starvation.', 16),
('mcq', 'Why can mutual exclusion NOT be broken for a printer?', '["A printer is non-sharable; two jobs interleaved would be garbage","Printers are consumable resources","Printers are always preemptable","Printers have many instances"]', 'A printer is non-sharable; two jobs interleaved would be garbage', 'الـ printer non-sharable. الموارد Sharable بس (زي ملفات read-only) هي اللي ينفع تتشارك.', 17),
('mcq', 'What are the drawbacks of breaking Hold and Wait by requesting all resources up front?', '["Low resource utilization and possible starvation","It needs more RAM only","It breaks mutual exclusion","It increases context switches only"]', 'Low resource utilization and possible starvation', 'بتمسك موارد من أول لحظة حتى لو هتحتاجها متأخر ← استغلال ضعيف، والعملية اللي محتاجة كتير ممكن متلاقيش كلهم مع بعض ← starvation.', 18),
('mcq', 'Resource order: tape drive = 1, disk drive = 5, printer = 12. Which request sequence violates the ordering rule?', '["Disk, then tape","Tape, then disk","Tape, then printer","Disk, then printer"]', 'Disk, then tape', 'القاعدة: ترتيب تصاعدي. الـ disk (5) قبل الـ tape (1) ينزل في الرقم ← ممنوع.', 19),
('mcq', 'What is the difference between deadlock and starvation?', '["In deadlock the whole set is stuck for good; in starvation one process is delayed indefinitely","They are the same thing","Starvation needs a cycle, deadlock does not","Deadlock only affects the CPU"]', 'In deadlock the whole set is stuck for good; in starvation one process is delayed indefinitely', 'Deadlock: المجموعة كلها واقفة للأبد. Starvation: عملية واحدة (أو أكتر) بتتأجل باستمرار والباقي شغال.', 20),
('mcq', 'Does an unsafe state mean that a deadlock has already occurred?', '["No, it means a deadlock is possible but not certain","Yes, always","Only with one instance per resource","Only in distributed systems"]', 'No, it means a deadlock is possible but not certain', 'Unsafe ≠ Deadlock. الـ unsafe معناها ممكن يحصل، مش أكيد حصل.', 21),
('mcq', 'A process whose request is denied releases all the resources it holds and restarts later when it can get everything. Which Coffman condition is broken?', '["No Preemption","Mutual Exclusion","Hold and Wait","Circular Wait"]', 'No Preemption', 'بنسحب الموارد منها بإرادتها (أو بالقوة) ← بنكسر No Preemption. والتطبيق عملي بس للموارد اللي حالتها تتحفظ.', 22),
('mcq', 'Thread T1 runs lock(A) then lock(B). Thread T2 runs lock(B) then lock(A). What can happen?', '["Deadlock if each gets its first lock before the other gets its second","Deadlock never happens","Mutual exclusion is broken","Only starvation"]', 'Deadlock if each gets its first lock before the other gets its second', 'T1 ماسكة A وطالبة B، وT2 ماسكة B وطالبة A ← Circular wait ← Deadlock. الحل: الاتنين ياخدوا A قبل B.', 23),
('mcq', 'Why should the number of rollbacks be included in the cost when choosing a victim?', '["To avoid always choosing the same process, which would starve","To make rollbacks faster","To avoid using preemption","To break mutual exclusion"]', 'To avoid always choosing the same process, which would starve', 'لو الضحية دايماً نفس العملية، هتتجوّع. زيادة عدد الـ rollbacks في التكلفة بتخلّي الاختيار يتوزّع.', 24),
('mcq', 'A system has 3 processes. Each needs 2 instances of the same resource type before it can finish, and the system has exactly 3 instances in total. Can a deadlock occur?', '["Yes: each process may hold one instance and wait for a second","No: 3 instances are enough for everyone","Only if there are more than 3 processes","Only if the resource is sharable"]', 'Yes: each process may hold one instance and wait for a second', 'لو كل process خدت instance واحدة (3 كلهم) مفيش حاجة فاضية ← كل واحدة مستنية التانية ← Deadlock. محتاجين 4 على الأقل (n(m−1)+1 = 3×1+1).', 25),
('mcq', 'The same 3 processes (each needs 2 instances) but now the system has 4 instances. Can a deadlock occur?', '["No: at least one process can always get its second instance and finish","Yes, with the same argument","Yes, if one process asks first","Only with preemption"]', 'No: at least one process can always get its second instance and finish', 'أسوأ توزيع: 1 و1 و1 وفاضل 1، فواحدة هتاخده وتكمّل وتحرّر 2 فيكمّلوا التانيين. مفيش deadlock.', 26),
('mcq', 'In a graph, R1 has 2 instances held by P2 and P3, and R2 has 2 instances held by P1 and P4. P1 requests R1 and P3 requests R2. Why is there no deadlock although there is a cycle?', '["P2 and P4 are not waiting; they will finish and release instances","Because cycles never matter","Because P1 and P3 will be terminated","Because R1 and R2 are sharable"]', 'P2 and P4 are not waiting; they will finish and release instances', 'P2 وP4 مش في أي طلب، هيخلّصوا ويحرّروا الـ instances، فـ P1 وP3 هياخدوا اللي محتاجينه والـ cycle بيتفكّ.', 27),
('mcq', 'A system in which all resources are sharable (no resource requires exclusive use) can never suffer from resource deadlock because:', '["Mutual exclusion, a necessary condition, never holds","Circular wait always holds","Preemption is always possible","Processes never wait"]', 'Mutual exclusion, a necessary condition, never holds', 'الـ Deadlock محتاج الأربع شروط مع بعض. لو الـ Mutual Exclusion مش موجود، شرط واحد اتكسر ← مفيش deadlock.', 28),
('mcq', 'For consumable resources (messages, signals), when can a deadlock occur according to the lecture?', '["If receive_message() is blocking and each process waits for a message from another","Never","Only if the buffer is large","Only for reusable resources"]', 'If receive_message() is blocking and each process waits for a message from another', 'لو كل process بتعمل receive_message() بتتبلوك وبتستنى رسالة من اللي تانية ← كلهم واقفين.', 29),
('essay', 'Q1. Define deadlock and explain the system model (resource types, instances, request–use–release). State the four necessary conditions with a short example. How is deadlock different from starvation?', NULL, 'Deadlock: كل process في مجموعة مستنية حدث لا يقدر يسببه إلا process تانية في نفس المجموعة، فمحدّش يكمل.

 System model: موارد محدودة R1…Rm، كل نوع Ri له Wi instances. الـ process بتطلب (Request) وتستخدم (Use) وتحرّر (Release).

 الشرط | المعنى

 Mutual Exclusion | مورد لواحدة بس في المرة

 Hold and Wait | ماسكة مورد وبتستنى تاني

 No Preemption | المورد مبيتسحبش بالقوة

 Circular Wait | دايرة انتظار

 مثال: P1 ماسكة الطابعة وطالبة الـ scanner، وP2 ماسكة الـ scanner وطالبة الطابعة. الأربع شروط متحققين.

 الفرق عن Starvation: في Deadlock المجموعة كلها واقفة للأبد. في Starvation عملية (أو أكتر) بتتأجل كتير والباقي شغال.

 كلمات مفتاحية: waiting for event from the set – request/use/release – four conditions – starvation', NULL, 1),
('essay', 'Q2. Explain the notation of a resource-allocation graph. Describe how to decide whether a graph shows a deadlock in three cases: no cycle, cycle with single-instance resources, and cycle with multi-instance resources. Why is a cycle necessary but not sufficient?', NULL, 'الرسم: دواير = processes، مربعات = resource types (كل نقطة instance). سهم Pi ← Rj = request. سهم Rj ← Pi = assignment.

 الحالة | النتيجة

 مفيش cycle | مفيش deadlock

 cycle + كل مورد instance واحد | deadlock أكيد

 cycle + instances متعددة | ممكن، ومحتاج تحليل

 ليه مش كافي؟ لو عملية خارج الـ cycle ماسكة instance وهتخلّص وتحرّرها، العملية اللي في الـ cycle تاخدها والـ cycle يتفك. (مثال: R1 وR2 بـ instancesين، P2 وP4 مش مستنيين).

 كلمات مفتاحية: request edge – assignment edge – cycle – single vs multiple instances – necessary not sufficient', NULL, 2),
('essay', 'Q3. (Problem) Resource-Allocation Graph (1): R1 has 4 instances (two assigned: one to P1 and one to P2). R2 has 1 instance assigned to P3. R3 has 2 instances, both assigned to P2. Requests: P2 requests R2, P3 requests R3. Describe the graph, find any cycle, and decide if there is a deadlock.', NULL, 'وصف: P1 ماسكة R1 (ومش بتطلب حاجة). P2 ماسكة R1 والاتنين instances بتوع R3، وطالبة R2. P3 ماسكة R2 وطالبة R3.

 Cycle: نعم: P2 ← R2 ← P3 ← R3 ← P2.

 Deadlock؟ نعم (P2 وP3): R2 له instance واحد ماسكه P3. وR3 له instancesين الاتنين ماسكهم P2 فمفيش حاجة فاضية تدّيها لـ P3. P2 مستنية P3 وP3 مستنية P2، ومحدّش خارج الـ cycle هيحرّر حاجة محتاجينها (P1 بتخلّص وبتحرّر R1 بس ده مش المورد المطلوب).

 ملحوظة: لو كان في instance فاضي من R3 كان P3 هتاخده وتخلّص، ولا يحصل deadlock.

 كلمات مفتاحية: cycle P2-R2-P3-R3 – single-instance R2 – all R3 instances held in the cycle', NULL, 3),
('essay', 'Q4. (Problem) Resource-Allocation Graph (2): P1 requests R1. R1 (1 instance) is held by P2. P2 requests R2. R2 (1 instance) is held by P3. P3 requests R3, which has 3 instances, all free. R4 has 2 instances held by P1 and P2. Is there a cycle? Is there a deadlock? Show the order in which the processes can finish.', NULL, 'Cycle: لأ. السلسلة P1 ← R1 ← P2 ← R2 ← P3 ← R3 بتنتهي عند R3 (مفيش رجوع).

 Deadlock: لأ. P3 طلبت R3 وفيه instances فاضية ← تتنفّذ وتخلّص وتحرّر R2. بعدها P2 تاخد R2 وتخلّص وتحرّر R1. بعدها P1 تاخد R1 وتخلّص.

 ترتيب الإنهاء: P3 ← P2 ← P1.

 كلمات مفتاحية: no cycle – free instances – chain resolves from the end', NULL, 4),
('essay', 'Q5. For each Coffman condition, explain how it can be prevented and the drawback. Which one is the most practical to break, and why?', NULL, 'الشرط | طريقة الكسر | العيب

 Mutual Exclusion | موارد Sharable (read-only files) | مستحيل للـ printers والـ locks

 Hold and Wait | اطلب كل الموارد قبل البدء أو متطلبش وإنت ماسك حاجة | استغلال ضعيف + starvation

 No Preemption | لو الطلب اترفض حرّر كل اللي ماسكه وابدأ تاني | للموارد اللي حالتها تتحفظ بس (CPU, memory)

 Circular Wait | ترتيب كلي للموارد وطلبها تصاعدياً (tape=1, disk=5, printer=12) | المبرمجين لازم يلتزموا

 الأكتر عملية: Circular Wait (lock ordering) لأنه مفيهوش تكلفة تشغيل، وبيتطبق في الكود بس.

 كلمات مفتاحية: break one condition – sharable – all at once – release on denial – total ordering', NULL, 5),
('essay', 'Q6. (Code problem) Thread T1 executes lock(A); lock(B); work; and thread T2 executes lock(B); lock(A); work. Show an interleaving that deadlocks, explain which Coffman conditions hold, then fix the code and explain why the fix works.', NULL, 'تداخل الـ Deadlock:

 • T1: lock(A) ✅
• T2: lock(B) ✅
• T1: lock(B) ← بتستنى T2
• T2: lock(A) ← بتستنى T1

 الشروط: Mutual exclusion (القفل لواحد)، Hold and wait (كل واحدة ماسكة قفل وطالبة تاني)، No preemption (القفل بيتحرّر بإرادة صاحبه)، Circular wait (T1 ← T2 ← T1).

 الحل: lock ordering:

 // الاتنين:
lock (A) {
 lock (B) { /* work */ }
}
 ليه ينجح؟ اللي مستنية A مش ماسكة أي حاجة، فمفيش دايرة تتكوّن (Circular wait اتكسر).

 كلمات مفتاحية: opposite order – circular wait – same global order – waiting thread holds nothing', NULL, 6),
('essay', 'Q7. Explain the two recovery methods from deadlock. Which factors are used to choose which process to abort? What three issues arise in resource preemption?', NULL, '١) Process Termination: (أ) إنهاء كل العمليات المتشابكة. (ب) إنهاء واحدة واحدة لحد ما الـ cycle يتفك.

 عوامل الاختيار: الأولوية، مدة التشغيل والمتبقي للإنهاء، الموارد المستخدمة، الموارد المطلوبة، عدد العمليات اللي هتتقتل، وهل interactive ولا batch.

 ٢) Resource Preemption: نسحب مورد من process ونديه لغيرها. المشاكل:

 • Selecting a victim: أنهي موارد وعمليات نسحب منها (أقل تكلفة).

 • Rollback: نرجّع العملية لحالة آمنة ونعيد تشغيلها منها.

 • Starvation: نفس العملية ممكن تتختار كل مرة، فنحسب عدد الـ rollbacks في التكلفة.

 كلمات مفتاحية: abort all vs one at a time – priority – cost – victim – rollback – starvation', NULL, 7),
('essay', 'Q8. (Problem + Design) (a) A system has 3 processes, each of which needs 2 instances of the same resource type to finish. What is the minimum number of instances that guarantees no deadlock? Justify. (b) Which deadlock-handling strategy would you choose for a desktop OS and for a life-support medical device? Why?', NULL, '(a) أسوأ حالة: كل process ماسكة instance واحدة وطالبة التانية. لو الإجمالي 3 ← مفيش حاجة فاضية ← deadlock. لو 4 ← واحدة هتاخد الرابعة وتخلّص وتحرّر 2 فيكمّل الباقي. إذاً الحد الأدنى = n(m−1)+1 = 3×1+1 = 4.

 (b) Desktop OS: ممكن Ignore (ostrich) لأن الـ deadlock نادر وتكلفة الـ prevention عالية، مع التزام المبرمجين بـ lock ordering، والمستخدم يقدر يقفل البرنامج. Life-support: لازم Prevention (مثلاً ترتيب موارد صارم) لأن مفيش وقت للاكتشاف والـ recovery، وفشل الـ deadlock ممكن يكون كارثة.

 كلمات مفتاحية: n(m−1)+1 – worst-case distribution – ostrich – prevention – safety-critical', NULL, 8)
) AS v(kind, question, options, answer, explanation, sort_order)
WHERE quiz.subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND quiz.lesson_id = (SELECT id FROM public.lessons WHERE subject_id = (SELECT id FROM public.grade_subjects WHERE slug = 'operating-systems-it303') AND number = 8);
