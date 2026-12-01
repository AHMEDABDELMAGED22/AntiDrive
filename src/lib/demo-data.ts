/** Demo content for local previews only (NEXT_PUBLIC_DEMO_DATA=1). Not used in production. */

export const DEMO_LESSON_TITLES = [
  "Intro, Computer Organization & Interrupts",
  "System Types, Services, System Calls & Structure",
  "Processes — States, PCB, Scheduling & IPC",
  "Processes — تابع (Scheduling & IPC)",
  "Threads & Multithreading Models",
  "CPU Scheduling",
  "Process Synchronization",
  "Deadlocks"
] as const;

export interface DemoQuestionRow {
  id: string;
  quiz_id: string;
  lesson: number;
  kind: "mcq" | "essay";
  question: string;
  options: string[] | null;
  answer: string | null;
  explanation: string | null;
  sort_order: number;
}

export const DEMO_QUESTION_ROWS: DemoQuestionRow[] = [
 {
  "id": "demo-q-1-1",
  "quiz_id": "demo-quiz-os-1",
  "lesson": 1,
  "kind": "mcq",
  "question": "What is the main job of an operating system?",
  "options": [
   "To act as a go-between for the user and the computer hardware",
   "To store all the files of the user",
   "To make the CPU run faster by changing its clock",
   "To write programs for the user"
  ],
  "answer": "To act as a go-between for the user and the computer hardware",
  "explanation": "الـ OS وسيط بين المستخدم والـ hardware، زي موظف الاستقبال في الفندق. تخزين الملفات حاجة من حاجات كتير بيعملها، وتغيير سرعة الـ CPU مش وظيفته الأساسية.",
  "sort_order": 1
 },
 {
  "id": "demo-q-1-2",
  "quiz_id": "demo-quiz-os-1",
  "lesson": 1,
  "kind": "mcq",
  "question": "Which one is NOT a goal of an operating system?",
  "options": [
   "Make the computer easy to use",
   "Use the hardware efficiently",
   "Run user programs",
   "Remove the need for hardware"
  ],
  "answer": "Remove the need for hardware",
  "explanation": "الأهداف: تنفيذ برامج المستخدم، سهولة الاستخدام، وكفاءة استخدام الـ hardware. الـ OS محتاج hardware يشتغل عليه، فمستحيل يلغيه.",
  "sort_order": 2
 },
 {
  "id": "demo-q-1-3",
  "quiz_id": "demo-quiz-os-1",
  "lesson": 1,
  "kind": "mcq",
  "question": "You are using a laptop. As a user, what matters most to you?",
  "options": [
   "Ease of use and good performance",
   "Tracking how much CPU every program used",
   "How the memory chips are connected",
   "Writing interrupt handlers"
  ],
  "answer": "Ease of use and good performance",
  "explanation": "ده الـ User view: المستخدم مهتم بالسهولة والأداء ومش فارق معاه استهلاك الموارد. النقط التانية بتهم النظام نفسه مش المستخدم.",
  "sort_order": 3
 },
 {
  "id": "demo-q-1-4",
  "quiz_id": "demo-quiz-os-1",
  "lesson": 1,
  "kind": "mcq",
  "question": "From the system point of view, the OS is mainly a:",
  "options": [
   "Resource allocator",
   "Text editor",
   "Web server",
   "Spreadsheet program"
  ],
  "answer": "Resource allocator",
  "explanation": "الـ System view: الـ OS بيوزّع الـ CPU والذاكرة والـ storage والأجهزة بين البرامج، وكمان control program بيمنع الأخطاء.",
  "sort_order": 4
 },
 {
  "id": "demo-q-1-5",
  "quiz_id": "demo-quiz-os-1",
  "lesson": 1,
  "kind": "mcq",
  "question": "Two programs ask for the printer at the same moment, and the OS decides who goes first. Which role is this?",
  "options": [
   "Resource allocator",
   "User interface",
   "Compiler",
   "Device driver"
  ],
  "answer": "Resource allocator",
  "explanation": "لما فيه طلبات متعارضة على نفس المورد، الـ OS بيحلها بكفاءة وعدل. ده بالظبط دور الـ resource allocator.",
  "sort_order": 5
 },
 {
  "id": "demo-q-1-6",
  "quiz_id": "demo-quiz-os-1",
  "lesson": 1,
  "kind": "mcq",
  "question": "True or False: The kernel is loaded first when the computer starts, and it stays in RAM.",
  "options": [
   "True",
   "False"
  ],
  "answer": "True",
  "explanation": "True. الـ Kernel أول حاجة بتتحمّل وبتفضل في الـ RAM طول الوقت وبتدير الـ CPU والذاكرة والأجهزة.",
  "sort_order": 6
 },
 {
  "id": "demo-q-1-7",
  "quiz_id": "demo-quiz-os-1",
  "lesson": 1,
  "kind": "mcq",
  "question": "Why is RAM called volatile?",
  "options": [
   "It loses its contents when the power goes off",
   "It is very fast",
   "It can only be read, never written",
   "It is cheaper than a disk"
  ],
  "answer": "It loses its contents when the power goes off",
  "explanation": "Volatile يعني بتضيع محتوياتها لما الكهربا تقطع. السرعة حاجة تانية، والـ \"read only\" ده وصف الـ ROM.",
  "sort_order": 7
 },
 {
  "id": "demo-q-1-8",
  "quiz_id": "demo-quiz-os-1",
  "lesson": 1,
  "kind": "mcq",
  "question": "What is a device controller?",
  "options": [
   "A small chip on a device that manages its low-level work and local buffer",
   "The program that decides which process runs next",
   "A part of the kernel stored in ROM",
   "A cable that joins two computers"
  ],
  "answer": "A small chip on a device that manages its low-level work and local buffer",
  "explanation": "الـ controller شريحة صغيرة متركّبة على الجهاز (disk, USB, graphics) بتدير شغله البسيط وعنده buffer محلي.",
  "sort_order": 8
 },
 {
  "id": "demo-q-1-9",
  "quiz_id": "demo-quiz-os-1",
  "lesson": 1,
  "kind": "mcq",
  "question": "What does a device driver do?",
  "options": [
   "It lets the OS talk to one specific device controller",
   "It stores the boot program",
   "It moves data without the CPU",
   "It chooses the next interrupt"
  ],
  "answer": "It lets the OS talk to one specific device controller",
  "explanation": "الـ driver software مترجم بين الـ OS والـ controller بتاع جهاز معيّن. اللي بينقل من غير CPU هو الـ DMA.",
  "sort_order": 9
 },
 {
  "id": "demo-q-1-10",
  "quiz_id": "demo-quiz-os-1",
  "lesson": 1,
  "kind": "mcq",
  "question": "The disk controller is reading a big file. What can the CPU do in the meantime?",
  "options": [
   "Run other work until the controller sends an interrupt",
   "Nothing, it must wait without doing anything",
   "Shut itself down",
   "Read the file byte by byte as well"
  ],
  "answer": "Run other work until the controller sends an interrupt",
  "explanation": "الـ controller بيشتغل لوحده، والـ CPU بيكمّل شغل تاني، ولما الـ controller يخلص بيبعت interrupt.",
  "sort_order": 10
 },
 {
  "id": "demo-q-1-11",
  "quiz_id": "demo-quiz-os-1",
  "lesson": 1,
  "kind": "mcq",
  "question": "What is an interrupt?",
  "options": [
   "A signal that asks the CPU to stop and give attention to something",
   "A key on the keyboard",
   "A type of memory chip",
   "A command typed by the user"
  ],
  "answer": "A signal that asks the CPU to stop and give attention to something",
  "explanation": "الـ Interrupt إشارة من hardware أو software للـ CPU بتطلب انتباه الـ OS دلوقتي.",
  "sort_order": 11
 },
 {
  "id": "demo-q-1-12",
  "quiz_id": "demo-quiz-os-1",
  "lesson": 1,
  "kind": "mcq",
  "question": "Which one is a hardware interrupt?",
  "options": [
   "The disk controller finishes reading a file",
   "A program divides by zero",
   "A program calls open()",
   "A program asks the OS for a service"
  ],
  "answer": "The disk controller finishes reading a file",
  "explanation": "الـ hardware interrupt بييجي من جهاز. القسمة على صفر خطأ (trap)، والـ open() طلب خدمة (system call).",
  "sort_order": 12
 },
 {
  "id": "demo-q-1-13",
  "quiz_id": "demo-quiz-os-1",
  "lesson": 1,
  "kind": "mcq",
  "question": "A program divides a number by zero. What is generated?",
  "options": [
   "A trap",
   "A DMA transfer",
   "A keyboard interrupt",
   "A new bootstrap program"
  ],
  "answer": "A trap",
  "explanation": "الـ Trap هو software-generated interrupt بيحصل بسبب خطأ (زي القسمة على صفر) أو بسبب طلب من البرنامج للـ OS.",
  "sort_order": 13
 },
 {
  "id": "demo-q-1-14",
  "quiz_id": "demo-quiz-os-1",
  "lesson": 1,
  "kind": "mcq",
  "question": "Where does the CPU find the address of the right interrupt service routine?",
  "options": [
   "In the interrupt vector",
   "In the hard disk boot sector",
   "In the cache of the printer",
   "In the user's source code"
  ],
  "answer": "In the interrupt vector",
  "explanation": "الـ Interrupt Vector جدول فيه عناوين كل الـ service routines، والـ CPU بيقرا العنوان منه مباشرة.",
  "sort_order": 14
 },
 {
  "id": "demo-q-1-15",
  "quiz_id": "demo-quiz-os-1",
  "lesson": 1,
  "kind": "mcq",
  "question": "Why must the CPU save the state of the interrupted program?",
  "options": [
   "So the program can continue exactly where it stopped",
   "So the program is deleted safely",
   "So the disk can be formatted",
   "So the RAM becomes non-volatile"
  ],
  "answer": "So the program can continue exactly where it stopped",
  "explanation": "من غير حفظ الحالة (PC والـ registers) البرنامج مش هيعرف يكمّل من نفس المكان بعد ما الـ ISR يخلص.",
  "sort_order": 15
 },
 {
  "id": "demo-q-1-16",
  "quiz_id": "demo-quiz-os-1",
  "lesson": 1,
  "kind": "mcq",
  "question": "Which is the correct order of interrupt handling?",
  "options": [
   "CPU interrupted, stops current process, jumps to fixed location, runs the ISR, resumes the process",
   "CPU runs the ISR, is interrupted, stops the process, jumps, resumes",
   "CPU resumes the process, stops it, runs the ISR, is interrupted",
   "CPU jumps to a fixed location, is interrupted, resumes, runs the ISR"
  ],
  "answer": "CPU interrupted, stops current process, jumps to fixed location, runs the ISR, resumes the process",
  "explanation": "الترتيب: interrupt ← وقف الـ process ← انتقال لمكان ثابت (من الـ vector) ← تنفيذ الـ ISR ← استئناف الـ process. شوف تجربة ٤.",
  "sort_order": 16
 },
 {
  "id": "demo-q-1-17",
  "quiz_id": "demo-quiz-os-1",
  "lesson": 1,
  "kind": "mcq",
  "question": "Which storage is the fastest?",
  "options": [
   "Registers",
   "Main memory",
   "Hard disk",
   "Magnetic tape"
  ],
  "answer": "Registers",
  "explanation": "الـ Registers في قمة الهرم: الأسرع والأصغر والأغلى.",
  "sort_order": 17
 },
 {
  "id": "demo-q-1-18",
  "quiz_id": "demo-quiz-os-1",
  "lesson": 1,
  "kind": "mcq",
  "question": "Going down the storage pyramid from registers to tapes, what usually happens?",
  "options": [
   "Capacity gets bigger and speed gets slower",
   "Capacity gets smaller and speed gets slower",
   "Both capacity and speed get bigger",
   "Nothing changes"
  ],
  "answer": "Capacity gets bigger and speed gets slower",
  "explanation": "كل ما تنزل: السعة بتكبر، السرعة بتقل، والسعر لكل byte بيرخص.",
  "sort_order": 18
 },
 {
  "id": "demo-q-1-19",
  "quiz_id": "demo-quiz-os-1",
  "lesson": 1,
  "kind": "mcq",
  "question": "Why does DMA help the system?",
  "options": [
   "It moves blocks of data between a device and memory without the CPU copying every piece",
   "It makes RAM keep data after power off",
   "It removes the need for device drivers",
   "It lets user programs run in kernel mode"
  ],
  "answer": "It moves blocks of data between a device and memory without the CPU copying every piece",
  "explanation": "الـ DMA controller بينقل الـ blocks بنفسه، والـ CPU بيدّي أمر واحد وبيستلم interrupt واحد في الآخر.",
  "sort_order": 19
 },
 {
  "id": "demo-q-1-20",
  "quiz_id": "demo-quiz-os-1",
  "lesson": 1,
  "kind": "mcq",
  "question": "Why is the bootstrap program stored in ROM?",
  "options": [
   "It must survive power-off, and RAM loses its contents",
   "ROM is faster than the cache",
   "It is too big for RAM",
   "Users need to edit it often"
  ],
  "answer": "It must survive power-off, and RAM loses its contents",
  "explanation": "الـ Bootstrap لازم يفضل موجود بعد ما الجهاز يتقفل. الـ ROM بتحتفظ بمحتواها، والـ RAM لأ.",
  "sort_order": 20
 },
 {
  "id": "demo-q-1-21",
  "quiz_id": "demo-quiz-os-1",
  "lesson": 1,
  "kind": "essay",
  "question": "Q1. Define an operating system. Explain the user view and the system view with examples.",
  "options": null,
  "answer": "التعريف: الـ OS برنامج بيشتغل كوسيط بين المستخدم والـ hardware، وهو مدير الكمبيوتر. أهدافه: تنفيذ برامج المستخدم، سهولة الاستخدام، واستخدام الـ hardware بكفاءة.\n\n • User view: التركيز على سهولة الاستخدام والأداء (PC)، لمس وصوت (Mobile)، وتشغيل من غير تدخل (Embedded).\n• System view: الـ OS هو resource allocator بيدير CPU وذاكرة وstorage وI/O ويحل الطلبات المتعارضة، وهو كمان control program بيمنع الأخطاء والاستخدام الغلط.\n\n كلمات مفتاحية: intermediary – goals – user view – system view – resource allocator – control program",
  "explanation": null,
  "sort_order": 21
 },
 {
  "id": "demo-q-1-22",
  "quiz_id": "demo-quiz-os-1",
  "lesson": 1,
  "kind": "essay",
  "question": "Q2. Describe the main hardware components of a computer system. What are a device controller and a device driver?",
  "options": null,
  "answer": "• CPU: بينفّذ التعليمات (registers, ALU, control unit).\n• Main memory (RAM): volatile وبيحتفظ بالبرامج والبيانات الجارية.\n• I/O devices + controllers: كل جهاز له controller وbuffer محلي.\n• System bus: بيوصّل الكل ببعض.\n\n Device controller: شريحة على الجهاز بتدير شغله. Device driver: software بيكلّم controller محدد.\n\n رحلة I/O: البرنامج يطلب من الـ OS، الـ OS يأمر الـ controller، الـ CPU يكمّل شغل تاني، والـ controller يبعت interrupt لما يخلص.\n\n كلمات مفتاحية: CPU – RAM – controller – driver – bus – buffer – interrupt",
  "explanation": null,
  "sort_order": 22
 },
 {
  "id": "demo-q-1-23",
  "quiz_id": "demo-quiz-os-1",
  "lesson": 1,
  "kind": "essay",
  "question": "Q3. What is an interrupt? Explain the steps of interrupt handling and the role of the interrupt vector.",
  "options": null,
  "answer": "الـ Interrupt إشارة من hardware أو software للـ CPU بتطلب انتباه الـ OS. نوعين: Hardware (من جهاز) وSoftware/Trap (خطأ أو system call).\n\n • الـ CPU يتقاطع.\n• يوقّف الـ process الحالية ويحفظ حالتها.\n• ينتقل لمكان ثابت.\n• ينفّذ الـ interrupt service routine.\n• يستأنف الـ process.\n\n Interrupt vector: جدول عناوين الـ ISRs بيسمح بالوصول المباشر للروتين من غير بحث (UNIX وDOS). ولازم الـ interrupt يتعالج بسرعة وتتحفظ حالة الـ process.\n\n كلمات مفتاحية: signal – hardware vs trap – save state – ISR – interrupt vector – fast handling",
  "explanation": null,
  "sort_order": 23
 },
 {
  "id": "demo-q-2-1",
  "quiz_id": "demo-quiz-os-2",
  "lesson": 2,
  "kind": "mcq",
  "question": "What is the main idea of a batch system?",
  "options": [
   "Group similar jobs together to reduce setup time",
   "Let many users type at the same time",
   "Run one job on many computers",
   "Finish every task within a strict deadline"
  ],
  "answer": "Group similar jobs together to reduce setup time",
  "explanation": "الـ Batch بيجمّع jobs متشابهة عشان يقلل وقت التجهيز، وبتتنفّذ في طابور من غير تفاعل مع المستخدم.",
  "sort_order": 1
 },
 {
  "id": "demo-q-2-2",
  "quiz_id": "demo-quiz-os-2",
  "lesson": 2,
  "kind": "mcq",
  "question": "Why does a multiprogrammed system keep several jobs in memory?",
  "options": [
   "So the CPU can switch to another job when one waits for I/O",
   "So each job runs faster by itself",
   "So the user can type commands",
   "So the disk is not needed"
  ],
  "answer": "So the CPU can switch to another job when one waits for I/O",
  "explanation": "لما job تستنى I/O الـ CPU مبيقعدش فاضي، بيروح لـ job تانية. الهدف: رفع الـ CPU utilization (جرّب تجربة ١).",
  "sort_order": 2
 },
 {
  "id": "demo-q-2-3",
  "quiz_id": "demo-quiz-os-2",
  "lesson": 2,
  "kind": "mcq",
  "question": "What makes time-sharing different from simple multiprogramming?",
  "options": [
   "The CPU switches so fast that users can interact with their jobs online",
   "It uses no memory",
   "It runs only one job",
   "It needs many CPUs"
  ],
  "answer": "The CPU switches so fast that users can interact with their jobs online",
  "explanation": "الـ Time-sharing = تبديل سريع جداً بين jobs فالمستخدم يتفاعل online ويشوف رد فوري.",
  "sort_order": 3
 },
 {
  "id": "demo-q-2-4",
  "quiz_id": "demo-quiz-os-2",
  "lesson": 2,
  "kind": "mcq",
  "question": "In a multiprocessor system, \"tightly coupled\" means that the processors:",
  "options": [
   "Share memory and a clock",
   "Each have their own memory and talk by network",
   "Work one after the other",
   "Are in different countries"
  ],
  "answer": "Share memory and a clock",
  "explanation": "Tightly coupled = بيشاركوا الذاكرة والـ clock. اللي ليه ذاكرة خاصة وبيتواصل بالشبكة ده الـ distributed (loosely coupled).",
  "sort_order": 4
 },
 {
  "id": "demo-q-2-5",
  "quiz_id": "demo-quiz-os-2",
  "lesson": 2,
  "kind": "mcq",
  "question": "Which one is NOT an advantage of multiprocessor systems?",
  "options": [
   "Increased throughput",
   "Lower cost than separate systems",
   "Increased reliability (graceful degradation)",
   "Processors do not share anything"
  ],
  "answer": "Processors do not share anything",
  "explanation": "المزايا: throughput أعلى، اقتصادي، reliability. الـ multiprocessor بيشارك الذاكرة والـ clock، فعدم المشاركة مش ميزة ولا حقيقة فيه.",
  "sort_order": 5
 },
 {
  "id": "demo-q-2-6",
  "quiz_id": "demo-quiz-os-2",
  "lesson": 2,
  "kind": "mcq",
  "question": "A distributed system is called loosely coupled because:",
  "options": [
   "Each processor has its own local memory and they communicate over a network",
   "All processors share one clock",
   "They all share one RAM",
   "They sit on the same chip"
  ],
  "answer": "Each processor has its own local memory and they communicate over a network",
  "explanation": "ذاكرة محلية لكل processor + تواصل بالشبكة أو الـ buses = loosely coupled.",
  "sort_order": 6
 },
 {
  "id": "demo-q-2-7",
  "quiz_id": "demo-quiz-os-2",
  "lesson": 2,
  "kind": "mcq",
  "question": "In the client-server model:",
  "options": [
   "Clients send requests and a server responds",
   "Every node is both client and server",
   "There is no server",
   "Only LAN is allowed"
  ],
  "answer": "Clients send requests and a server responds",
  "explanation": "الـ client-server: العميل يطلب والسيرفر يرد. أما كل node عميل وسيرفر فده الـ peer-to-peer.",
  "sort_order": 7
 },
 {
  "id": "demo-q-2-8",
  "quiz_id": "demo-quiz-os-2",
  "lesson": 2,
  "kind": "mcq",
  "question": "Two servers share one storage. One runs the application and the other waits to take over. This is:",
  "options": [
   "Asymmetric clustering",
   "Symmetric clustering",
   "Batch processing",
   "Peer-to-peer"
  ],
  "answer": "Asymmetric clustering",
  "explanation": "Asymmetric clustering: server واحد يشتغل والباقي standby كـ backup. في الـ symmetric كل الـ hosts بتشغّل التطبيق.",
  "sort_order": 8
 },
 {
  "id": "demo-q-2-9",
  "quiz_id": "demo-quiz-os-2",
  "lesson": 2,
  "kind": "mcq",
  "question": "An airbag controller must inflate within a strict deadline. What kind of system is this?",
  "options": [
   "Hard real-time",
   "Soft real-time",
   "Batch",
   "Desktop"
  ],
  "answer": "Hard real-time",
  "explanation": "فوات الـ deadline كارثة، فهو Hard real-time. في الـ Soft الفوات بيأثر على الجودة بس.",
  "sort_order": 9
 },
 {
  "id": "demo-q-2-10",
  "quiz_id": "demo-quiz-os-2",
  "lesson": 2,
  "kind": "mcq",
  "question": "Which of these is a good example of a soft real-time use?",
  "options": [
   "Video streaming or virtual reality",
   "An airplane flight controller",
   "A pacemaker",
   "Anti-lock brakes"
  ],
  "answer": "Video streaming or virtual reality",
  "explanation": "الـ Soft real-time مفيد للـ multimedia والـ VR: محتاج رد سريع لكن لو اتأخر شوية الجودة بس بتقل. الباقي كوارث لو اتأخر.",
  "sort_order": 10
 },
 {
  "id": "demo-q-2-11",
  "quiz_id": "demo-quiz-os-2",
  "lesson": 2,
  "kind": "mcq",
  "question": "Which is a main challenge of handheld systems?",
  "options": [
   "Limited memory, slower processors and small screens",
   "Huge memory",
   "Many CPUs",
   "No users at all"
  ],
  "answer": "Limited memory, slower processors and small screens",
  "explanation": "الموبايل والـ PDA: ذاكرة أقل، معالج أبطأ، وشاشة صغيرة بتحدّد تصميم الـ interface.",
  "sort_order": 11
 },
 {
  "id": "demo-q-2-12",
  "quiz_id": "demo-quiz-os-2",
  "lesson": 2,
  "kind": "mcq",
  "question": "Which OS service is directly for the user?",
  "options": [
   "File-system manipulation",
   "Accounting",
   "Resource allocation",
   "Logging"
  ],
  "answer": "File-system manipulation",
  "explanation": "File-system manipulation بتفيد المستخدم مباشرة. الـ Accounting والـ Allocation والـ Logging والـ Protection لكفاءة النظام.",
  "sort_order": 12
 },
 {
  "id": "demo-q-2-13",
  "quiz_id": "demo-quiz-os-2",
  "lesson": 2,
  "kind": "mcq",
  "question": "Which feature lets the hardware know whether the CPU is running user code or OS code?",
  "options": [
   "The mode bit",
   "The program counter",
   "The ROM",
   "The system bus"
  ],
  "answer": "The mode bit",
  "explanation": "الـ mode bit بيحدد User mode ولا Kernel mode، وبيه الـ OS بيحمي نفسه.",
  "sort_order": 13
 },
 {
  "id": "demo-q-2-14",
  "quiz_id": "demo-quiz-os-2",
  "lesson": 2,
  "kind": "mcq",
  "question": "What happens if a program tries to run a privileged instruction in user mode?",
  "options": [
   "It causes a trap to the OS instead of executing",
   "It runs normally",
   "The computer reboots every time",
   "The CPU quietly executes it"
  ],
  "answer": "It causes a trap to the OS instead of executing",
  "explanation": "الـ hardware بيعمل Trap للـ OS بدل التنفيذ (جرّب الزرار التاني في تجربة ٤).",
  "sort_order": 14
 },
 {
  "id": "demo-q-2-15",
  "quiz_id": "demo-quiz-os-2",
  "lesson": 2,
  "kind": "mcq",
  "question": "What is a system call?",
  "options": [
   "The interface a process uses to request a service from the kernel",
   "A phone call between two users",
   "An interrupt sent by a disk",
   "A library of games"
  ],
  "answer": "The interface a process uses to request a service from the kernel",
  "explanation": "الـ System Call هو البوابة المنظّمة اللي البرنامج بيطلب منها خدمة من الـ kernel، وغالباً بيعمل trap للتحوّل لـ kernel mode.",
  "sort_order": 15
 },
 {
  "id": "demo-q-2-16",
  "quiz_id": "demo-quiz-os-2",
  "lesson": 2,
  "kind": "mcq",
  "question": "In the layered approach, which layers can layer N use?",
  "options": [
   "Only layer N-1, the one below it",
   "Any layer",
   "Only the hardware",
   "Only layer N+1"
  ],
  "answer": "Only layer N-1, the one below it",
  "explanation": "الطبقة N بتستخدم خدمات الطبقة N-1 بس. ده بيسهّل الـ debugging لكن بيزوّد overhead لكل نداء.",
  "sort_order": 16
 },
 {
  "id": "demo-q-2-17",
  "quiz_id": "demo-quiz-os-2",
  "lesson": 2,
  "kind": "mcq",
  "question": "Which services run as user-space servers in a microkernel?",
  "options": [
   "Device drivers and file systems",
   "Basic IPC",
   "Basic scheduling",
   "Basic memory management"
  ],
  "answer": "Device drivers and file systems",
  "explanation": "في الـ microkernel بيفضل في الـ kernel الأساسيات (scheduling, memory, IPC)، والـ drivers والـ file systems servers في user space.",
  "sort_order": 17
 },
 {
  "id": "demo-q-2-18",
  "quiz_id": "demo-quiz-os-2",
  "lesson": 2,
  "kind": "mcq",
  "question": "Which description fits loadable kernel modules?",
  "options": [
   "A small core kernel loads services such as drivers at run time",
   "Everything is compiled into one huge block and never changes",
   "They are used only in phones",
   "All services talk only by messages"
  ],
  "answer": "A small core kernel loads services such as drivers at run time",
  "explanation": "kernel صغير بيحمّل الـ drivers وfile systems وقت التشغيل. أمثلة: Linux, Solaris, FreeBSD.",
  "sort_order": 18
 },
 {
  "id": "demo-q-2-19",
  "quiz_id": "demo-quiz-os-2",
  "lesson": 2,
  "kind": "mcq",
  "question": "Windows NT and macOS (XNU) are examples of which structure?",
  "options": [
   "Hybrid",
   "Pure layered",
   "Pure microkernel",
   "Batch"
  ],
  "answer": "Hybrid",
  "explanation": "الـ Hybrid بيجمع core بأسلوب monolithic للسرعة مع أجزاء microkernel أو modular للمرونة.",
  "sort_order": 19
 },
 {
  "id": "demo-q-2-20",
  "quiz_id": "demo-quiz-os-2",
  "lesson": 2,
  "kind": "mcq",
  "question": "Three jobs each need CPU 2, then I/O 3, then CPU 1. Run one after another (batch), the total time is 18 units and the CPU works 9 of them. What is the CPU utilization?",
  "options": [
   "50%",
   "90%",
   "33%",
   "100%"
  ],
  "answer": "50%",
  "explanation": "9 ÷ 18 = 50%. نص الوقت الـ CPU فاضي مستني I/O. شوف تجربة ١ على Batch.",
  "sort_order": 20
 },
 {
  "id": "demo-q-2-21",
  "quiz_id": "demo-quiz-os-2",
  "lesson": 2,
  "kind": "essay",
  "question": "Q1. Compare batch, multiprogrammed and time-sharing systems.",
  "options": null,
  "answer": "المعيار | Batch | Multiprogramming | Time-sharing\n\n الفكرة | تجميع jobs متشابهة | عدة jobs في الذاكرة والـ CPU يتبدّل | الـ CPU يتبدّل بسرعة بين jobs في الذاكرة والـ disk\n\n التفاعل | لا يوجد | محدود | online وتفاعل مباشر\n\n الهدف | تقليل وقت التجهيز | رفع CPU utilization | سرعة استجابة للمستخدم\n\n ملاحظات | Automatic job sequencing، أول OS بدائي | التبديل لما job تستنى I/O | Swap in/out بين RAM والـ disk\n\n كلمات مفتاحية: job sequencing – setup time – I/O wait – utilization – online – swapping",
  "explanation": null,
  "sort_order": 21
 },
 {
  "id": "demo-q-2-22",
  "quiz_id": "demo-quiz-os-2",
  "lesson": 2,
  "kind": "essay",
  "question": "Q2. Compare multiprocessor, distributed and clustered systems. Mention the coupling and the advantages.",
  "options": null,
  "answer": "• Multiprocessor: أكتر من CPU بيشاركوا الذاكرة والـ clock (tightly coupled). مزاياه: throughput أعلى، اقتصادي، reliability (graceful degradation).\n• Distributed: كل processor ذاكرته المحلية ويتواصلوا بشبكة (loosely coupled). مزاياه: resource sharing، computation speed-up، reliability. نماذجه: client-server وpeer-to-peer، وشبكات LAN وWAN.\n• Clustered: جهازين أو أكتر بيشاركوا storage لخدمات عالية الموثوقية. Asymmetric: واحد يشتغل والباقي backup. Symmetric: كلهم يشغّلوا التطبيق.\n\n كلمات مفتاحية: tightly vs loosely coupled – shared memory – network – shared storage – asymmetric / symmetric",
  "explanation": null,
  "sort_order": 22
 },
 {
  "id": "demo-q-2-23",
  "quiz_id": "demo-quiz-os-2",
  "lesson": 2,
  "kind": "essay",
  "question": "Q3. What is a real-time system? Differentiate between hard and soft real-time with examples.",
  "options": null,
  "answer": "Real-time system: نظام تحكم لتطبيقات مخصصة وليه قيود زمنية محددة، والمهمة لازم تخلص قبل deadline.\n\n المعيار | Hard | Soft\n\n لو فات الـ deadline | كارثة | جودة أقل\n\n Storage | محدود أو معدوم، البيانات في ROM أو ذاكرة قصيرة | ممكن يتكامل مع time-sharing\n\n الدعم | غير مدعوم في general-purpose OS | مفيد للـ multimedia والـ VR\n\n مثال | airbag، تحكم في طائرة | video streaming، VR\n\n كلمات مفتاحية: deadline – catastrophic vs minor drop – ROM – time-sharing conflict – multimedia",
  "explanation": null,
  "sort_order": 23
 },
 {
  "id": "demo-q-3-1",
  "quiz_id": "demo-quiz-os-3",
  "lesson": 3,
  "kind": "mcq",
  "question": "What is a process?",
  "options": [
   "A program stored on the hard disk",
   "A program in execution",
   "A file that contains source code",
   "A hardware component inside the CPU"
  ],
  "answer": "A program in execution",
  "explanation": "الـ Process = برنامج بيتنفّذ فعلاً (Program in execution). البرنامج المخزّن على الـ Disk ده اسمه Program وهو ساكن، وملف الـ source code مجرد ملف، والـ Process مش hardware.",
  "sort_order": 1
 },
 {
  "id": "demo-q-3-2",
  "quiz_id": "demo-quiz-os-3",
  "lesson": 3,
  "kind": "mcq",
  "question": "Which statement correctly compares a program and a process?",
  "options": [
   "A program is active, a process is passive",
   "A program is passive, a process is active",
   "Both are active entities",
   "Both exist only on the disk"
  ],
  "answer": "A program is passive, a process is active",
  "explanation": "الـ Program ساكن (passive) على الـ Disk، لكن الـ Process نشط (active) وليه PC و registers وحالة وذاكرة. عشان كده من Program واحد ممكن تعمل Processes كتير.",
  "sort_order": 2
 },
 {
  "id": "demo-q-3-3",
  "quiz_id": "demo-quiz-os-3",
  "lesson": 3,
  "kind": "mcq",
  "question": "Which part of a process's memory stores local variables and function return addresses?",
  "options": [
   "Heap",
   "Text",
   "Stack",
   "Data"
  ],
  "answer": "Stack",
  "explanation": "الـ Stack بيخزّن الـ local variables والـ parameters والـ return address لكل function. الـ Heap للـ dynamic memory، والـ Text للكود، والـ Data للـ global variables.",
  "sort_order": 3
 },
 {
  "id": "demo-q-3-4",
  "quiz_id": "demo-quiz-os-3",
  "lesson": 3,
  "kind": "mcq",
  "question": "Memory allocated at run time using malloc() or new comes from the:",
  "options": [
   "Heap",
   "Stack",
   "Text section",
   "CPU registers"
  ],
  "answer": "Heap",
  "explanation": "الـ malloc() و new بيحجزوا من الـ Heap وقت التشغيل، وإنت المسؤول تحررها بـ free/delete. الـ Stack بيتعامل مع الـ local variables أوتوماتيك.",
  "sort_order": 4
 },
 {
  "id": "demo-q-3-5",
  "quiz_id": "demo-quiz-os-3",
  "lesson": 3,
  "kind": "mcq",
  "question": "The Text section of a process contains:",
  "options": [
   "Global variables",
   "Local variables",
   "The executable code (instructions)",
   "Dynamically allocated memory"
  ],
  "answer": "The executable code (instructions)",
  "explanation": "الـ Text section فيها الكود التنفيذي (machine instructions) وغالباً read-only. الـ global variables في Data، والـ dynamic memory في Heap، والـ local في Stack.",
  "sort_order": 5
 },
 {
  "id": "demo-q-3-6",
  "quiz_id": "demo-quiz-os-3",
  "lesson": 3,
  "kind": "mcq",
  "question": "Where are global and static variables stored?",
  "options": [
   "Stack",
   "Data section",
   "Heap",
   "PCB"
  ],
  "answer": "Data section",
  "explanation": "الـ global و static variables بتتخزن في الـ Data section. الـ PCB ده جدول بتاع الـ OS مش جزء من memory layout بتاع البرنامج.",
  "sort_order": 6
 },
 {
  "id": "demo-q-3-7",
  "quiz_id": "demo-quiz-os-3",
  "lesson": 3,
  "kind": "mcq",
  "question": "Which of the following is NOT a state in the five-state process model?",
  "options": [
   "Ready",
   "Running",
   "Waiting",
   "Compiling"
  ],
  "answer": "Compiling",
  "explanation": "الحالات الخمسة: New, Ready, Running, Waiting, Terminated. الـ Compiling مرحلة بتحصل قبل ما البرنامج يبقى Process أصلاً.",
  "sort_order": 7
 },
 {
  "id": "demo-q-3-8",
  "quiz_id": "demo-quiz-os-3",
  "lesson": 3,
  "kind": "mcq",
  "question": "A process is waiting for the user to type on the keyboard. Its state is:",
  "options": [
   "Running",
   "Ready",
   "Waiting (Blocked)",
   "Terminated"
  ],
  "answer": "Waiting (Blocked)",
  "explanation": "الـ Process مستنية حدث خارجي (إدخال) فهي Waiting (Blocked). لو Running كانت على الـ CPU، ولو Ready كانت جاهزة وناقصها الـ CPU بس، وهنا هي مش جاهزة لأنها مستنية الـ I/O.",
  "sort_order": 8
 },
 {
  "id": "demo-q-3-9",
  "quiz_id": "demo-quiz-os-3",
  "lesson": 3,
  "kind": "mcq",
  "question": "A process in the Ready state is:",
  "options": [
   "Currently executing on the CPU",
   "In memory, waiting to be assigned to the CPU",
   "Waiting for an I/O operation to finish",
   "Finished its execution"
  ],
  "answer": "In memory, waiting to be assigned to the CPU",
  "explanation": "Ready يعني الـ Process جاهزة في الـ RAM وناقصها الـ CPU بس. اللي بتتنفذ حالياً Running، واللي مستنية I/O هي Waiting، واللي خلصت Terminated.",
  "sort_order": 9
 },
 {
  "id": "demo-q-3-10",
  "quiz_id": "demo-quiz-os-3",
  "lesson": 3,
  "kind": "mcq",
  "question": "A Running process is moved back to Ready when:",
  "options": [
   "It requests an I/O operation",
   "Its time slice expires (timer interrupt)",
   "It finishes execution",
   "It is created"
  ],
  "answer": "Its time slice expires (timer interrupt)",
  "explanation": "لما الـ time quantum يخلص بيحصل Timer interrupt والـ OS بيرجّع الـ Process لـ Ready عشان غيرها ياخد دور. طلب الـ I/O بيودّيها Waiting، والـ exit بيودّيها Terminated.",
  "sort_order": 10
 },
 {
  "id": "demo-q-3-11",
  "quiz_id": "demo-quiz-os-3",
  "lesson": 3,
  "kind": "mcq",
  "question": "A Waiting process moves to which state when its I/O completes?",
  "options": [
   "Running",
   "Ready",
   "Terminated",
   "New"
  ],
  "answer": "Ready",
  "explanation": "بعد ما الـ I/O يخلص بتروح Ready (مش Running على طول)، وبعدين الـ Scheduler هو اللي يدّيها الـ CPU لما يجي دورها.",
  "sort_order": 11
 },
 {
  "id": "demo-q-3-12",
  "quiz_id": "demo-quiz-os-3",
  "lesson": 3,
  "kind": "mcq",
  "question": "Can a process move directly from Waiting to Running?",
  "options": [
   "Yes, as soon as the I/O finishes",
   "Yes, if it has the highest priority",
   "No, it must go to Ready first",
   "No, it must be terminated first"
  ],
  "answer": "No, it must go to Ready first",
  "explanation": "لأ. أي Process خارجة من Waiting لازم تدخل الـ Ready queue الأول، والـ Scheduler هو اللي يختار مين ياخد الـ CPU. مفيش سهم Waiting → Running في الرسمة.",
  "sort_order": 12
 },
 {
  "id": "demo-q-3-13",
  "quiz_id": "demo-quiz-os-3",
  "lesson": 3,
  "kind": "mcq",
  "question": "PCB stands for:",
  "options": [
   "Program Counter Block",
   "Process Control Block",
   "Processor Control Bus",
   "Primary Core Buffer"
  ],
  "answer": "Process Control Block",
  "explanation": "PCB = Process Control Block، ملف الـ Process اللي فيه كل معلومات الـ OS عنها.",
  "sort_order": 13
 },
 {
  "id": "demo-q-3-14",
  "quiz_id": "demo-quiz-os-3",
  "lesson": 3,
  "kind": "mcq",
  "question": "Which of the following is NOT stored in the PCB?",
  "options": [
   "Process ID (PID)",
   "Values of CPU registers",
   "The Program Counter",
   "The full source code typed by the programmer"
  ],
  "answer": "The full source code typed by the programmer",
  "explanation": "الـ PCB فيها معلومات إدارة الـ Process (PID, State, PC, registers…) لكن مش بتخزن كود البرنامج نفسه، ده مكانه الـ Text section.",
  "sort_order": 14
 },
 {
  "id": "demo-q-3-15",
  "quiz_id": "demo-quiz-os-3",
  "lesson": 3,
  "kind": "mcq",
  "question": "The Program Counter (PC) holds:",
  "options": [
   "The number of instructions in the program",
   "The address of the next instruction to execute",
   "The process ID",
   "The size of the stack"
  ],
  "answer": "The address of the next instruction to execute",
  "explanation": "الـ PC فيه عنوان الـ instruction الجاية. زي علامة الصفحة في الكتاب: لما الـ Process تتوقف وترجع تكمل، نعرف منين نبدأ.",
  "sort_order": 15
 },
 {
  "id": "demo-q-3-16",
  "quiz_id": "demo-quiz-os-3",
  "lesson": 3,
  "kind": "mcq",
  "question": "What is a context switch?",
  "options": [
   "Copying a program from disk to RAM",
   "Saving the state of the current process and loading the state of another process",
   "Changing the CPU clock speed",
   "Creating a brand-new process"
  ],
  "answer": "Saving the state of the current process and loading the state of another process",
  "explanation": "Context switch = حفظ حالة الـ Process الحالية (في الـ PCB) وتحميل حالة Process تانية على الـ CPU. نسخ البرنامج من الـ Disk ده loading، وإنشاء Process جديدة حاجة تانية خالص.",
  "sort_order": 16
 },
 {
  "id": "demo-q-3-17",
  "quiz_id": "demo-quiz-os-3",
  "lesson": 3,
  "kind": "mcq",
  "question": "Context-switch time is considered:",
  "options": [
   "Useful work done for the user",
   "Pure overhead",
   "Time spent on I/O",
   "The burst time of a process"
  ],
  "answer": "Pure overhead",
  "explanation": "وقت الـ context switch Overhead: الـ CPU بيكون مشغول بحفظ وتحميل بدل ما يشتغل في برنامج مفيد. عشان كده Quantum صغير أوي = Switches كتير = أداء أسوأ.",
  "sort_order": 17
 },
 {
  "id": "demo-q-3-18",
  "quiz_id": "demo-quiz-os-3",
  "lesson": 3,
  "kind": "mcq",
  "question": "On a single-core CPU, how many processes can be in the Running state at the same moment?",
  "options": [
   "At most one",
   "Two",
   "As many as are in memory",
   "Exactly three"
  ],
  "answer": "At most one",
  "explanation": "الـ core الواحد بيشغّل Process واحدة بس في اللحظة (أو ولا واحدة لو idle). التبديل السريع بينهم هو اللي بيدّي إحساس إنهم شغالين مع بعض.",
  "sort_order": 18
 },
 {
  "id": "demo-q-3-19",
  "quiz_id": "demo-quiz-os-3",
  "lesson": 3,
  "kind": "mcq",
  "question": "Which scheduler selects a process from the Ready queue and gives it the CPU?",
  "options": [
   "Long-term scheduler",
   "Medium-term scheduler",
   "Short-term (CPU) scheduler",
   "Disk scheduler"
  ],
  "answer": "Short-term (CPU) scheduler",
  "explanation": "الـ Short-term (CPU) scheduler بيختار من الـ Ready queue ويدّي الـ CPU، وبيشتغل كتير جداً. الـ Long-term بيدخّل Jobs للـ Memory.",
  "sort_order": 19
 },
 {
  "id": "demo-q-3-20",
  "quiz_id": "demo-quiz-os-3",
  "lesson": 3,
  "kind": "mcq",
  "question": "The long-term scheduler controls:",
  "options": [
   "Which process runs next on the CPU",
   "The degree of multiprogramming",
   "The speed of context switching",
   "Page replacement"
  ],
  "answer": "The degree of multiprogramming",
  "explanation": "الـ Long-term (Job scheduler) بيقرر مين يدخل الـ Memory، فبيتحكم في عدد الـ Processes الموجودة فيها = degree of multiprogramming.",
  "sort_order": 20
 },
 {
  "id": "demo-q-3-21",
  "quiz_id": "demo-quiz-os-3",
  "lesson": 3,
  "kind": "essay",
  "question": "Q1. Define a process. What is the difference between a program and a process? Give an example.",
  "options": null,
  "answer": "التعريف: الـ Process هو برنامج أثناء التنفيذ (Program in execution)، وبيشمل: الكود (Text)، الـ Data، الـ Heap، الـ Stack، بالإضافة للـ Program Counter وقيم الـ registers.\n\n الفرق:\n• الـ Program كيان passive (ملف على الـ Disk)، والـ Process كيان active (في الـ RAM وليه state و PC).\n• الـ Program ثابت، والـ Process ديناميكي بيتغير مع التنفيذ.\n• الـ Process بتستهلك موارد (CPU, memory, files, I/O) والـ Program لأ.\n• من Program واحد ممكن تطلع Processes كتير، كل واحدة ليها PID مختلف.\n\n مثال: الملف chrome.exe = Program. لما تفتحه 3 مرات يبقى عندك 3 Processes.\n\n كلمات مفتاحية: program in execution – passive vs active – disk vs memory – PID – مثال",
  "explanation": null,
  "sort_order": 21
 },
 {
  "id": "demo-q-3-22",
  "quiz_id": "demo-quiz-os-3",
  "lesson": 3,
  "kind": "essay",
  "question": "Q2. Draw and explain the five-state process model.",
  "options": null,
  "answer": "New --admitted--> Ready --dispatch--> Running --exit--> Terminated\n ^ | |\n |---- interrupt ----| |\n | | I/O or event wait\n |---- I/O done ---- Waiting <--\n • New: الـ Process بتتعمل.\n• Ready: جاهزة في الـ Memory ومستنية الـ CPU.\n• Running: بتتنفذ على الـ CPU.\n• Waiting: مستنية I/O أو حدث.\n• Terminated: خلصت.\n\n الانتقالات: New → Ready (admitted) • Ready → Running (scheduler dispatch) • Running → Ready (interrupt / انتهاء الـ quantum) • Running → Waiting (طلب I/O) • Waiting → Ready (انتهاء I/O) • Running → Terminated (exit).\n\n كلمات مفتاحية: 5 states – dispatch – interrupt – I/O wait – I/O completion – Waiting يرجع Ready مش Running",
  "explanation": null,
  "sort_order": 22
 },
 {
  "id": "demo-q-3-23",
  "quiz_id": "demo-quiz-os-3",
  "lesson": 3,
  "kind": "essay",
  "question": "Q3. What is a PCB? List five fields stored in it and explain why the OS needs it.",
  "options": null,
  "answer": "PCB (Process Control Block) هي هيكل بيانات بيحتفظ بيه الـ OS لكل Process، وفيه كل المعلومات اللازمة لإدارتها.\n\n أهم الحقول:\n• Process ID (PID)\n• Process State\n• Program Counter\n• CPU Registers\n• CPU-scheduling info (priority)\n• Memory-management info\n• Accounting info و I/O status info\n\n ليه الـ OS محتاجها؟ عشان لما يوقف Process (Context Switch) يحفظ حالتها في الـ PCB، ولما يرجّعها يحمّل حالتها منها فتكمل من نفس المكان. كمان بيستخدمها الـ Scheduler في اتخاذ القرارات.\n\n كلمات مفتاحية: data structure – PID – state – PC – registers – save/restore – context switch",
  "explanation": null,
  "sort_order": 23
 },
 {
  "id": "demo-q-4-1",
  "quiz_id": "demo-quiz-os-4",
  "lesson": 4,
  "kind": "mcq",
  "question": "What is a thread?",
  "options": [
   "The smallest unit of CPU scheduling inside a process",
   "A whole program stored on the disk",
   "A type of memory chip",
   "A command typed by the user"
  ],
  "answer": "The smallest unit of CPU scheduling inside a process",
  "explanation": "الـ Thread هو أصغر وحدة بيجدولها الـ CPU، وهو وحدة تنفيذ جوه الـ process.",
  "sort_order": 1
 },
 {
  "id": "demo-q-4-2",
  "quiz_id": "demo-quiz-os-4",
  "lesson": 4,
  "kind": "mcq",
  "question": "Which of these is shared by all the threads of one process?",
  "options": [
   "Code, data and open files",
   "The stack",
   "The program counter",
   "The registers"
  ],
  "answer": "Code, data and open files",
  "explanation": "الكود والبيانات والملفات مشتركة. الـ stack والـ PC والـ registers خاصة بكل thread (تجربة ٢).",
  "sort_order": 2
 },
 {
  "id": "demo-q-4-3",
  "quiz_id": "demo-quiz-os-4",
  "lesson": 4,
  "kind": "mcq",
  "question": "Which of these does each thread own privately?",
  "options": [
   "Its own stack, registers and program counter",
   "The code of the program",
   "The open files",
   "The whole address space"
  ],
  "answer": "Its own stack, registers and program counter",
  "explanation": "كل thread لها stack وregisters وPC وThread ID خاصين بيها، عشان تكمّل من مكانها هي.",
  "sort_order": 3
 },
 {
  "id": "demo-q-4-4",
  "quiz_id": "demo-quiz-os-4",
  "lesson": 4,
  "kind": "mcq",
  "question": "A web browser loads a page, plays a video and reacts to your clicks at the same time. Which kind of process is it?",
  "options": [
   "A modern multithreaded process",
   "A traditional single-threaded process",
   "A batch job",
   "A kernel module"
  ],
  "answer": "A modern multithreaded process",
  "explanation": "المتصفح بيستخدم أكتر من thread لمهام مختلفة في نفس الوقت = modern process. الآلة الحاسبة هي مثال الـ single thread.",
  "sort_order": 4
 },
 {
  "id": "demo-q-4-5",
  "quiz_id": "demo-quiz-os-4",
  "lesson": 4,
  "kind": "mcq",
  "question": "Why is creating a new process called heavy?",
  "options": [
   "It needs copying page tables, a separate memory space and a lot of OS bookkeeping",
   "It needs no memory",
   "It only needs one register",
   "It is always done by the user"
  ],
  "answer": "It needs copying page tables, a separate memory space and a lot of OS bookkeeping",
  "explanation": "إنشاء process فيها نسخ page tables وحجز ذاكرة منفصلة وشغل إداري للـ OS، وده بيخلي الـ threads الخفيفة بديل أحسن.",
  "sort_order": 5
 },
 {
  "id": "demo-q-4-6",
  "quiz_id": "demo-quiz-os-4",
  "lesson": 4,
  "kind": "mcq",
  "question": "How do the threads of the same process usually exchange data?",
  "options": [
   "Directly through shared memory and variables",
   "Only through the network",
   "By rebooting the computer",
   "They cannot exchange data"
  ],
  "answer": "Directly through shared memory and variables",
  "explanation": "بيقروا ويكتبوا في نفس الذاكرة المشتركة فالتواصل سريع جداً. أما الـ processes فمحتاجة IPC بدعم الـ OS.",
  "sort_order": 6
 },
 {
  "id": "demo-q-4-7",
  "quiz_id": "demo-quiz-os-4",
  "lesson": 4,
  "kind": "mcq",
  "question": "True or False: If one thread of a process crashes badly, the whole process may go down.",
  "options": [
   "True",
   "False"
  ],
  "answer": "True",
  "explanation": "True. الـ threads بتشارك نفس الـ address space، فغلطة thread ممكن تبوّظ الذاكرة المشتركة وتوقّع الـ process كلها (تجربة ١).",
  "sort_order": 7
 },
 {
  "id": "demo-q-4-8",
  "quiz_id": "demo-quiz-os-4",
  "lesson": 4,
  "kind": "mcq",
  "question": "Which one is NOT a benefit of multithreading?",
  "options": [
   "Each thread gets its own private copy of all the code and data",
   "Responsiveness",
   "Economy",
   "Scalability"
  ],
  "answer": "Each thread gets its own private copy of all the code and data",
  "explanation": "الفوايد: Responsiveness, Resource sharing, Economy, Scalability. الـ threads بتشارك الكود والبيانات، مش بتاخد نسخ خاصة منهم.",
  "sort_order": 8
 },
 {
  "id": "demo-q-4-9",
  "quiz_id": "demo-quiz-os-4",
  "lesson": 4,
  "kind": "mcq",
  "question": "A text editor keeps accepting your typing while it saves a big file in the background. Which benefit is this?",
  "options": [
   "Responsiveness",
   "Economy",
   "Scalability",
   "Resource sharing"
  ],
  "answer": "Responsiveness",
  "explanation": "البرنامج كمّل شغل رغم إن جزء منه مشغول = Responsiveness، وده مهم للـ user interfaces.",
  "sort_order": 9
 },
 {
  "id": "demo-q-4-10",
  "quiz_id": "demo-quiz-os-4",
  "lesson": 4,
  "kind": "mcq",
  "question": "On a single-core system, how do four threads make progress?",
  "options": [
   "By taking turns, so only one runs at any instant (concurrency)",
   "All four run at the same instant",
   "They cannot run at all",
   "They run only on the disk"
  ],
  "answer": "By taking turns, so only one runs at any instant (concurrency)",
  "explanation": "ده الـ concurrency: التبديل السريع بيخلّي الكل يتقدّم، لكن في كل لحظة thread واحدة بس بتتنفّذ (تجربة ٣).",
  "sort_order": 10
 },
 {
  "id": "demo-q-4-11",
  "quiz_id": "demo-quiz-os-4",
  "lesson": 4,
  "kind": "mcq",
  "question": "What does parallelism mean?",
  "options": [
   "Tasks really run at the same instant on multiple cores",
   "Tasks take turns on one core",
   "Tasks never finish",
   "Tasks wait for each other forever"
  ],
  "answer": "Tasks really run at the same instant on multiple cores",
  "explanation": "الـ parallelism = تنفيذ فعلي في نفس اللحظة على أكتر من core.",
  "sort_order": 11
 },
 {
  "id": "demo-q-4-12",
  "quiz_id": "demo-quiz-os-4",
  "lesson": 4,
  "kind": "mcq",
  "question": "Core 0 adds the first half of two arrays and core 1 adds the second half. What kind of parallelism is this?",
  "options": [
   "Data parallelism",
   "Task parallelism",
   "No parallelism",
   "Batch parallelism"
  ],
  "answer": "Data parallelism",
  "explanation": "نفس العملية (الجمع) على أجزاء مختلفة من البيانات = data parallelism.",
  "sort_order": 12
 },
 {
  "id": "demo-q-4-13",
  "quiz_id": "demo-quiz-os-4",
  "lesson": 4,
  "kind": "mcq",
  "question": "One thread sorts the data, another computes the average and a third draws a graph. What kind of parallelism is this?",
  "options": [
   "Task parallelism",
   "Data parallelism",
   "Memory parallelism",
   "Disk parallelism"
  ],
  "answer": "Task parallelism",
  "explanation": "عمليات مختلفة على نفس البيانات = task parallelism. وأغلب البرامج بتستخدم النوعين.",
  "sort_order": 13
 },
 {
  "id": "demo-q-4-14",
  "quiz_id": "demo-quiz-os-4",
  "lesson": 4,
  "kind": "mcq",
  "question": "Who creates user threads?",
  "options": [
   "The programmer, using a threads library in the application code",
   "The BIOS",
   "The disk controller",
   "The printer"
  ],
  "answer": "The programmer, using a threads library in the application code",
  "explanation": "الـ user threads بيعملها المبرمج بـ threads library، أما الـ kernel threads فبيديرها الـ OS مباشرة.",
  "sort_order": 14
 },
 {
  "id": "demo-q-4-15",
  "quiz_id": "demo-quiz-os-4",
  "lesson": 4,
  "kind": "mcq",
  "question": "In the many-to-one model, many user threads are mapped to:",
  "options": [
   "A single kernel thread",
   "One kernel thread each",
   "Four kernel threads exactly",
   "No kernel thread"
  ],
  "answer": "A single kernel thread",
  "explanation": "Many-to-One: كل الـ user threads على kernel thread واحدة.",
  "sort_order": 15
 },
 {
  "id": "demo-q-4-16",
  "quiz_id": "demo-quiz-os-4",
  "lesson": 4,
  "kind": "mcq",
  "question": "In the many-to-one model, one user thread blocks while waiting for I/O. What happens?",
  "options": [
   "All the threads block",
   "Only that thread waits and the rest continue",
   "The computer reboots",
   "The kernel creates ten new threads"
  ],
  "answer": "All the threads block",
  "explanation": "لأن كلهم على kernel thread واحدة، لو اتحجزت الكل بيتحجز (تجربة ٥). ده عيب في الموديل ده.",
  "sort_order": 16
 },
 {
  "id": "demo-q-4-17",
  "quiz_id": "demo-quiz-os-4",
  "lesson": 4,
  "kind": "mcq",
  "question": "What is the main advantage of the one-to-one model?",
  "options": [
   "Threads can run in parallel on multicore CPUs, and a blocked thread does not stop the others",
   "It needs the fewest kernel threads",
   "It is the easiest model to build inside the OS",
   "It works only with one core"
  ],
  "answer": "Threads can run in parallel on multicore CPUs, and a blocked thread does not stop the others",
  "explanation": "كل user thread لها kernel thread: يعني true concurrency، ولو واحدة اتحجزت الباقي يكمّل.",
  "sort_order": 17
 },
 {
  "id": "demo-q-4-18",
  "quiz_id": "demo-quiz-os-4",
  "lesson": 4,
  "kind": "mcq",
  "question": "What is the cost of the one-to-one model?",
  "options": [
   "Creating kernel threads uses more memory and CPU overhead",
   "It cannot use multiple cores",
   "One blocked thread blocks all",
   "It needs a telephone line"
  ],
  "answer": "Creating kernel threads uses more memory and CPU overhead",
  "explanation": "كل kernel thread بتاخد ذاكرة وCPU overhead، فعدد الـ threads الكبير جداً ممكن يبقى مكلف.",
  "sort_order": 18
 },
 {
  "id": "demo-q-4-19",
  "quiz_id": "demo-quiz-os-4",
  "lesson": 4,
  "kind": "mcq",
  "question": "20 incoming calls are routed to 4 free customer service representatives as soon as any becomes free. Which model is this like?",
  "options": [
   "Many-to-many",
   "Many-to-one",
   "One-to-one",
   "None of them"
  ],
  "answer": "Many-to-many",
  "explanation": "المكالمات = user threads والممثلين = kernel threads، والتوزيع ديناميكي = Many-to-Many.",
  "sort_order": 19
 },
 {
  "id": "demo-q-4-20",
  "quiz_id": "demo-quiz-os-4",
  "lesson": 4,
  "kind": "mcq",
  "question": "Which model do modern systems such as Windows and Linux use?",
  "options": [
   "One-to-one",
   "Many-to-one",
   "No threads at all",
   "Batch model"
  ],
  "answer": "One-to-one",
  "explanation": "Windows و Linux بيستخدموا one-to-one. والـ many-to-one قليل الاستخدام حالياً.",
  "sort_order": 20
 },
 {
  "id": "demo-q-4-21",
  "quiz_id": "demo-quiz-os-4",
  "lesson": 4,
  "kind": "essay",
  "question": "Q1. Define a thread. What do the threads of one process share and what does each thread own privately? Give examples of traditional and modern processes.",
  "options": null,
  "answer": "Thread: أصغر وحدة بيجدولها الـ CPU، ووحدة تنفيذ جوه process. الـ process الواحدة فيها thread أو أكتر.\n\n • مشترك: code, data (وheap) و open files.\n• خاص بكل thread: Thread ID, program counter, registers, stack.\n\n Traditional process: thread واحد (مثال: Calculator). Modern process: أكتر من thread (مثال: المتصفح بيحمّل صفحة ويشغّل فيديو ويستقبل ضغطات المستخدم في نفس الوقت).\n\n كلمات مفتاحية: smallest unit of CPU scheduling – shared memory – PC/registers/stack – TID – single vs multiple threads",
  "explanation": null,
  "sort_order": 21
 },
 {
  "id": "demo-q-4-22",
  "quiz_id": "demo-quiz-os-4",
  "lesson": 4,
  "kind": "essay",
  "question": "Q2. Why do we use threads? Compare a process and a thread.",
  "options": null,
  "answer": "المشكلة: إنشاء process تقيل (نسخ page tables، ذاكرة منفصلة، bookkeeping). الحل: threads خفيفة بتشارك موارد الـ process، والتواصل بينها مباشر وسريع عبر الذاكرة المشتركة.\n\n الجانب | Process | Thread\n\n الذاكرة | address space منفصل | مشترك مع الـ process\n\n موارده | code, data, heap, files | stack, registers, PC\n\n الإنشاء | تقيل | خفيف\n\n التواصل | IPC بدعم الـ OS | متغيرات مشتركة\n\n لو ضرب | غالباً الباقي مبيتأثرش | الـ process كلها ممكن تقع\n\n كلمات مفتاحية: heavyweight vs lightweight – shared address space – IPC – crash impact",
  "explanation": null,
  "sort_order": 22
 },
 {
  "id": "demo-q-4-23",
  "quiz_id": "demo-quiz-os-4",
  "lesson": 4,
  "kind": "essay",
  "question": "Q3. Differentiate between concurrency and parallelism. Explain data and task parallelism and the challenges of multicore programming.",
  "options": null,
  "answer": "• Concurrency: على core واحد، threads بتتبدّل بسرعة فكلها بتتقدّم لكن واحدة بس في اللحظة.\n• Parallelism: على multicore، أكتر من thread بتتنفّذ فعلاً في نفس اللحظة.\n\n Data parallelism: نفس العملية على أجزاء من البيانات (جمع نصّين من array على core 0 وcore 1). Task parallelism: عمليات مختلفة (sort, average, draw graph). أغلب البرامج بتستخدم النوعين.\n\n التحديات: dividing work، balance، data splitting، data dependency، testing & debugging (race conditions).\n\n كلمات مفتاحية: interleaving – simultaneous – same operation / different operations – balance – dependency – race condition",
  "explanation": null,
  "sort_order": 23
 },
 {
  "id": "demo-q-5-1",
  "quiz_id": "demo-quiz-os-5",
  "lesson": 5,
  "kind": "mcq",
  "question": "Which component chooses the next process from the Ready Queue?",
  "options": [
   "The CPU scheduler",
   "The dispatcher",
   "The interrupt vector",
   "The device driver"
  ],
  "answer": "The CPU scheduler",
  "explanation": "الـ Scheduler هو المخ اللي بيختار. الـ Dispatcher بينفّذ التسليم بعد القرار.",
  "sort_order": 1
 },
 {
  "id": "demo-q-5-2",
  "quiz_id": "demo-quiz-os-5",
  "lesson": 5,
  "kind": "mcq",
  "question": "Which one is NOT a core function of the dispatcher?",
  "options": [
   "Choosing the process with the shortest burst",
   "Context switching",
   "Switching to user mode",
   "Jumping to the proper location in the user program"
  ],
  "answer": "Choosing the process with the shortest burst",
  "explanation": "وظايف الـ Dispatcher التلاتة: context switch، التحويل لـ user mode، والقفز لمكان الـ PC. الاختيار شغل الـ Scheduler.",
  "sort_order": 2
 },
 {
  "id": "demo-q-5-3",
  "quiz_id": "demo-quiz-os-5",
  "lesson": 5,
  "kind": "mcq",
  "question": "What is dispatch latency?",
  "options": [
   "The time the dispatcher needs to stop one process and start another",
   "The time a process waits in the ready queue",
   "The time between submission and the first response",
   "The length of one CPU burst"
  ],
  "answer": "The time the dispatcher needs to stop one process and start another",
  "explanation": "Dispatch latency = زمن التبديل بين عمليتين (وقت ضايع). مدة الانتظار في الطابور اسمها Waiting time.",
  "sort_order": 3
 },
 {
  "id": "demo-q-5-4",
  "quiz_id": "demo-quiz-os-5",
  "lesson": 5,
  "kind": "mcq",
  "question": "Which transition does NOT exist in the process state diagram?",
  "options": [
   "Ready → Waiting",
   "Ready → Running",
   "Running → Waiting",
   "Waiting → Ready"
  ],
  "answer": "Ready → Waiting",
  "explanation": "العملية الـ Ready مش شغالة على الـ CPU فمش هتطلب I/O. الطلب بيحصل وهي Running ← Waiting.",
  "sort_order": 4
 },
 {
  "id": "demo-q-5-5",
  "quiz_id": "demo-quiz-os-5",
  "lesson": 5,
  "kind": "mcq",
  "question": "Which process type has many very short CPU bursts?",
  "options": [
   "I/O-bound",
   "CPU-bound",
   "Batch only",
   "Real-time only"
  ],
  "answer": "I/O-bound",
  "explanation": "الـ I/O-bound (زي المحررات والـ GUI) bursts قصيرة كتير. الـ CPU-bound عكسها: bursts قليلة وطويلة.",
  "sort_order": 5
 },
 {
  "id": "demo-q-5-6",
  "quiz_id": "demo-quiz-os-5",
  "lesson": 5,
  "kind": "mcq",
  "question": "Which criterion measures the total time from submission to completion?",
  "options": [
   "Turnaround time",
   "Waiting time",
   "Response time",
   "Throughput"
  ],
  "answer": "Turnaround time",
  "explanation": "Turnaround = CT − AT. الـ Waiting هو الوقت في الـ ready queue بس، والـ Response لحد أول رد.",
  "sort_order": 6
 },
 {
  "id": "demo-q-5-7",
  "quiz_id": "demo-quiz-os-5",
  "lesson": 5,
  "kind": "mcq",
  "question": "Which pair of criteria should be MAXIMIZED?",
  "options": [
   "CPU utilization and throughput",
   "Turnaround and waiting time",
   "Response and waiting time",
   "Throughput and turnaround time"
  ],
  "answer": "CPU utilization and throughput",
  "explanation": "بنعظّم CPU utilization وthroughput، وبنقلّل turnaround وwaiting وresponse.",
  "sort_order": 7
 },
 {
  "id": "demo-q-5-8",
  "quiz_id": "demo-quiz-os-5",
  "lesson": 5,
  "kind": "mcq",
  "question": "How is waiting time calculated for a process?",
  "options": [
   "Turnaround time − Burst time",
   "Completion time − Arrival time",
   "First CPU time − Arrival time",
   "Burst time − Arrival time"
  ],
  "answer": "Turnaround time − Burst time",
  "explanation": "WT = TAT − BT. الاختيار التاني هو TAT نفسه، والتالت هو Response time.",
  "sort_order": 8
 },
 {
  "id": "demo-q-5-9",
  "quiz_id": "demo-quiz-os-5",
  "lesson": 5,
  "kind": "mcq",
  "question": "FCFS is managed with a FIFO queue and is:",
  "options": [
   "Non-preemptive",
   "Preemptive",
   "Preemptive only with aging",
   "Priority-based"
  ],
  "answer": "Non-preemptive",
  "explanation": "FCFS بتكمّل لآخرها ومحدّش بياخد منها الـ CPU. زي الطابور في السوبر ماركت.",
  "sort_order": 9
 },
 {
  "id": "demo-q-5-10",
  "quiz_id": "demo-quiz-os-5",
  "lesson": 5,
  "kind": "mcq",
  "question": "Which algorithm gives the minimum average waiting time?",
  "options": [
   "SJF / SRTF",
   "FCFS",
   "Round Robin",
   "MLQ"
  ],
  "answer": "SJF / SRTF",
  "explanation": "SJF/SRTF هو الـ Optimal في متوسط الانتظار، لكن بيحتاج معرفة طول الـ burst وبيجوّع الطويلة.",
  "sort_order": 10
 },
 {
  "id": "demo-q-5-11",
  "quiz_id": "demo-quiz-os-5",
  "lesson": 5,
  "kind": "mcq",
  "question": "What problem does aging solve?",
  "options": [
   "Starvation of low-priority processes",
   "The convoy effect",
   "High dispatch latency",
   "Race conditions"
  ],
  "answer": "Starvation of low-priority processes",
  "explanation": "Aging بيرفع أولوية اللي مستنية من زمان (مثلاً ننقص رقمها 1 كل 15 دقيقة) فمحدّش يتجوّع.",
  "sort_order": 11
 },
 {
  "id": "demo-q-5-12",
  "quiz_id": "demo-quiz-os-5",
  "lesson": 5,
  "kind": "mcq",
  "question": "In priority scheduling (as in the lecture), which process has the HIGHEST priority?",
  "options": [
   "The one with the smallest priority number",
   "The one with the largest priority number",
   "The one that arrived last",
   "The one with the longest burst"
  ],
  "answer": "The one with the smallest priority number",
  "explanation": "في المحاضرة: أصغر رقم = أعلى أولوية.",
  "sort_order": 12
 },
 {
  "id": "demo-q-5-13",
  "quiz_id": "demo-quiz-os-5",
  "lesson": 5,
  "kind": "mcq",
  "question": "If the time quantum of Round Robin becomes extremely large, RR behaves like:",
  "options": [
   "FCFS",
   "SJF",
   "Priority scheduling",
   "MLFQ"
  ],
  "answer": "FCFS",
  "explanation": "لو q أكبر من أي burst، كل process هتخلص في دورها من غير ما تتقاطع ← FCFS.",
  "sort_order": 13
 },
 {
  "id": "demo-q-5-14",
  "quiz_id": "demo-quiz-os-5",
  "lesson": 5,
  "kind": "mcq",
  "question": "With q = 10 ms and context-switch time s = 1 ms, the RR CPU efficiency is about:",
  "options": [
   "90.9%",
   "50%",
   "10%",
   "100%"
  ],
  "answer": "90.9%",
  "explanation": "Efficiency = q/(q+s) = 10/11 ≈ 90.9%.",
  "sort_order": 14
 },
 {
  "id": "demo-q-5-15",
  "quiz_id": "demo-quiz-os-5",
  "lesson": 5,
  "kind": "mcq",
  "question": "In MLFQ, where is a brand-new process placed?",
  "options": [
   "In the highest-priority queue (Q0)",
   "In the lowest-priority queue",
   "In a random queue",
   "In the queue that matches its burst length"
  ],
  "answer": "In the highest-priority queue (Q0)",
  "explanation": "أي process جديدة بتبدأ في Q0، وبتنزل لو استهلكت الـ quantum كله.",
  "sort_order": 15
 },
 {
  "id": "demo-q-5-16",
  "quiz_id": "demo-quiz-os-5",
  "lesson": 5,
  "kind": "mcq",
  "question": "Which scheduling design uses separate queues with a FIXED assignment of each process (used in embedded and real-time systems)?",
  "options": [
   "Multilevel Queue (MLQ)",
   "Multilevel Feedback Queue (MLFQ)",
   "SRTF",
   "FCFS"
  ],
  "answer": "Multilevel Queue (MLQ)",
  "explanation": "MLQ بتثبّت العملية في طابورها. MLFQ هي اللي بتنقلها حسب سلوكها.",
  "sort_order": 16
 },
 {
  "id": "demo-q-5-17",
  "quiz_id": "demo-quiz-os-5",
  "lesson": 5,
  "kind": "mcq",
  "question": "A CPU-bound job arrives first and runs for a very long time; many short jobs arrive right after it. Which algorithm suffers most from this?",
  "options": [
   "FCFS",
   "SRTF",
   "Round Robin",
   "Preemptive priority"
  ],
  "answer": "FCFS",
  "explanation": "ده الـ Convoy effect: القصيرة بتستنى ورا الطويلة في FCFS. باقي الخوارزميات بتقدر تقاطع أو تدّي كل واحدة دور.",
  "sort_order": 17
 },
 {
  "id": "demo-q-5-18",
  "quiz_id": "demo-quiz-os-5",
  "lesson": 5,
  "kind": "mcq",
  "question": "A time-sharing system with many users editing documents should mainly optimize:",
  "options": [
   "Response time",
   "Throughput only",
   "Turnaround of the longest job",
   "Idle CPU time"
  ],
  "answer": "Response time",
  "explanation": "الأنظمة التفاعلية المستخدم فيها مستني رد سريع ← Response time. الـ Batch هو اللي بيهتم بالـ throughput.",
  "sort_order": 18
 },
 {
  "id": "demo-q-5-19",
  "quiz_id": "demo-quiz-os-5",
  "lesson": 5,
  "kind": "mcq",
  "question": "Why is SJF hard to implement exactly in a real general-purpose scheduler?",
  "options": [
   "The length of the next CPU burst is not known in advance",
   "It needs a very large Gantt chart",
   "It cannot run more than 3 processes",
   "It requires a quantum"
  ],
  "answer": "The length of the next CPU burst is not known in advance",
  "explanation": "محدّش يعرف طول الـ burst الجاي، فبنعتمد على تقدير من التاريخ السابق.",
  "sort_order": 19
 },
 {
  "id": "demo-q-5-20",
  "quiz_id": "demo-quiz-os-5",
  "lesson": 5,
  "kind": "mcq",
  "question": "How can SRTF cause starvation?",
  "options": [
   "Short jobs keep arriving and the long job never gets the CPU",
   "The quantum is too small",
   "The dispatcher is slow",
   "Two processes wait for each other"
  ],
  "answer": "Short jobs keep arriving and the long job never gets the CPU",
  "explanation": "طول ما بتيجي عمليات أقصر من المتبقي للطويلة، الطويلة بتفضل تتأجّل. (الانتظار المتبادل ده Deadlock، موضوع تاني).",
  "sort_order": 20
 },
 {
  "id": "demo-q-5-21",
  "quiz_id": "demo-quiz-os-5",
  "lesson": 5,
  "kind": "essay",
  "question": "Q1. Differentiate between the CPU scheduler and the dispatcher. List the four points at which scheduling decisions may be made, and compare preemptive and non-preemptive scheduling.",
  "options": null,
  "answer": "Scheduler: بيختار process من الـ Ready Queue (القرار). Dispatcher: بيدّي الـ CPU فعلاً للمختارة، ووظايفه: context switch (حفظ وتحميل الـ PCB)، التحويل لـ user mode، والقفز لمكان الـ PC. الزمن بتاعه = dispatch latency.\n\n نقاط القرار: 1) Running ← Waiting 2) Running ← Ready 3) Waiting ← Ready 4) Termination. لو القرار بيحصل في 1 و4 بس ← non-preemptive.\n\n الجانب | Non-preemptive | Preemptive\n\n التحكم | العملية تكمّل لحد ما تخلص أو تستنى | الـ OS يسحب الـ CPU\n\n الاستجابة | ضعيفة للتفاعلي | ممتازة\n\n Overhead | قليل | أعلى\n\n البيانات المشتركة | أأمن | تحتاج locks\n\n أمثلة | MS-DOS | Windows 10/11, Linux, macOS\n\n كلمات مفتاحية: ready queue – context switch – user mode – PC – dispatch latency – preemption",
  "explanation": null,
  "sort_order": 21
 },
 {
  "id": "demo-q-5-22",
  "quiz_id": "demo-quiz-os-5",
  "lesson": 5,
  "kind": "essay",
  "question": "Q2. List the five scheduling criteria and state which should be maximized and which minimized. Why can't we optimize all of them at once? Give an example of a system that prefers response time and one that prefers throughput.",
  "options": null,
  "answer": "• CPU utilization: نسبة انشغال الـ CPU (عظّم).\n• Throughput: عدد العمليات المنتهية في الوحدة (عظّم).\n• Turnaround: من التسليم للانتهاء (قلّل).\n• Waiting: الوقت في الـ ready queue (قلّل).\n• Response: من التسليم لأول رد (قلّل).\n\n التعارض: مثلاً RR بتحسّن Response لكن بتزوّد context switches فبتقلّل الـ throughput والـ utilization. SJF بتحسّن WT لكن بتأجّل الطويلة.\n\n أمثلة: نظام تفاعلي (Desktop/Time-sharing) ← Response time. نظام Batch (مرتبات بالليل) ← Throughput.\n\n كلمات مفتاحية: maximize vs minimize – trade-off – interactive vs batch",
  "explanation": null,
  "sort_order": 22
 },
 {
  "id": "demo-q-5-23",
  "quiz_id": "demo-quiz-os-5",
  "lesson": 5,
  "kind": "essay",
  "question": "Q3. (Problem) Processes: P1(AT 0, BT 7), P2(AT 2, BT 4), P3(AT 4, BT 1), P4(AT 5, BT 4). Draw the Gantt chart and compute the average waiting time for: (a) FCFS, (b) non-preemptive SJF, (c) SRTF.",
  "options": null,
  "answer": "(a) FCFS: P1(0-7) P2(7-11) P3(11-12) P4(12-16). WT: P1=0، P2=5، P3=7، P4=7 ← 19/4 = 4.75.\n\n (b) SJF: P1(0-7)، وعند 7 الجاهزين P2(4) وP3(1) وP4(4) فيتختار P3. الشارت: P1(0-7) P3(7-8) P2(8-12) P4(12-16). WT: P1=0، P3=3، P2=6، P4=7 ← 16/4 = 4.0.\n\n (c) SRTF: P1(0-2) P2(2-4) P3(4-5) P2(5-7) P4(7-11) P1(11-16). WT: P1=16−0−7=9، P2=7−2−4=1، P3=5−4−1=0، P4=11−5−4=2 ← 12/4 = 3.0.\n\n الخلاصة: SRTF < SJF < FCFS في متوسط الانتظار، وده متوقع لأن SJF/SRTF Optimal.\n\n كلمات مفتاحية: Gantt – WT = TAT − BT – shortest remaining – preemption",
  "explanation": null,
  "sort_order": 23
 },
 {
  "id": "demo-q-6-1",
  "quiz_id": "demo-quiz-os-6",
  "lesson": 6,
  "kind": "mcq",
  "question": "What is a race condition?",
  "options": [
   "Several processes access and change the same data concurrently and the result depends on the order of access",
   "A process that runs faster than all others",
   "Two processes waiting for each other forever",
   "A scheduling algorithm that favors short jobs"
  ],
  "answer": "Several processes access and change the same data concurrently and the result depends on the order of access",
  "explanation": "Race condition = وصول متزامن لبيانات مشتركة والنتيجة بتتحدد بالترتيب. (الانتظار المتبادل للأبد ده Deadlock).",
  "sort_order": 1
 },
 {
  "id": "demo-q-6-2",
  "quiz_id": "demo-quiz-os-6",
  "lesson": 6,
  "kind": "mcq",
  "question": "Which of these is NOT one of the three key elements of a race condition?",
  "options": [
   "A very large amount of memory",
   "Shared data",
   "Concurrent access",
   "The order of execution affects the result"
  ],
  "answer": "A very large amount of memory",
  "explanation": "العناصر التلاتة: shared data + concurrent access + الترتيب بيغيّر النتيجة. حجم الذاكرة ملوش علاقة.",
  "sort_order": 2
 },
 {
  "id": "demo-q-6-3",
  "quiz_id": "demo-quiz-os-6",
  "lesson": 6,
  "kind": "mcq",
  "question": "Why is count++ NOT atomic?",
  "options": [
   "It is made of three steps: load, add, store",
   "It is a single hardware instruction",
   "It only works on integers",
   "It needs the kernel mode bit"
  ],
  "answer": "It is made of three steps: load, add, store",
  "explanation": "count++ = LOAD ثم ADD ثم STORE. الخطوات دي ممكن تتداخل مع خطوات count-- فيضيع تحديث.",
  "sort_order": 3
 },
 {
  "id": "demo-q-6-4",
  "quiz_id": "demo-quiz-os-6",
  "lesson": 6,
  "kind": "mcq",
  "question": "In the lecture timeline, count starts at 5, then the Producer and Consumer interleave as shown. What is the final value of count?",
  "options": [
   "4",
   "5",
   "6",
   "0"
  ],
  "answer": "4",
  "explanation": "المنتج كتب 6 وبعده المستهلك كتب 4 (من reg2 اللي قراها قبل كده) ← النتيجة 4 بدل 5.",
  "sort_order": 4
 },
 {
  "id": "demo-q-6-5",
  "quiz_id": "demo-quiz-os-6",
  "lesson": 6,
  "kind": "mcq",
  "question": "What is a critical section?",
  "options": [
   "Code that accesses shared data",
   "The most important function in a program",
   "Memory reserved for the kernel",
   "A section that must run in kernel mode"
  ],
  "answer": "Code that accesses shared data",
  "explanation": "الـ Critical section هي الكود اللي بيلمس بيانات مشتركة ولازم يتحمى.",
  "sort_order": 5
 },
 {
  "id": "demo-q-6-6",
  "quiz_id": "demo-quiz-os-6",
  "lesson": 6,
  "kind": "mcq",
  "question": "What is the correct order of the sections in the general structure of a process?",
  "options": [
   "Entry, critical, exit, remainder",
   "Critical, entry, remainder, exit",
   "Remainder, critical, entry, exit",
   "Entry, remainder, critical, exit"
  ],
  "answer": "Entry, critical, exit, remainder",
  "explanation": "الترتيب: Entry ← Critical ← Exit ← Remainder (وبعدين الدورة تتكرر).",
  "sort_order": 6
 },
 {
  "id": "demo-q-6-7",
  "quiz_id": "demo-quiz-os-6",
  "lesson": 6,
  "kind": "mcq",
  "question": "Which set contains the three requirements for a valid critical-section solution?",
  "options": [
   "Mutual exclusion, progress, bounded waiting",
   "Mutual exclusion, hold and wait, circular wait",
   "Atomicity, speed, fairness",
   "Progress, preemption, aging"
  ],
  "answer": "Mutual exclusion, progress, bounded waiting",
  "explanation": "الشروط التلاتة: Mutual Exclusion, Progress, Bounded Waiting. (Hold and wait وcircular wait من شروط الـ Deadlock).",
  "sort_order": 7
 },
 {
  "id": "demo-q-6-8",
  "quiz_id": "demo-quiz-os-6",
  "lesson": 6,
  "kind": "mcq",
  "question": "What does the bounded waiting requirement guarantee?",
  "options": [
   "A limit on how many times others can enter before a waiting process gets in",
   "That the critical section is always free",
   "That only one process exists",
   "That no process is ever blocked"
  ],
  "answer": "A limit on how many times others can enter before a waiting process gets in",
  "explanation": "Bounded waiting = في حد أقصى لعدد مرات دخول الآخرين قبل دورك، يعني مفيش Starvation.",
  "sort_order": 8
 },
 {
  "id": "demo-q-6-9",
  "quiz_id": "demo-quiz-os-6",
  "lesson": 6,
  "kind": "mcq",
  "question": "What does acquire() do in a mutex lock?",
  "options": [
   "Waits if the lock is not available, then takes it",
   "Releases the lock",
   "Creates a new process",
   "Increments a counting semaphore"
  ],
  "answer": "Waits if the lock is not available, then takes it",
  "explanation": "acquire() بتستنى لو القفل مش متاح وبعدين بتمسكه. release() هي اللي بتحرّره.",
  "sort_order": 9
 },
 {
  "id": "demo-q-6-10",
  "quiz_id": "demo-quiz-os-6",
  "lesson": 6,
  "kind": "mcq",
  "question": "Why must acquire() and release() themselves be atomic?",
  "options": [
   "Otherwise two threads may pass the while loop together and both enter",
   "To make the lock faster",
   "To avoid using memory",
   "Because they are system calls"
  ],
  "answer": "Otherwise two threads may pass the while loop together and both enter",
  "explanation": "لو الاتنين عدّوا الـ while (!available) مع بعض قبل ما حد يكتب available = false هيدخلوا الاتنين.",
  "sort_order": 10
 },
 {
  "id": "demo-q-6-11",
  "quiz_id": "demo-quiz-os-6",
  "lesson": 6,
  "kind": "mcq",
  "question": "A spinlock is a mutex that:",
  "options": [
   "Busy-waits instead of giving up the CPU",
   "Blocks the thread and switches context",
   "Counts up to N",
   "Only works on single-core CPUs"
  ],
  "answer": "Busy-waits instead of giving up the CPU",
  "explanation": "الـ Spinlock بيلف في مكانه (busy waiting) بدل ما يسيب الـ CPU.",
  "sort_order": 11
 },
 {
  "id": "demo-q-6-12",
  "quiz_id": "demo-quiz-os-6",
  "lesson": 6,
  "kind": "mcq",
  "question": "According to the rule of thumb in the lecture, a spinlock is appropriate if the lock is held for less than:",
  "options": [
   "Two context switches",
   "One second",
   "One page fault",
   "The time quantum of the scheduler"
  ],
  "answer": "Two context switches",
  "explanation": "لو القفل هيتمسك أقل من وقت context switchين، اللف أرخص من التبديل.",
  "sort_order": 12
 },
 {
  "id": "demo-q-6-13",
  "quiz_id": "demo-quiz-os-6",
  "lesson": 6,
  "kind": "mcq",
  "question": "In a semaphore, wait() is also called:",
  "options": [
   "P",
   "V",
   "S",
   "Q"
  ],
  "answer": "P",
  "explanation": "wait = P (تنقيص أو استنى)، وsignal = V (زوّد وصحّي مستني).",
  "sort_order": 13
 },
 {
  "id": "demo-q-6-14",
  "quiz_id": "demo-quiz-os-6",
  "lesson": 6,
  "kind": "mcq",
  "question": "To use a binary semaphore for mutual exclusion, its initial value should be:",
  "options": [
   "1",
   "0",
   "2",
   "-1"
  ],
  "answer": "1",
  "explanation": "القيمة 1 = القفل متاح. أول wait بتخلّيها 0 وتدخل، والتانية بتتبلوك.",
  "sort_order": 14
 },
 {
  "id": "demo-q-6-15",
  "quiz_id": "demo-quiz-os-6",
  "lesson": 6,
  "kind": "mcq",
  "question": "To force statement S1 (in P1) to run before S2 (in P2) using a semaphore, its initial value should be:",
  "options": [
   "0",
   "1",
   "2",
   "The number of processes"
  ],
  "answer": "0",
  "explanation": "بنبدأ بـ 0 عشان P2 لما تعمل wait() تتبلوك لحد ما P1 تعمل signal() بعد S1.",
  "sort_order": 15
 },
 {
  "id": "demo-q-6-16",
  "quiz_id": "demo-quiz-os-6",
  "lesson": 6,
  "kind": "mcq",
  "question": "A counting semaphore is best suited to control:",
  "options": [
   "A pool of identical resources, such as 5 printers",
   "A single lock",
   "The order of two statements only",
   "A race-free counter"
  ],
  "answer": "A pool of identical resources, such as 5 printers",
  "explanation": "بنبدأه بعدد الموارد المتاحة (مثلاً 5 طابعات). كل wait بتاخد واحدة وكل signal بترجّع واحدة.",
  "sort_order": 16
 },
 {
  "id": "demo-q-6-17",
  "quiz_id": "demo-quiz-os-6",
  "lesson": 6,
  "kind": "mcq",
  "question": "Which feature does a binary semaphore have that a basic mutex lock does not?",
  "options": [
   "It can be used for ordering/synchronization, not only mutual exclusion",
   "It never blocks",
   "It cannot be misused",
   "It is always faster"
  ],
  "answer": "It can be used for ordering/synchronization, not only mutual exclusion",
  "explanation": "الـ semaphore بيدعم الـ ordering (زي مثال S1 قبل S2) وبيدعم blocking مع queue.",
  "sort_order": 17
 },
 {
  "id": "demo-q-6-18",
  "quiz_id": "demo-quiz-os-6",
  "lesson": 6,
  "kind": "mcq",
  "question": "What is a contended lock?",
  "options": [
   "A lock that a thread has to wait for because another thread holds it",
   "A lock that is free",
   "A lock used by one thread only",
   "A lock stored on disk"
  ],
  "answer": "A lock that a thread has to wait for because another thread holds it",
  "explanation": "Contended = في thread اتحجزت عشان غيرها ماسك القفل. Uncontended = متاح فوراً.",
  "sort_order": 18
 },
 {
  "id": "demo-q-6-19",
  "quiz_id": "demo-quiz-os-6",
  "lesson": 6,
  "kind": "mcq",
  "question": "Two threads each execute balance = balance + 100 with no synchronization, starting from balance = 0. What results are possible?",
  "options": [
   "100 or 200",
   "Only 200",
   "Only 100",
   "The program always crashes"
  ],
  "answer": "100 or 200",
  "explanation": "لو الاتنين قروا 0 قبل ما حد يكتب هيكتبوا 100 (تحديث ضايع). لو اتنفّذوا بالتتابع هتبقى 200.",
  "sort_order": 19
 },
 {
  "id": "demo-q-6-20",
  "quiz_id": "demo-quiz-os-6",
  "lesson": 6,
  "kind": "mcq",
  "question": "Several threads only READ a shared table and none of them writes. Is there a race condition?",
  "options": [
   "No, read-only access is safe",
   "Yes, always",
   "Yes, but only on multicore",
   "Only if the table is big"
  ],
  "answer": "No, read-only access is safe",
  "explanation": "مش كل وصول متزامن Race. المشكلة بتحصل لما واحد على الأقل بيكتب والباقي بيقرا أو بيكتب.",
  "sort_order": 20
 },
 {
  "id": "demo-q-6-21",
  "quiz_id": "demo-quiz-os-6",
  "lesson": 6,
  "kind": "essay",
  "question": "Q1. Define a race condition and name its three key elements. Using the Producer–Consumer example (count = 5), show step by step how count can end up as 4. Is every concurrent access a race condition?",
  "options": null,
  "answer": "Race condition: عدة عمليات بتوصل لنفس البيانات ومعدلاها في نفس الوقت، والنتيجة بتتوقف على ترتيب الوصول (الأسرع بيكسب).\n\n العناصر: Shared data، Concurrent access، وترتيب التنفيذ بيغيّر النتيجة.\n\n التتبع: count++ = LOAD/ADD/STORE وcount-- = LOAD/SUB/STORE.\n\n • T0: Producer reg1 = 5. T1: reg1 = 6.\n• T2: Consumer reg2 = 5 (لسه 5!). T3: reg2 = 4.\n• T4: Producer يكتب count = 6. T5: Consumer يكتب count = 4 ❌ والصح 5.\n\n مش كل وصول متزامن Race: لو كل الـ threads بتقرا بس (read-only) مفيش مشكلة. المشكلة لو واحد على الأقل بيكتب.\n\n كلمات مفتاحية: shared data – concurrent – order – load/add/store – lost update – read-only is safe",
  "explanation": null,
  "sort_order": 21
 },
 {
  "id": "demo-q-6-22",
  "quiz_id": "demo-quiz-os-6",
  "lesson": 6,
  "kind": "essay",
  "question": "Q2. Describe the critical-section problem and its general structure. State the three requirements of a valid solution and give an example of a solution that violates each one.",
  "options": null,
  "answer": "المشكلة: الكود اللي بيلمس بيانات مشتركة (critical section) لازم عملية واحدة بس تنفّذه في المرة. الهيكل: Entry ← Critical ← Exit ← Remainder.\n\n الشرط | المعنى | مثال انتهاك\n\n Mutual Exclusion | واحدة بس جوه الـ C.S. | قفل بيسمح بدخول اتنين (semaphore بقيمة 2)\n\n Progress | الـ C.S. فاضي ← قرار من غير تأجيل، وعملية في remainder متمنعش غيرها | عملية في الـ remainder section ماسكة الدور وبتمنع غيرها\n\n Bounded Waiting | حد أقصى لعدد مرات تخطّي العملية المنتظرة | عملية بتدخل 1000 مرة وغيرها مستني للأبد\n\n كلمات مفتاحية: entry/critical/exit/remainder – mutual exclusion – progress – bounded waiting",
  "explanation": null,
  "sort_order": 22
 },
 {
  "id": "demo-q-6-23",
  "quiz_id": "demo-quiz-os-6",
  "lesson": 6,
  "kind": "essay",
  "question": "Q3. (Problem) count = 10. The Producer runs count++ and the Consumer runs count-- (each is load, modify, store). List all possible final values of count and give an interleaving that produces each one.",
  "options": null,
  "answer": "الاحتمالات: 10 أو 9 أو 11.\n\n • 10 (صح): التتابع الكامل: Producer كله ثم Consumer كله (أو العكس).\n\n • 9: P: load(10), add(11) ← C: load(10), sub(9) ← P: store(11) ← C: store(9). الـ Consumer بيكتب آخر حاجة فتضيع زيادة الـ Producer.\n\n • 11: نفس التداخل لكن Producer بيكتب آخر حاجة: ... C: store(9) ← P: store(11).\n\n الصح لازم يبقى 10 (زوّدنا وقلّلنا واحد). النتايج 9 و11 دليل على lost update.\n\n كلمات مفتاحية: interleaving – last writer wins – lost update – 9, 10, 11",
  "explanation": null,
  "sort_order": 23
 },
 {
  "id": "demo-q-7-1",
  "quiz_id": "demo-quiz-os-7",
  "lesson": 7,
  "kind": "mcq",
  "question": "Which definition describes a deadlock?",
  "options": [
   "Every process in a set waits for an event that only another process in the set can cause",
   "One process is never given the CPU",
   "Two processes write to the same variable",
   "A process uses more memory than available"
  ],
  "answer": "Every process in a set waits for an event that only another process in the set can cause",
  "explanation": "Deadlock = كل عملية في المجموعة مستنية حدث لا يقدر يعمله غير عملية تانية في المجموعة نفسها، فمحدّش يتحرك.",
  "sort_order": 1
 },
 {
  "id": "demo-q-7-2",
  "quiz_id": "demo-quiz-os-7",
  "lesson": 7,
  "kind": "mcq",
  "question": "In which order does a process use a resource?",
  "options": [
   "Request, use, release",
   "Use, request, release",
   "Release, request, use",
   "Request, release, use"
  ],
  "answer": "Request, use, release",
  "explanation": "الترتيب: Request ← Use ← Release.",
  "sort_order": 2
 },
 {
  "id": "demo-q-7-3",
  "quiz_id": "demo-quiz-os-7",
  "lesson": 7,
  "kind": "mcq",
  "question": "Which set lists the four necessary (Coffman) conditions for deadlock?",
  "options": [
   "Mutual exclusion, hold and wait, no preemption, circular wait",
   "Mutual exclusion, progress, bounded waiting, aging",
   "Hold and wait, starvation, preemption, safe state",
   "Circular wait, convoy, aging, atomicity"
  ],
  "answer": "Mutual exclusion, hold and wait, no preemption, circular wait",
  "explanation": "شروط Coffman الأربعة: Mutual Exclusion, Hold and Wait, No Preemption, Circular Wait.",
  "sort_order": 3
 },
 {
  "id": "demo-q-7-4",
  "quiz_id": "demo-quiz-os-7",
  "lesson": 7,
  "kind": "mcq",
  "question": "What does the Hold and Wait condition mean?",
  "options": [
   "A process holds a resource while waiting for additional resources held by others",
   "A process waits without holding anything",
   "A resource is shared by everybody",
   "The OS takes resources away"
  ],
  "answer": "A process holds a resource while waiting for additional resources held by others",
  "explanation": "ماسكة مورد وطالبة تاني ماسكه غيرها. لو طلبت وهي مش ماسكة حاجة مفيش hold and wait.",
  "sort_order": 4
 },
 {
  "id": "demo-q-7-5",
  "quiz_id": "demo-quiz-os-7",
  "lesson": 7,
  "kind": "mcq",
  "question": "What does the No Preemption condition mean?",
  "options": [
   "A resource can be released only voluntarily by the process holding it, after it finishes its task",
   "A resource can be taken back at any time",
   "Processes cannot be created",
   "Only the kernel can hold resources"
  ],
  "answer": "A resource can be released only voluntarily by the process holding it, after it finishes its task",
  "explanation": "المورد مبيتحرّرش غير بإرادة اللي ماسكه بعد ما يخلص شغله.",
  "sort_order": 5
 },
 {
  "id": "demo-q-7-6",
  "quiz_id": "demo-quiz-os-7",
  "lesson": 7,
  "kind": "mcq",
  "question": "In a resource-allocation graph, an edge from process Pi to resource Rj represents:",
  "options": [
   "A request: Pi is waiting for an instance of Rj",
   "An assignment: Pi holds Rj",
   "A release of Rj",
   "A cycle"
  ],
  "answer": "A request: Pi is waiting for an instance of Rj",
  "explanation": "Pi ← Rj = request. وRj ← Pi = assignment (Pi ماسكة instance).",
  "sort_order": 6
 },
 {
  "id": "demo-q-7-7",
  "quiz_id": "demo-quiz-os-7",
  "lesson": 7,
  "kind": "mcq",
  "question": "If a resource-allocation graph contains NO cycle, then:",
  "options": [
   "There is no deadlock",
   "There is certainly a deadlock",
   "A deadlock is possible",
   "The system is unsafe"
  ],
  "answer": "There is no deadlock",
  "explanation": "مفيش cycle ← مفيش deadlock (حتى لو الموارد متعددة).",
  "sort_order": 7
 },
 {
  "id": "demo-q-7-8",
  "quiz_id": "demo-quiz-os-7",
  "lesson": 7,
  "kind": "mcq",
  "question": "A cycle exists in a graph where every resource has exactly one instance. The result is:",
  "options": [
   "Deadlock for sure",
   "No deadlock",
   "Maybe a deadlock",
   "Starvation only"
  ],
  "answer": "Deadlock for sure",
  "explanation": "مع instance واحد لكل مورد، الـ cycle معناه deadlock أكيد.",
  "sort_order": 8
 },
 {
  "id": "demo-q-7-9",
  "quiz_id": "demo-quiz-os-7",
  "lesson": 7,
  "kind": "mcq",
  "question": "A cycle exists but some resources have several instances. The system:",
  "options": [
   "May or may not be deadlocked; more analysis is needed",
   "Is surely deadlocked",
   "Is surely safe",
   "Is surely starving"
  ],
  "answer": "May or may not be deadlocked; more analysis is needed",
  "explanation": "الـ cycle شرط لازم لكن مش كافي مع الـ instances المتعددة.",
  "sort_order": 9
 },
 {
  "id": "demo-q-7-10",
  "quiz_id": "demo-quiz-os-7",
  "lesson": 7,
  "kind": "mcq",
  "question": "Which one is NOT one of the four approaches to handle deadlocks in the lecture?",
  "options": [
   "Context switching",
   "Prevention",
   "Avoidance",
   "Detection and recovery"
  ],
  "answer": "Context switching",
  "explanation": "الطرق: Prevention, Avoidance, Detection & Recovery، وIgnore (ostrich). الـ context switching ملوش علاقة.",
  "sort_order": 10
 },
 {
  "id": "demo-q-7-11",
  "quiz_id": "demo-quiz-os-7",
  "lesson": 7,
  "kind": "mcq",
  "question": "Which approach do most general-purpose operating systems use for deadlocks?",
  "options": [
   "Ignore it (ostrich)",
   "Prevention of mutual exclusion",
   "Always rollback",
   "Banker-style detection every second"
  ],
  "answer": "Ignore it (ostrich)",
  "explanation": "أغلب الأنظمة العامة بتتجاهل المشكلة، فالمبرمج هو اللي لازم ينتبه (مثلاً lock ordering).",
  "sort_order": 11
 },
 {
  "id": "demo-q-7-12",
  "quiz_id": "demo-quiz-os-7",
  "lesson": 7,
  "kind": "mcq",
  "question": "Requiring every process to request all its resources before it begins execution breaks which condition?",
  "options": [
   "Hold and Wait",
   "Mutual Exclusion",
   "No Preemption",
   "Circular Wait"
  ],
  "answer": "Hold and Wait",
  "explanation": "لو أخدت كل حاجة مرة واحدة، مبتبقاش ماسكة حاجة وطالبة غيرها ← Hold and Wait اتكسر.",
  "sort_order": 12
 },
 {
  "id": "demo-q-7-13",
  "quiz_id": "demo-quiz-os-7",
  "lesson": 7,
  "kind": "mcq",
  "question": "Imposing a total order on resource types and requesting them in increasing order breaks which condition?",
  "options": [
   "Circular Wait",
   "Hold and Wait",
   "Mutual Exclusion",
   "No Preemption"
  ],
  "answer": "Circular Wait",
  "explanation": "الترتيب بيمنع تكوّن دايرة انتظار ← Circular Wait.",
  "sort_order": 13
 },
 {
  "id": "demo-q-7-14",
  "quiz_id": "demo-quiz-os-7",
  "lesson": 7,
  "kind": "mcq",
  "question": "Which two methods does the lecture list for recovering from a deadlock?",
  "options": [
   "Process termination and resource preemption",
   "Aging and priority inversion",
   "Spinlocks and semaphores",
   "Paging and swapping"
  ],
  "answer": "Process termination and resource preemption",
  "explanation": "Recovery: إنهاء عمليات (Process Termination) أو سحب موارد (Resource Preemption).",
  "sort_order": 14
 },
 {
  "id": "demo-q-7-15",
  "quiz_id": "demo-quiz-os-7",
  "lesson": 7,
  "kind": "mcq",
  "question": "Which is NOT one of the three issues that must be addressed in resource preemption?",
  "options": [
   "Dispatch latency",
   "Selecting a victim",
   "Rollback",
   "Starvation"
  ],
  "answer": "Dispatch latency",
  "explanation": "المشاكل التلاتة: Selecting a victim، Rollback، Starvation.",
  "sort_order": 15
 },
 {
  "id": "demo-q-7-16",
  "quiz_id": "demo-quiz-os-7",
  "lesson": 7,
  "kind": "mcq",
  "question": "In the traffic-jam analogy, how is the deadlock resolved?",
  "options": [
   "One car backs up (preempt resources and roll back)",
   "All cars drive forward at once",
   "The road is widened",
   "The cars swap drivers"
  ],
  "answer": "One car backs up (preempt resources and roll back)",
  "explanation": "رجوع عربية لورا = preemption + rollback. وممكن عربيات كتير ترجع، وممكن Starvation.",
  "sort_order": 16
 },
 {
  "id": "demo-q-7-17",
  "quiz_id": "demo-quiz-os-7",
  "lesson": 7,
  "kind": "mcq",
  "question": "Why can mutual exclusion NOT be broken for a printer?",
  "options": [
   "A printer is non-sharable; two jobs interleaved would be garbage",
   "Printers are consumable resources",
   "Printers are always preemptable",
   "Printers have many instances"
  ],
  "answer": "A printer is non-sharable; two jobs interleaved would be garbage",
  "explanation": "الـ printer non-sharable. الموارد Sharable بس (زي ملفات read-only) هي اللي ينفع تتشارك.",
  "sort_order": 17
 },
 {
  "id": "demo-q-7-18",
  "quiz_id": "demo-quiz-os-7",
  "lesson": 7,
  "kind": "mcq",
  "question": "What are the drawbacks of breaking Hold and Wait by requesting all resources up front?",
  "options": [
   "Low resource utilization and possible starvation",
   "It needs more RAM only",
   "It breaks mutual exclusion",
   "It increases context switches only"
  ],
  "answer": "Low resource utilization and possible starvation",
  "explanation": "بتمسك موارد من أول لحظة حتى لو هتحتاجها متأخر ← استغلال ضعيف، والعملية اللي محتاجة كتير ممكن متلاقيش كلهم مع بعض ← starvation.",
  "sort_order": 18
 },
 {
  "id": "demo-q-7-19",
  "quiz_id": "demo-quiz-os-7",
  "lesson": 7,
  "kind": "mcq",
  "question": "Resource order: tape drive = 1, disk drive = 5, printer = 12. Which request sequence violates the ordering rule?",
  "options": [
   "Disk, then tape",
   "Tape, then disk",
   "Tape, then printer",
   "Disk, then printer"
  ],
  "answer": "Disk, then tape",
  "explanation": "القاعدة: ترتيب تصاعدي. الـ disk (5) قبل الـ tape (1) ينزل في الرقم ← ممنوع.",
  "sort_order": 19
 },
 {
  "id": "demo-q-7-20",
  "quiz_id": "demo-quiz-os-7",
  "lesson": 7,
  "kind": "mcq",
  "question": "What is the difference between deadlock and starvation?",
  "options": [
   "In deadlock the whole set is stuck for good; in starvation one process is delayed indefinitely",
   "They are the same thing",
   "Starvation needs a cycle, deadlock does not",
   "Deadlock only affects the CPU"
  ],
  "answer": "In deadlock the whole set is stuck for good; in starvation one process is delayed indefinitely",
  "explanation": "Deadlock: المجموعة كلها واقفة للأبد. Starvation: عملية واحدة (أو أكتر) بتتأجل باستمرار والباقي شغال.",
  "sort_order": 20
 },
 {
  "id": "demo-q-7-21",
  "quiz_id": "demo-quiz-os-7",
  "lesson": 7,
  "kind": "essay",
  "question": "Q1. Define deadlock and explain the system model (resource types, instances, request–use–release). State the four necessary conditions with a short example. How is deadlock different from starvation?",
  "options": null,
  "answer": "Deadlock: كل process في مجموعة مستنية حدث لا يقدر يسببه إلا process تانية في نفس المجموعة، فمحدّش يكمل.\n\n System model: موارد محدودة R1…Rm، كل نوع Ri له Wi instances. الـ process بتطلب (Request) وتستخدم (Use) وتحرّر (Release).\n\n الشرط | المعنى\n\n Mutual Exclusion | مورد لواحدة بس في المرة\n\n Hold and Wait | ماسكة مورد وبتستنى تاني\n\n No Preemption | المورد مبيتسحبش بالقوة\n\n Circular Wait | دايرة انتظار\n\n مثال: P1 ماسكة الطابعة وطالبة الـ scanner، وP2 ماسكة الـ scanner وطالبة الطابعة. الأربع شروط متحققين.\n\n الفرق عن Starvation: في Deadlock المجموعة كلها واقفة للأبد. في Starvation عملية (أو أكتر) بتتأجل كتير والباقي شغال.\n\n كلمات مفتاحية: waiting for event from the set – request/use/release – four conditions – starvation",
  "explanation": null,
  "sort_order": 21
 },
 {
  "id": "demo-q-7-22",
  "quiz_id": "demo-quiz-os-7",
  "lesson": 7,
  "kind": "essay",
  "question": "Q2. Explain the notation of a resource-allocation graph. Describe how to decide whether a graph shows a deadlock in three cases: no cycle, cycle with single-instance resources, and cycle with multi-instance resources. Why is a cycle necessary but not sufficient?",
  "options": null,
  "answer": "الرسم: دواير = processes، مربعات = resource types (كل نقطة instance). سهم Pi ← Rj = request. سهم Rj ← Pi = assignment.\n\n الحالة | النتيجة\n\n مفيش cycle | مفيش deadlock\n\n cycle + كل مورد instance واحد | deadlock أكيد\n\n cycle + instances متعددة | ممكن، ومحتاج تحليل\n\n ليه مش كافي؟ لو عملية خارج الـ cycle ماسكة instance وهتخلّص وتحرّرها، العملية اللي في الـ cycle تاخدها والـ cycle يتفك. (مثال: R1 وR2 بـ instancesين، P2 وP4 مش مستنيين).\n\n كلمات مفتاحية: request edge – assignment edge – cycle – single vs multiple instances – necessary not sufficient",
  "explanation": null,
  "sort_order": 22
 },
 {
  "id": "demo-q-7-23",
  "quiz_id": "demo-quiz-os-7",
  "lesson": 7,
  "kind": "essay",
  "question": "Q3. (Problem) Resource-Allocation Graph (1): R1 has 4 instances (two assigned: one to P1 and one to P2). R2 has 1 instance assigned to P3. R3 has 2 instances, both assigned to P2. Requests: P2 requests R2, P3 requests R3. Describe the graph, find any cycle, and decide if there is a deadlock.",
  "options": null,
  "answer": "وصف: P1 ماسكة R1 (ومش بتطلب حاجة). P2 ماسكة R1 والاتنين instances بتوع R3، وطالبة R2. P3 ماسكة R2 وطالبة R3.\n\n Cycle: نعم: P2 ← R2 ← P3 ← R3 ← P2.\n\n Deadlock؟ نعم (P2 وP3): R2 له instance واحد ماسكه P3. وR3 له instancesين الاتنين ماسكهم P2 فمفيش حاجة فاضية تدّيها لـ P3. P2 مستنية P3 وP3 مستنية P2، ومحدّش خارج الـ cycle هيحرّر حاجة محتاجينها (P1 بتخلّص وبتحرّر R1 بس ده مش المورد المطلوب).\n\n ملحوظة: لو كان في instance فاضي من R3 كان P3 هتاخده وتخلّص، ولا يحصل deadlock.\n\n كلمات مفتاحية: cycle P2-R2-P3-R3 – single-instance R2 – all R3 instances held in the cycle",
  "explanation": null,
  "sort_order": 23
 },
 {
  "id": "demo-q-8-1",
  "quiz_id": "demo-quiz-os-8",
  "lesson": 8,
  "kind": "mcq",
  "question": "Which definition describes a deadlock?",
  "options": [
   "Every process in a set waits for an event that only another process in the set can cause",
   "One process is never given the CPU",
   "Two processes write to the same variable",
   "A process uses more memory than available"
  ],
  "answer": "Every process in a set waits for an event that only another process in the set can cause",
  "explanation": "Deadlock = كل عملية في المجموعة مستنية حدث لا يقدر يعمله غير عملية تانية في المجموعة نفسها، فمحدّش يتحرك.",
  "sort_order": 1
 },
 {
  "id": "demo-q-8-2",
  "quiz_id": "demo-quiz-os-8",
  "lesson": 8,
  "kind": "mcq",
  "question": "In which order does a process use a resource?",
  "options": [
   "Request, use, release",
   "Use, request, release",
   "Release, request, use",
   "Request, release, use"
  ],
  "answer": "Request, use, release",
  "explanation": "الترتيب: Request ← Use ← Release.",
  "sort_order": 2
 },
 {
  "id": "demo-q-8-3",
  "quiz_id": "demo-quiz-os-8",
  "lesson": 8,
  "kind": "mcq",
  "question": "Which set lists the four necessary (Coffman) conditions for deadlock?",
  "options": [
   "Mutual exclusion, hold and wait, no preemption, circular wait",
   "Mutual exclusion, progress, bounded waiting, aging",
   "Hold and wait, starvation, preemption, safe state",
   "Circular wait, convoy, aging, atomicity"
  ],
  "answer": "Mutual exclusion, hold and wait, no preemption, circular wait",
  "explanation": "شروط Coffman الأربعة: Mutual Exclusion, Hold and Wait, No Preemption, Circular Wait.",
  "sort_order": 3
 },
 {
  "id": "demo-q-8-4",
  "quiz_id": "demo-quiz-os-8",
  "lesson": 8,
  "kind": "mcq",
  "question": "What does the Hold and Wait condition mean?",
  "options": [
   "A process holds a resource while waiting for additional resources held by others",
   "A process waits without holding anything",
   "A resource is shared by everybody",
   "The OS takes resources away"
  ],
  "answer": "A process holds a resource while waiting for additional resources held by others",
  "explanation": "ماسكة مورد وطالبة تاني ماسكه غيرها. لو طلبت وهي مش ماسكة حاجة مفيش hold and wait.",
  "sort_order": 4
 },
 {
  "id": "demo-q-8-5",
  "quiz_id": "demo-quiz-os-8",
  "lesson": 8,
  "kind": "mcq",
  "question": "What does the No Preemption condition mean?",
  "options": [
   "A resource can be released only voluntarily by the process holding it, after it finishes its task",
   "A resource can be taken back at any time",
   "Processes cannot be created",
   "Only the kernel can hold resources"
  ],
  "answer": "A resource can be released only voluntarily by the process holding it, after it finishes its task",
  "explanation": "المورد مبيتحرّرش غير بإرادة اللي ماسكه بعد ما يخلص شغله.",
  "sort_order": 5
 },
 {
  "id": "demo-q-8-6",
  "quiz_id": "demo-quiz-os-8",
  "lesson": 8,
  "kind": "mcq",
  "question": "In a resource-allocation graph, an edge from process Pi to resource Rj represents:",
  "options": [
   "A request: Pi is waiting for an instance of Rj",
   "An assignment: Pi holds Rj",
   "A release of Rj",
   "A cycle"
  ],
  "answer": "A request: Pi is waiting for an instance of Rj",
  "explanation": "Pi ← Rj = request. وRj ← Pi = assignment (Pi ماسكة instance).",
  "sort_order": 6
 },
 {
  "id": "demo-q-8-7",
  "quiz_id": "demo-quiz-os-8",
  "lesson": 8,
  "kind": "mcq",
  "question": "If a resource-allocation graph contains NO cycle, then:",
  "options": [
   "There is no deadlock",
   "There is certainly a deadlock",
   "A deadlock is possible",
   "The system is unsafe"
  ],
  "answer": "There is no deadlock",
  "explanation": "مفيش cycle ← مفيش deadlock (حتى لو الموارد متعددة).",
  "sort_order": 7
 },
 {
  "id": "demo-q-8-8",
  "quiz_id": "demo-quiz-os-8",
  "lesson": 8,
  "kind": "mcq",
  "question": "A cycle exists in a graph where every resource has exactly one instance. The result is:",
  "options": [
   "Deadlock for sure",
   "No deadlock",
   "Maybe a deadlock",
   "Starvation only"
  ],
  "answer": "Deadlock for sure",
  "explanation": "مع instance واحد لكل مورد، الـ cycle معناه deadlock أكيد.",
  "sort_order": 8
 },
 {
  "id": "demo-q-8-9",
  "quiz_id": "demo-quiz-os-8",
  "lesson": 8,
  "kind": "mcq",
  "question": "A cycle exists but some resources have several instances. The system:",
  "options": [
   "May or may not be deadlocked; more analysis is needed",
   "Is surely deadlocked",
   "Is surely safe",
   "Is surely starving"
  ],
  "answer": "May or may not be deadlocked; more analysis is needed",
  "explanation": "الـ cycle شرط لازم لكن مش كافي مع الـ instances المتعددة.",
  "sort_order": 9
 },
 {
  "id": "demo-q-8-10",
  "quiz_id": "demo-quiz-os-8",
  "lesson": 8,
  "kind": "mcq",
  "question": "Which one is NOT one of the four approaches to handle deadlocks in the lecture?",
  "options": [
   "Context switching",
   "Prevention",
   "Avoidance",
   "Detection and recovery"
  ],
  "answer": "Context switching",
  "explanation": "الطرق: Prevention, Avoidance, Detection & Recovery، وIgnore (ostrich). الـ context switching ملوش علاقة.",
  "sort_order": 10
 },
 {
  "id": "demo-q-8-11",
  "quiz_id": "demo-quiz-os-8",
  "lesson": 8,
  "kind": "mcq",
  "question": "Which approach do most general-purpose operating systems use for deadlocks?",
  "options": [
   "Ignore it (ostrich)",
   "Prevention of mutual exclusion",
   "Always rollback",
   "Banker-style detection every second"
  ],
  "answer": "Ignore it (ostrich)",
  "explanation": "أغلب الأنظمة العامة بتتجاهل المشكلة، فالمبرمج هو اللي لازم ينتبه (مثلاً lock ordering).",
  "sort_order": 11
 },
 {
  "id": "demo-q-8-12",
  "quiz_id": "demo-quiz-os-8",
  "lesson": 8,
  "kind": "mcq",
  "question": "Requiring every process to request all its resources before it begins execution breaks which condition?",
  "options": [
   "Hold and Wait",
   "Mutual Exclusion",
   "No Preemption",
   "Circular Wait"
  ],
  "answer": "Hold and Wait",
  "explanation": "لو أخدت كل حاجة مرة واحدة، مبتبقاش ماسكة حاجة وطالبة غيرها ← Hold and Wait اتكسر.",
  "sort_order": 12
 },
 {
  "id": "demo-q-8-13",
  "quiz_id": "demo-quiz-os-8",
  "lesson": 8,
  "kind": "mcq",
  "question": "Imposing a total order on resource types and requesting them in increasing order breaks which condition?",
  "options": [
   "Circular Wait",
   "Hold and Wait",
   "Mutual Exclusion",
   "No Preemption"
  ],
  "answer": "Circular Wait",
  "explanation": "الترتيب بيمنع تكوّن دايرة انتظار ← Circular Wait.",
  "sort_order": 13
 },
 {
  "id": "demo-q-8-14",
  "quiz_id": "demo-quiz-os-8",
  "lesson": 8,
  "kind": "mcq",
  "question": "Which two methods does the lecture list for recovering from a deadlock?",
  "options": [
   "Process termination and resource preemption",
   "Aging and priority inversion",
   "Spinlocks and semaphores",
   "Paging and swapping"
  ],
  "answer": "Process termination and resource preemption",
  "explanation": "Recovery: إنهاء عمليات (Process Termination) أو سحب موارد (Resource Preemption).",
  "sort_order": 14
 },
 {
  "id": "demo-q-8-15",
  "quiz_id": "demo-quiz-os-8",
  "lesson": 8,
  "kind": "mcq",
  "question": "Which is NOT one of the three issues that must be addressed in resource preemption?",
  "options": [
   "Dispatch latency",
   "Selecting a victim",
   "Rollback",
   "Starvation"
  ],
  "answer": "Dispatch latency",
  "explanation": "المشاكل التلاتة: Selecting a victim، Rollback، Starvation.",
  "sort_order": 15
 },
 {
  "id": "demo-q-8-16",
  "quiz_id": "demo-quiz-os-8",
  "lesson": 8,
  "kind": "mcq",
  "question": "In the traffic-jam analogy, how is the deadlock resolved?",
  "options": [
   "One car backs up (preempt resources and roll back)",
   "All cars drive forward at once",
   "The road is widened",
   "The cars swap drivers"
  ],
  "answer": "One car backs up (preempt resources and roll back)",
  "explanation": "رجوع عربية لورا = preemption + rollback. وممكن عربيات كتير ترجع، وممكن Starvation.",
  "sort_order": 16
 },
 {
  "id": "demo-q-8-17",
  "quiz_id": "demo-quiz-os-8",
  "lesson": 8,
  "kind": "mcq",
  "question": "Why can mutual exclusion NOT be broken for a printer?",
  "options": [
   "A printer is non-sharable; two jobs interleaved would be garbage",
   "Printers are consumable resources",
   "Printers are always preemptable",
   "Printers have many instances"
  ],
  "answer": "A printer is non-sharable; two jobs interleaved would be garbage",
  "explanation": "الـ printer non-sharable. الموارد Sharable بس (زي ملفات read-only) هي اللي ينفع تتشارك.",
  "sort_order": 17
 },
 {
  "id": "demo-q-8-18",
  "quiz_id": "demo-quiz-os-8",
  "lesson": 8,
  "kind": "mcq",
  "question": "What are the drawbacks of breaking Hold and Wait by requesting all resources up front?",
  "options": [
   "Low resource utilization and possible starvation",
   "It needs more RAM only",
   "It breaks mutual exclusion",
   "It increases context switches only"
  ],
  "answer": "Low resource utilization and possible starvation",
  "explanation": "بتمسك موارد من أول لحظة حتى لو هتحتاجها متأخر ← استغلال ضعيف، والعملية اللي محتاجة كتير ممكن متلاقيش كلهم مع بعض ← starvation.",
  "sort_order": 18
 },
 {
  "id": "demo-q-8-19",
  "quiz_id": "demo-quiz-os-8",
  "lesson": 8,
  "kind": "mcq",
  "question": "Resource order: tape drive = 1, disk drive = 5, printer = 12. Which request sequence violates the ordering rule?",
  "options": [
   "Disk, then tape",
   "Tape, then disk",
   "Tape, then printer",
   "Disk, then printer"
  ],
  "answer": "Disk, then tape",
  "explanation": "القاعدة: ترتيب تصاعدي. الـ disk (5) قبل الـ tape (1) ينزل في الرقم ← ممنوع.",
  "sort_order": 19
 },
 {
  "id": "demo-q-8-20",
  "quiz_id": "demo-quiz-os-8",
  "lesson": 8,
  "kind": "mcq",
  "question": "What is the difference between deadlock and starvation?",
  "options": [
   "In deadlock the whole set is stuck for good; in starvation one process is delayed indefinitely",
   "They are the same thing",
   "Starvation needs a cycle, deadlock does not",
   "Deadlock only affects the CPU"
  ],
  "answer": "In deadlock the whole set is stuck for good; in starvation one process is delayed indefinitely",
  "explanation": "Deadlock: المجموعة كلها واقفة للأبد. Starvation: عملية واحدة (أو أكتر) بتتأجل باستمرار والباقي شغال.",
  "sort_order": 20
 },
 {
  "id": "demo-q-8-21",
  "quiz_id": "demo-quiz-os-8",
  "lesson": 8,
  "kind": "essay",
  "question": "Q1. Define deadlock and explain the system model (resource types, instances, request–use–release). State the four necessary conditions with a short example. How is deadlock different from starvation?",
  "options": null,
  "answer": "Deadlock: كل process في مجموعة مستنية حدث لا يقدر يسببه إلا process تانية في نفس المجموعة، فمحدّش يكمل.\n\n System model: موارد محدودة R1…Rm، كل نوع Ri له Wi instances. الـ process بتطلب (Request) وتستخدم (Use) وتحرّر (Release).\n\n الشرط | المعنى\n\n Mutual Exclusion | مورد لواحدة بس في المرة\n\n Hold and Wait | ماسكة مورد وبتستنى تاني\n\n No Preemption | المورد مبيتسحبش بالقوة\n\n Circular Wait | دايرة انتظار\n\n مثال: P1 ماسكة الطابعة وطالبة الـ scanner، وP2 ماسكة الـ scanner وطالبة الطابعة. الأربع شروط متحققين.\n\n الفرق عن Starvation: في Deadlock المجموعة كلها واقفة للأبد. في Starvation عملية (أو أكتر) بتتأجل كتير والباقي شغال.\n\n كلمات مفتاحية: waiting for event from the set – request/use/release – four conditions – starvation",
  "explanation": null,
  "sort_order": 21
 },
 {
  "id": "demo-q-8-22",
  "quiz_id": "demo-quiz-os-8",
  "lesson": 8,
  "kind": "essay",
  "question": "Q2. Explain the notation of a resource-allocation graph. Describe how to decide whether a graph shows a deadlock in three cases: no cycle, cycle with single-instance resources, and cycle with multi-instance resources. Why is a cycle necessary but not sufficient?",
  "options": null,
  "answer": "الرسم: دواير = processes، مربعات = resource types (كل نقطة instance). سهم Pi ← Rj = request. سهم Rj ← Pi = assignment.\n\n الحالة | النتيجة\n\n مفيش cycle | مفيش deadlock\n\n cycle + كل مورد instance واحد | deadlock أكيد\n\n cycle + instances متعددة | ممكن، ومحتاج تحليل\n\n ليه مش كافي؟ لو عملية خارج الـ cycle ماسكة instance وهتخلّص وتحرّرها، العملية اللي في الـ cycle تاخدها والـ cycle يتفك. (مثال: R1 وR2 بـ instancesين، P2 وP4 مش مستنيين).\n\n كلمات مفتاحية: request edge – assignment edge – cycle – single vs multiple instances – necessary not sufficient",
  "explanation": null,
  "sort_order": 22
 },
 {
  "id": "demo-q-8-23",
  "quiz_id": "demo-quiz-os-8",
  "lesson": 8,
  "kind": "essay",
  "question": "Q3. (Problem) Resource-Allocation Graph (1): R1 has 4 instances (two assigned: one to P1 and one to P2). R2 has 1 instance assigned to P3. R3 has 2 instances, both assigned to P2. Requests: P2 requests R2, P3 requests R3. Describe the graph, find any cycle, and decide if there is a deadlock.",
  "options": null,
  "answer": "وصف: P1 ماسكة R1 (ومش بتطلب حاجة). P2 ماسكة R1 والاتنين instances بتوع R3، وطالبة R2. P3 ماسكة R2 وطالبة R3.\n\n Cycle: نعم: P2 ← R2 ← P3 ← R3 ← P2.\n\n Deadlock؟ نعم (P2 وP3): R2 له instance واحد ماسكه P3. وR3 له instancesين الاتنين ماسكهم P2 فمفيش حاجة فاضية تدّيها لـ P3. P2 مستنية P3 وP3 مستنية P2، ومحدّش خارج الـ cycle هيحرّر حاجة محتاجينها (P1 بتخلّص وبتحرّر R1 بس ده مش المورد المطلوب).\n\n ملحوظة: لو كان في instance فاضي من R3 كان P3 هتاخده وتخلّص، ولا يحصل deadlock.\n\n كلمات مفتاحية: cycle P2-R2-P3-R3 – single-instance R2 – all R3 instances held in the cycle",
  "explanation": null,
  "sort_order": 23
 }
];
