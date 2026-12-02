-- 035: rewrite the OS lesson explanations in the exam-answer style.
-- Key sentences now sit in ::answer cards ("the sentence you write in the exam"), in English,
-- instead of highlighting single words. Safe to re-run.

update public.lessons l
set summary_md = v.md,
    updated_at = now()
from (values
  (1, $md$## الفكرة الكبيرة
تخيّل فندق. النزلاء مش بينزلوا المطبخ ولا بيصلّحوا الكهربا بنفسهم — بيروحوا لموظف الاستقبال، وهو اللي يدبّر كل حاجة من غير ما حد يشوف التعقيد اللي ورا. الجهاز بالظبط كده: انت وبرامجك من ناحية، والهاردوير من الناحية التانية، وبينهم برنامج واحد شغال طول الوقت بيدير اللعبة كلها. ده نظام التشغيل.

::def
**OS = برنامج وسيط بين المستخدم والـ hardware**، بيدير الموارد (الـ CPU والذاكرة والأجهزة) وبيخلي الجهاز قابل للاستخدام.
::

النظام مش بيعمل حاجة واحدة، هو بيعمل تلاتة مع بعض: بينفّذ برامج المستخدم، وبيخلي الجهاز سهل في الاستخدام (convenient)، وبيستخدم الهاردوير بكفاءة (efficient). التلاتة دول هما أهداف الـ OS اللي بيتسأل عليها في الامتحان.

::answer
An operating system is a program that acts as an intermediary between the user and the computer hardware; it executes user programs, makes the computer convenient to use, and uses the hardware efficiently.
::

## طبقات الجهاز
الجهاز مش كتلة واحدة، هو طبقات فوق بعض، وكل طبقة بتخفي تعقيد اللي تحتها.

| الطبقة | دورها |
|---|---|
| Users | ناس أو أجهزة أو كمبيوترات تانية بتطلب خدمة |
| Application programs | Word والمتصفح والألعاب — بتستخدم الموارد لحل مشكلة المستخدم |
| Operating System | الوسيط اللي بيدّي وصول منظّم للموارد |
| Hardware | الـ CPU والذاكرة وأجهزة الـ I/O |

> [!idea] ليه الطبقات مهمة؟
> لأن كل طبقة بتتكلم مع اللي جنبها بس. البرنامج مش محتاج يعرف نوع الهارد ديسك عشان يحفظ ملف — بيسأل الـ OS والـ OS هي اللي تعرف.

::answer
The computer system is organized in layers — users, application programs, the operating system and the hardware — and each layer hides the complexity of the layer below it.
::

## الـ OS من ناحيتين
نفس النظام بيتشاف بطريقتين. المستخدم شايف السهولة والأداء، والمصمّم شايف إدارة الموارد والعدل بين البرامج.

| | User view | System view |
|---|---|---|
| بيهتم بإيه | سهولة الاستخدام وأداء كويس | إدارة الموارد بكفاءة وعدل |
| دور الـ OS | بيخفي تعقيد الهاردوير | Resource allocator و Control program |

والـ Kernel هو القلب اللي جوه: بيتحمّل أول حاجة لما الجهاز يشتغل، ويفضل في الـ RAM طول الوقت، وبيتحكم في الـ CPU والذاكرة والوصول للأجهزة.

::answer
From the user view the OS is judged by convenience and performance, while from the system view it is a resource allocator and a control program; the kernel is the core that is loaded first, stays in memory, and controls the CPU, memory and devices.
::

> [!warn] غلطة شائعة
> المتصفح مش جزء من الـ Kernel ولا من الـ OS نفسه — هو application program. الـ Kernel برنامج صغير ومعزول، والباقي system programs و application programs.

## الجهاز بيتكلم إزاي؟
كل جهاز طرفي (قرص، كيبورد، شاشة) وراه شريحة اسمها device controller، فيها buffer صغير بتخزّن البيانات لحظيًا. والـ OS مش بيكلم الشريحة بلغة عشوائية — بيكلمها عن طريق device driver، وده سوفتوير متخصص لكل نوع جهاز، شغال زي مترجم بين الاتنين.

> [!note] رحلة طلب I/O
> البرنامج يطلب من الـ OS ← الـ OS يأمر الـ controller ← الـ controller يشتغل لوحده والـ CPU يكمل شغل تاني ← لما يخلص يبعت interrupt يقول "خلصت".

::answer
A device controller is hardware with a local buffer that runs the device, and the operating system communicates with it through a device driver, so a program never has to know the details of the device.
::

## الـ Interrupts
تخيّل إنك بتكتب تقرير وفجأة رنّ التليفون. انت مش هتسيب الشغل للأبد — بتحفظ اللي كتبته، ترد، وبعدها ترجع تكمل من نفس المكان. ده بالظبط الـ interrupt: إشارة للـ CPU معناها "سيب اللي في إيدك واهتم بالأمر ده دلوقتي".

::example
الـ CPU شغال على Word، والقرص خلّص قراءة ملف. القرص بيبعت hardware interrupt، فالـ CPU بيوقف Word لحظة، بيحفظ حالته، بيخدم القرص، وبعدها بيرجع لـ Word يكمل من نفس النقطة. من غير الحفظ ده كان Word هيبدأ من الأول.
::

الـ software interrupt (اسمه trap) بييجي من البرنامج نفسه: يا إما خطأ زي القسمة على صفر أو وصول غلط للذاكرة، يا إما طلب خدمة من النظام (system call). والـ interrupt vector جدول فيه عناوين كل خدمة، فالـ CPU بيروح للعنوان على طول من غير ما يدوّر.

::answer
An interrupt is a signal to the CPU that transfers control to the operating system: the CPU saves the state of the interrupted process, services the interrupt, and then resumes the process exactly where it stopped. A software interrupt (trap) comes from the program itself, either an error or a system call.
::

## هرم التخزين
القاعدة اللي بتحل نص الأسئلة: الأسرع أصغر وأغلى. كل ما تنزل في الهرم، السعة بتكبر والسرعة بتقل والسعر لكل بايت بيرخص.

| المستوى | مثال | ملاحظة |
|---|---|---|
| Registers | جوه الـ CPU | الأسرع والأصغر |
| Cache | L1 و L2 | قريب جدًا من الـ CPU |
| Main memory | RAM | volatile — بتضيع لما الكهربا تقطع |
| Secondary storage | HDD و SSD | بتحفظ بعد ما الجهاز يقفل |
| Tertiary | Tape و Backup | بطيء ورخيص جدًا |

::answer
In the storage hierarchy, faster memory is smaller and more expensive: registers are the fastest and smallest, main memory is volatile and loses its contents when power is off, and secondary storage keeps data permanently.
::

## DMA — لما الـ CPU يزهق من النقل
> [!problem] المشكلة
> لو الـ CPU اتقاطع على كل بايت في ملف كبير، هيقضي وقته كله في خدمة الإشارات بدل الشغل الحقيقي.

> [!solution] الحل
> الـ DMA controller بينقل البلوك كله بين الجهاز والذاكرة لوحده. الـ CPU بيدّي أمر واحد (من فين، لفين، وكم) ويكمّل شغله، وفي الآخر بيوصله interrupt واحد بس.

::answer
With DMA the CPU issues a single command and the DMA controller transfers the whole block between the device and main memory, then raises one interrupt when the transfer is complete.
::

> [!exam] نقاط بتيجي في الامتحان
> - أهداف الـ OS التلاتة: تنفيذ البرامج، سهولة الاستخدام، كفاءة الموارد.
> - الـ Kernel بيتحمّل أول حاجة ويفضل في الـ RAM، والمتصفح مش جزء منه.
> - الفرق بين hardware interrupt و trap (software interrupt).
> - الترتيب الصح: BIOS ← boot loader ← kernel ← login.
> - هرم التخزين: الأسرع أصغر وأغلى، و RAM volatile.$md$),
  (2, $md$## الفكرة الكبيرة
تخيّل مطعم في التلاتينيات: كل الزباين بيسيبوا طلباتهم على الشباك، والطبّاخ بياخد الطلبات واحدة ورا التانية من غير ما حد يتكلم. ده بالظبط أول نوع من الأنظمة: batch. وبعدين الناس زهقت من الانتظار، فبقى فيه أكتر من طبق على النار في نفس الوقت (multiprogramming)، وبعدها بقى فيه ويتر بيروح وييجي بين الطربيزات بسرعة (time-sharing). الأنواع اتطوّرت مش عشان موضة، لكن عشان تحل مشكلة في النوع اللي قبله.

| النوع | بيحل مشكلة إيه | نقطة ضعفه |
|---|---|---|
| Batch | مفيش وقت ضايع في إدخال بيانات يدوي | المستخدم مش بيتفاعل، والأخطاء بتتكتشف متأخر |
| Multiprogramming | الـ CPU كان بيقعد فاضي وقت الـ I/O | مفيش عدالة مضمونة بين البرامج |
| Time-sharing | المستخدم كان مستني دوره طويل | الـ overhead بيزيد مع سرعة التبديل |
| Real-time | بعض الأنظمة لازم ترد في وقت مضمون | مفيش تسامح في التأخير |
| Distributed | جهاز واحد مش كفاية | التعقيد والتواصل بين الأجهزة |
| Embedded | الجهاز محدود الموارد | كل بايت وكل دورة CPU محسوبين |

::answer
Operating systems evolved from batch systems, which removed manual setup time, to multiprogramming, which keeps the CPU busy while another job waits for I/O, and then to time-sharing, which gives each user a slice of CPU time so several users can interact with the system at the same time.
::

## خدمات النظام
النظام بيدّي خدمات للبرامج وللمستخدم في نفس الوقت. البرامج عايزة تنفّذ وتقرا وتكتب وتتواصل، والمستخدم عايز واجهة مريحة وحماية لملفاته.

| الخدمة | مثال عملي |
|---|---|
| Process management | إنشاء عملية وإيقافها وتبديلها |
| Memory management | تحديد مين ياخد ذاكرة قد إيه |
| File management | إنشاء ملف وقراءته وحذفه |
| I/O and device management | تشغيل الطابعة ومراقبة الأقراص |
| Protection and security | منع برنامج من قراءة ملفات غيره |
| Communication | نقل بيانات بين عمليتين أو جهازين |

> [!note] فرق مهم
> خدمات النظام (system services) حاجات الـ OS نفسه بيقدمها. أما الـ system programs فهي برامج بتشتغل فوق الـ OS وبتستخدم خدماته، زي الـ shell والـ compiler.

::answer
The operating system provides services for both users and programs: process management, memory management, file management, I/O and device management, protection and security, and communication between processes.
::

## الـ System call
البرنامج العادي ممنوع يلمس الهاردوير بنفسه. عشان يعمل أي حاجة محترمة، لازم يطلبها من الـ Kernel، والطلب ده اسمه system call.

::def
**System call = الطريقة الرسمية الوحيدة** اللي الكود العادي بيطلب بيها خدمة من الـ Kernel، وبها الـ CPU بينتقل من user mode لـ kernel mode وبيرجع تاني.
::

::example
برنامج بسيط عايز يقرا أول 100 بايت من ملف:
1. البرنامج بينادي read(fd, buffer, 100) — دي مش دالة عادية، دي system call.
2. الـ CPU بينتقل لـ kernel mode ويبدأ ينفّذ كود الـ Kernel.
3. الـ Kernel بيتحقق إن العملية ليها حق تقرا الملف ده فعلًا.
4. القراءة تتنفّذ، والنتيجة ترجع للبرنامج، والـ CPU يرجع لـ user mode.

من غير الخطوة التانية مكنش فيه أي طريقة تمنع برنامج من قراءة ملفات برنامج تاني.
::

::answer
A system call is the only official way for a program to request a service from the kernel: the CPU switches from user mode to kernel mode, the kernel checks that the request is allowed and performs it, and then control returns to the program in user mode.
::

> [!idea] ليه الـ dual-mode أصلاً؟
> عشان لو أي برنامج يقدر ينفّذ أي أمر على المعالج، أول فيروس يكتب سطر واحد يمسح القرص كله. الـ user mode بيمنع الأوامر الخطيرة، والـ kernel mode هو المكان الوحيد اللي فيه الصلاحية دي.

## أنواع الـ system calls
الأنواع بتتقسم حسب اللي بيعمله الطلب: process control (إنشاء عملية وإنهاءها وانتظارها)، file management (فتح وقفل وقراءة وكتابة)، device management (طلب جهاز وتحريره)، information maintenance (وقت وتاريخ ومعلومات عن النظام)، communications (إرسال واستقبال بين عمليتين)، و protection (صلاحيات).

::answer
System calls are grouped into six types: process control, file management, device management, information maintenance, communications, and protection.
::

## بنية النواة: monolithic ولا microkernel
| | Monolithic kernel | Microkernel |
|---|---|---|
| اللي جوه الـ Kernel | كل الخدمات: ملفات، ذاكرة، أجهزة، شبكات | أقل حاجة: جدولة وذاكرة وتواصل رسائل |
| السرعة | أسرع، كله في مكان واحد | أبطأ، لأن النداءات بتبقى رسائل |
| الأمان | خطأ في خدمة ممكن يوقع النظام كله | كل خدمة معزولة، فالفشل محدود |
| التعديل | صعب، أي تغيير بيلمس النواة | سهل، تضيف خدمة من غير ما تلمس النواة |

::answer
In a monolithic kernel all services run inside the kernel, which makes it faster but less safe, while in a microkernel only the minimum stays in the kernel and the other services run as separate processes, which is safer and easier to extend but slower because calls become message passing.
::

> [!exam] نقاط بتيجي في الامتحان
> - ترتيب التطور: batch ← multiprogramming ← time-sharing.
> - الـ system call هو الطريق الوحيد من user mode لـ kernel mode.
> - أنواع الـ system calls الستة وأمثلة على كل نوع.
> - monolithic أسرع، microkernel أأمن وأسهل في التعديل.
> - real-time بيرد في وقت مضمون، و time-sharing بيقسّم الوقت بين المستخدمين.$md$),
  (3, $md$## الفكرة الكبيرة
في المطبخ كتاب وصفات على الرف، وطلب بيتحضّر فعلاً على النار. الكتاب هو البرنامج، والطلب اللي بيتحضّر دلوقتي هو العملية. نفس الكتاب ممكن يطلع منه عشر أطباق في نفس الوقت، وكل طبق ليه وضعه ومكوناته. الفرق ده هو أهم سؤال في المحاضرة: البرنامج ملف ساكن على الـ disk، والعملية هي نفس البرنامج وهو شغال في الـ RAM وعنده حالة وموارد.

::def
**Process = program in execution**. البرنامج passive وساكن على الـ disk، والعملية active وبتستهلك CPU وذاكرة وملفات و I/O.
::

| | Program | Process |
|---|---|---|
| النوع | passive (ساكن) | active (نشط) |
| مكانه | على الـ disk | في الـ RAM |
| عمره | طويل لحد ما تمسحه | من التشغيل لحد الإنهاء |
| العدد | ملف واحد | من ملف واحد تطلع عمليات كتير |

::answer
A program is a passive entity stored on disk, while a process is a program in execution: an active entity with its own state and resources in memory.
::

## العملية في الذاكرة
لما العملية تتحمّل، الذاكرة بتتقسم أربع حتت. الـ Text هو الكود نفسه وغالبًا read-only. الـ Data فيه المتغيرات الـ global والـ static. الـ Heap هي الذاكرة الديناميكية اللي بتطلبها بـ malloc و new، وبتكبر لفوق وانت المسؤول إنك تحررها. والـ Stack فيها الـ local variables والـ parameters وعنوان الرجوع، وبتكبر لتحت وبتتمسح لوحدها لما الدالة تخلص.

::example
```text
int counter = 0;          // global  -> Data
int main() {              // الكود   -> Text
  int x = 5;              // local   -> Stack
  int *p = malloc(100);   // 100 byte -> Heap
  free(p);                // تحرير الـ Heap
}
```
السؤال بييجي على مكان كل متغير، مش على الكود نفسه. المتغير p نفسه على الـ Stack، والـ 100 بايت اللي بيشاور عليهم على الـ Heap.
::

::answer
A process in memory is divided into four sections: text (the code), data (global and static variables), heap (dynamically allocated memory) and stack (local variables and return addresses).
::

## حالات العملية
العملية مش بتفضل على حال واحد. بتبدأ new وهي لسه بتتعمل، وبعد ما تتقبل في الذاكرة تبقى ready ناقصها الـ CPU بس، ولما تاخده تبقى running. لو طلبت قراءة ملف أو إدخال من الكيبورد تدخل waiting، ولما الحدث اللي مستنياه يخلص ترجع ready من تاني. ولما تخلص شغلها تبقى terminated.

> [!warn] قاعدة بيتسأل عليها
> على نواة CPU واحدة، عملية واحدة بس تكون running في أي لحظة. الباقي إما ready أو waiting، والتبديل بينهم هو شغل الـ OS.

::answer
A process moves through five states — new, ready, running, waiting and terminated — and on a single CPU core only one process can be running at any moment.
::

## الـ PCB
الـ OS محتاج يفتكر كل عملية وصلت لفين، فبيعمل لكل واحدة ملف اسمه PCB، زي ملف الطالب في شؤون الطلاب. جواه رقم العملية (PID)، والحالة، والـ program counter، وقيم الـ registers، وحدود الذاكرة، والملفات المفتوحة.

> [!note] نقطة بتيجي في الامتحان
> الـ PCB فيه بيانات إدارة العملية، لكن **مش** فيه كود البرنامج نفسه — الكود في الـ Text section. وكل عملية ليها PCB خاص بيها، والـ PCB هو اللي بيتحفظ ويتحمّل في الـ context switch.

::answer
The process control block (PCB) is the structure in which the operating system keeps all information about a process: its PID, state, program counter, registers, memory limits and open files.
::

## Context Switch
الـ CPU واحد والعمليات كتير، فالـ OS بيبدّل بينهم بسرعة كبيرة لدرجة إننا بنحس إنهم شغالين مع بعض. التبديل ده اسمه context switch: يحفظ حالة العملية القديمة في الـ PCB، ويحمّل حالة الجديدة على الـ CPU، ويكمّل من عندها.

::example
عملية A شغالة على الـ CPU، وجاءها interrupt إن القرص خلّص. الـ OS بيحفظ الـ program counter والـ registers بتوع A في الـ PCB بتاعها، بيختار B من الـ ready queue، بيحمّل حالتها، والـ CPU يكمل في B. لو رجعت لـ A بعدين هتلاقيها مكمّلة من نفس السطر بالظبط.
::

الوقت اللي بيضيع في الحفظ والتحميل ده overhead: الـ CPU مشغول بس مفيش برنامج بيستفيد. عشان كده الـ OS بيقلل عدد التبديلات، لأن التبديل الكثير بيوّدي الأداء.

::answer
A context switch means saving the state of the current process in its PCB and loading the state of another process, and the time spent on it is pure overhead because no user work is done.
::

## الطوابير والـ Schedulers
العمليات بتتقسم على طوابير: job queue فيها كل العمليات في النظام، وready queue فيها اللي مستنية الـ CPU، وdevice queues فيها اللي مستنية جهاز. واللي بيحرّكها تلاتة: الـ long-term scheduler بيختار مين يدخل الذاكرة من الـ disk وده اللي بيتحكم في degree of multiprogramming، والـ short-term scheduler بيختار مين ياخد الـ CPU وبيشتغل كل ملّي ثانية فلازم يكون سريع، والـ medium-term scheduler بيشيل عملية من الذاكرة مؤقتًا (swap out) ويرجّعها بعدين.

| النوع | بيعمل إيه | كل قد إيه |
|---|---|---|
| Long-term | يدخّل عمليات من الـ disk للذاكرة | نادرًا (ثواني أو دقايق) |
| Short-term | يدي الـ CPU لعملية من الـ ready | كتير جدًا (ملّي ثانية) |
| Medium-term | swap out و swap in لتقليل الحمل | حسب الحاجة |

والعمليات نفسها نوعين: I/O-bound أغلب وقتها مستنية جهاز ومعاها فترات قصيرة على الـ CPU، وCPU-bound أغلب وقتها حسابات ومعاها I/O قليل.

::answer
The long-term scheduler decides which jobs are brought into memory and controls the degree of multiprogramming, the short-term scheduler decides which ready process gets the CPU and runs very frequently, and the medium-term scheduler swaps processes out of memory to reduce the load.
::

## التواصل بين العمليات
كل عملية ليها ذاكرة مستقلة ومحمية، فمينفعش تقرا من ذاكرة غيرها. عشان كده لو عايزين يتبادلوا بيانات محتاجين IPC، وليه نموذجين: shared memory إنهم يتفقوا على منطقة مشتركة والقراءة والكتابة تبقى سريعة بس انت اللي تنظمها، أو message passing إنهم يبعتوا رسائل لبعض عن طريق الـ kernel وده أبطأ بس أأمن وأنضف.

::answer
Because each process has its own protected memory, processes communicate through inter-process communication, either by shared memory, which is fast, or by message passing, which is safer and easier to manage.
::

## Producer–Consumer
أشهر مثال على التعاون: عملية بتنتج بيانات وعملية بتستهلكها، والاتنين بيتقابلوا في buffer مشترك. المنتج لازم يستنى لو الـ buffer مليان، والمستهلك لازم يستنى لو فاضي، والاتنين مينفعش يعدّلوا فيه في نفس اللحظة وإلا يحصل race condition.

::example
```text
while (true) {
  while (count == n) ;   // المنتج يستنى لو الـ buffer مليان
  buffer[in] = item; in = (in + 1) % n; count++;
}
while (true) {
  while (count == 0) ;   // المستهلك يستنى لو الـ buffer فاضي
  item = buffer[out]; out = (out + 1) % n; count--;
}
```
الشرطين هما اللي بيمنعوا الكتابة في buffer مليان والقراءة من فاضي، و count هي عدد العناصر الحالية. المثال الحقيقي في الشرح هو الـ print spooler: البرامج بتنتج jobs، والطابور هو الـ buffer، والطابعة بتستهلك.
::

> [!exam] اللي بيتسأل عليه
> الفرق بين program و process، وأسباب الانتقال بين الحالات الخمس، ومحتويات الـ PCB، والفرق بين الـ long-term والـ short-term scheduler، وإن الـ context switch وقت ضايع مفيش فيه شغل مفيد.

::answer
In the producer–consumer problem the producer must wait while the buffer is full and the consumer must wait while it is empty, and the two must be synchronized to prevent a race condition.
::$md$)
) as v(n, md)
join public.grade_subjects s on s.slug = 'operating-systems-it303'
where l.subject_id = s.id and l.number = v.n;
