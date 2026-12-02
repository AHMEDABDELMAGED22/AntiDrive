-- 027: rewrite the Operating Systems (IT303) lesson explanations in the fixed structure.
with v(n, md) as (
values
  (1, $md$## الفكرة في 3 سطور
نظام التشغيل برنامج وسيط بين المستخدم والهاردوير: بيخلي الجهاز سهل الاستخدام، وبيشغّل برامج المستخدم، وبيوزّع الموارد بعدل.
الـKernel هو قلبه: بيتحمّل أول حاجة، ويفضل في الـRAM، وبيتحكم في الـCPU والذاكرة والأجهزة.
الجهاز بيتكلم مع الأطراف بالـcontroller والـdriver، والـCPU بيتقاطع بالـinterrupt.

## المصطلحات
- **Kernel** — نواة النظام، بتفضل في الذاكرة وبتتحكم في الموارد.
- **Device controller** — شريحة على الجهاز بتدير شغله وليها buffer.
- **Device driver** — سوفتوير بيترجم بين النظام والكونترولر.
- **Interrupt** — إشارة للـCPU معناها «سيب اللي في إيدك واهتم بالأمر ده».
- **Trap** — interrupt من نوع software، سببه خطأ أو system call.
- **Interrupt vector** — جدول عناوين الخدمات، فالـCPU بيروح للعنوان على طول.
- **DMA** — نقل بلوكات كبيرة بين الجهاز والذاكرة من غير تدخّل الـCPU.
- **Bootstrap** — برنامج في الـROM بيبدأ التشغيل والـRAM فاضية.

## مثال محلول
من شرح الدكتور: قراءة ملف كبير من القرص.
```text
من غير DMA:  القرص بيبعت interrupt لكل بايت → آلاف الـ interrupts
بـDMA:       الـ controller بينقل البلوك كله للذاكرة
             وبعد ما يخلص بيبعت interrupt واحد
```
شرح: الـDMA بيشيل الحمل عن الـCPU، فبدل آلاف الإشارات بتبقى إشارة واحدة في الآخر، والـCPU بيقدر يشتغل في حاجة تانية في الوقت ده.

## نقاط بتيجي في الامتحان
- وظايف النظام: سهولة الاستخدام، تشغيل البرامج، توزيع الموارد بكفاءة وعدل.
- الـKernel بيتحمّل أول حاجة ويفضل في الـRAM طول الوقت.
- المتصفح مش جزء من الـKernel؛ هو application program.
- الفرق بين hardware interrupt وtrap (software).
- التخزين هرمي: الأسرع أصغر وأغلى، وكل ما تنزل السعة تكبر والسرعة تقل.$md$),
  (2, $md$## الفكرة في 3 سطور
أنواع الأنظمة تطوّرت بالترتيب: batch ثم multiprogramming ثم time-sharing، وبعدهم real-time وdistributed وembedded.
خدمات النظام بتغطي إدارة العمليات والذاكرة والملفات والأجهزة والحماية والشبكات.
الـdual-mode هو الفرق بين user mode وkernel mode، والجسر بينهم هو الـsystem call.

## المصطلحات
- **Batch** — مجموعات شغل بتتنفذ ورا بعض من غير تفاعل.
- **Multiprogramming** — أكتر من برنامج في الذاكرة عشان الـCPU مايفضلش فاضي.
- **Time-sharing** — المستخدمين بيتشاركوا الـCPU بسرعة فيحس كل واحد إنه لوحده.
- **System call** — طلب من الكود العادي للـKernel ينفذ خدمة في kernel mode.
- **Dual-mode** — user mode وkernel mode، والكود العادي مش مسموح له بالأوامر الخطيرة.
- **Monolithic kernel** — كل الخدمات جوه الـKernel: سريع بس أكبر.
- **Microkernel** — أقل خدمات في الـKernel والباقي في user space: أأمن بس أبطأ.

## مثال محلول
من شرح الدكتور: قراءة ملف من برنامج عادي.
```text
1. البرنامج بينادي read(fd, buffer, n)   → system call
2. الـCPU بيتحول لـ kernel mode
3. الـKernel بيتحقق من الصلاحيات وينفذ القراءة
4. بيرجع النتيجة ويرجّع الـCPU لـ user mode
```
شرح: البرنامج مابيلمسش القرص بنفسه؛ بيطلب من الـKernel، والـKernel هو اللي بينفّذ في kernel mode. وده اللي بيمنع أي برنامج يعبث بموارد غيره.

## نقاط بتيجي في الامتحان
- ترتيب التطور: batch ثم multiprogramming ثم time-sharing.
- أنواع الـsystem calls: process control وfile management وdevice management وinformation maintenance وcommunications وprotection.
- الـsystem call هو الطريقة الوحيدة للانتقال من user mode لـkernel mode.
- الفرق بين monolithic وmicrokernel: السرعة مقابل الأمان وسهولة التعديل.
- real-time بيرد في وقت مضمون، وtime-sharing بيشارك الوقت.$md$),
  (3, $md$## الفكرة في 3 سطور
البرنامج كود ساكن على القرص، والعملية هي البرنامج وهو شغال في الذاكرة وله حالة وموارد.
العملية بتعدي على حالات: new وready وrunning وwaiting وterminated، وكل حالة ليها سبب واضح.
الـPCB بيحفظ كل حاجة عن العملية، والـcontext switch بينقل الـCPU من عملية لتانية بتكلفة.

## المصطلحات
- **Process** — البرنامج وهو شغال، وله حالة وموارد.
- **Text / Data / Heap / Stack** — أجزاء العملية في الذاكرة: الكود، المتغيرات العامة، ذاكرة وقت التشغيل، والاستدعاءات.
- **PCB** — ملف العملية: الـPID والحالة والـprogram counter والـregisters والذاكرة والملفات المفتوحة.
- **Context switch** — حفظ حالة العملية القديمة وتحميل الجديدة، ووقته overhead.
- **Long-term / short-term / medium-term scheduler** — مين يدخل النظام / مين ياخد الـCPU / مين يتشال مؤقتًا.
- **IPC** — تواصل العمليات، بـshared memory أو message passing.
- **Producer–consumer** — المنتج بيحط في buffer والمستهلك بياخد.

## مثال محلول
من شرح الدكتور: producer–consumer على buffer حجمه n.
```text
while (true) {
  while (count == n) ;   // المنتج يستنى لو الـbuffer مليان
  buffer[in] = item; in = (in + 1) % n; count++;
}
while (true) {
  while (count == 0) ;   // المستهلك يستنى لو الـbuffer فاضي
  item = buffer[out]; out = (out + 1) % n; count--;
}
```
شرح: الشرطين هما اللي بيمنعوا الكتابة في buffer مليان والقراءة من buffer فاضي، وcount هي عدد العناصر الحالية.

## نقاط بتيجي في الامتحان
- الفرق بين program وprocess.
- ترتيب الحالات وأسباب الانتقال بينها.
- محتويات الـPCB.
- أنواع الـschedulers التلاتة ووظيفة كل واحد.
- الـcontext switch overhead مفيش فيه شغل مفيد.$md$),
  (5, $md$## الفكرة في 3 سطور
الـthread وحدة تنفيذ جوه العملية، والعملية الواحدة ممكن يكون فيها أكتر من thread بيتشاركوا نفس الذاكرة.
كل thread له stack وregisters وprogram counter خاصين، عشان كده بيتسمى lightweight process.
الـcontext switch بين threads أخف بكتير من التنقل بين عمليات، لكن المشاركة في الذاكرة بتفرض تزامن.

## المصطلحات
- **Thread** — وحدة تنفيذ جوه العملية بتشارك ذاكرتها.
- **Lightweight process** — اسم تاني للـthread لأنه أخف من العملية.
- **User thread** — المكتبة بتديرها من غير ما الـKernel يعرف.
- **Kernel thread** — الـKernel هو اللي بيديرها.
- **Many-to-one** — كل الـthreads على kernel thread واحد.
- **One-to-one** — كل thread له kernel thread، أفضل استفادة من الـcores بس أغلى.
- **Many-to-many** — توازن بين الاتنين.
- **Parallelism** — تنفيذ فعلي في نفس الوقت على أكتر من core.

## مثال محلول
من شرح الدكتور: تطبيق بيقرأ ملف ويعرض تقدّم القراءة في نفس الوقت.
```text
Process:  code | data | files | heap
Threads:  T1 (read file)   → stack + registers
          T2 (update progress bar) → stack + registers
```
شرح: الـthreads بيتشاركوا الكود والبيانات والملفات، وكل واحد له stack وregisters لوحده عشان يقدر يكمل من مكانه. لو الـT1 عدّل متغير مشترك مع الـT2، لازم تزامن وإلا النتيجة تبوظ.

## نقاط بتيجي في الامتحان
- الـthreads بتشارك الذاكرة والملفات، ومابتشاركش الـstack والـregisters.
- فوايد الـthreads: سرعة الاستجابة، مشاركة الموارد، اقتصاد، والاستفادة من المعالجات المتعددة.
- many-to-one خطرها إن thread واقف يوقف الكل.
- user threads أسرع في الإنشاء بس الـKernel مش شايفها.
- عشان تستفيد من أكتر من core لازم parallelism مش concurrency بس.$md$),
  (6, $md$## الفكرة في 3 سطور
الـCPU scheduling هو اختيار العملية اللي هتشغل من الـready queue، وكل عملية بتبدل بين CPU burst وI/O burst.
الـScheduler بيختار والـDispatcher بينفّذ، والـpreemption معناها إن العملية ممكن تتشال قبل ما تخلص.
المقارنة بين الخوارزميات بمعايير: استغلال الـCPU والـthroughput والـturnaround والانتظار والاستجابة.

## المصطلحات
- **CPU burst / I/O burst** — فترة شغل المعالج وفترة انتظار الإدخال والإخراج.
- **Preemption** — سحب الـCPU من العملية قبل ما تخلص.
- **Dispatcher** — بينفّذ اختيار الـScheduler: context switch ثم user mode ثم البدء.
- **Throughput** — عدد العمليات اللي بتخلص في وحدة الوقت.
- **Turnaround time** — من دخول العملية للنظام لحد خروجها.
- **FCFS** — الأول يخدم الأول، وممكن تعمل convoy effect.
- **SJF / SRTF** — الأقصر شغل الأول، والنسخة preemptive منها SRTF.
- **Round Robin** — كل عملية بتاخد time quantum بالتساوي.
- **Aging** — بيزوّد أولوية العملية اللي مستنية كتير عشان تمنع starvation.

## مثال محلول
من شرح الدكتور: ثلاث عمليات بأزمنة burst: P1=24، P2=3، P3=3 بترتيب FCFS.
```text
Gantt:  | P1        | P2 | P3 |
        0          24   27   30

انتظار P1 = 0
انتظار P2 = 24
انتظار P3 = 27
متوسط الانتظار = (0 + 24 + 27) / 3 = 17
```
شرح: العملية الطويلة اللي جت الأول حجزت الـCPU 24 وحدة، والاتنين القصيرين استنوا. ولو رتبناهم SJF كان متوسط الانتظار بقى (0 + 3 + 6) / 3 = 3.

## نقاط بتيجي في الامتحان
- الـScheduler بيختار، والـDispatcher بينفّذ.
- الـpreemption بيحصل لما عملية تتحول من running لready أو من running لwaiting.
- SJF أقل متوسط انتظار بس محتاج تعرف طول الـburst.
- Priority scheduling ممكن تعمل starvation، وحلها aging.
- Round Robin مناسبة للأنظمة التفاعلية، وقيمة الـquantum هي اللي بتحدد الأداء.$md$),
  (7, $md$## الفكرة في 3 سطور
لما أكتر من عملية يتشاركوا نفس البيانات، الترتيب اللي بيتنفذوا بيه بيفرق في النتيجة، والموقف ده اسمه race condition.
الحل إن الجزء اللي بيلمس البيانات المشتركة يبقى critical section، ومحمي بشروط واضحة.
الأدوات: mutex وspinlock وsemaphore، وكل واحدة ليها استخدامها.

## المصطلحات
- **Race condition** — النتيجة بتتغير حسب ترتيب تنفيذ العمليات.
- **Atomic** — العملية بتتنفذ كوحدة واحدة مابيتقاطعش فيها حد.
- **Critical section** — الجزء اللي بيلمس البيانات المشتركة.
- **Mutual exclusion** — مفيش عمليتين جوه القسم في نفس الوقت.
- **Progress** — لو القسم فاضي، عملية جاهزة لازم تدخل من غير تأخير.
- **Bounded waiting** — مفيش عملية تفضل مستنية للأبد.
- **Mutex** — قفل بملكية: اللي قافل هو اللي بيفتح.
- **Semaphore** — إشارة بـwait وsignal؛ binary أو counting.

## مثال محلول
من شرح الدكتور: عمليتين بيعملوا count++ في نفس الوقت.
```text
count = 5
P1: register1 = count      (5)
P2: register2 = count      (5)
P1: register1 = register1 + 1  (6)
P2: register2 = register2 + 1  (6)
P1: count = register1      (6)
P2: count = register2      (6)   ← النتيجة 6 بدل 7
```
شرح: count++ مش atomic، فهي قراءة ثم جمع ثم كتابة. لما الاتنين قروا 5 قبل ما أي واحد يكتب، ضاع زود واحد. الحل إن الـcount++ يبقى جوه critical section محمي بـmutex.

## نقاط بتيجي في الامتحان
- الشروط التلاتة للـcritical section: mutual exclusion وprogress وbounded waiting.
- mutex ملكية، وsemaphore إشارة ممكن أي عملية تعملها signal.
- binary semaphore قيمته 0 أو 1 وبيشتغل زي القفل.
- spinlock بيلف في حلقة بدل ما ينام، مفيد لو الانتظار قصير جدًا.
- الـrace condition سببها إن العملية مش atomic مش إن الـCPU بطيء.$md$),
  (8, $md$## الفكرة في 3 سطور
الـdeadlock حالة عمليات كل واحدة ماسكة مورد ومستنية مورد ماسكه التانية، فالكل واقف.
بيحصل لما تتحقق أربع شروط مع بعض، ولو واحد منهم اتكسر مابيحصلش.
التعامل معاه بأربع طرق: prevention أو avoidance أو detection أو recovery.

## المصطلحات
- **Deadlock** — انتظار دائري لموارد ماسكها كل طرف.
- **Mutual exclusion** — المورد مش بيتشارك، وماسك واحد بس.
- **Hold and wait** — عملية ماسكة مورد ومستنية مورد تاني.
- **No preemption** — مفيش حد يقدر ياخد المورد بالقوة.
- **Circular wait** — دائرة انتظار بين العمليات.
- **Resource-allocation graph** — رسم بيوضح العمليات والموارد والأسهم.
- **Avoidance** — تجنّب الوصول لحالة خطر بمعلومات عن الطلبات المستقبلية (Banker's).
- **Starvation** — عملية تفضل مستنية للأبد.

## مثال محلول
من شرح الدكتور: رسم موارد.
```text
P1 ──holds──▶ R1
P1 ──wants──▶ R2
P2 ──holds──▶ R2
P2 ──wants──▶ R1     ← دورة: P1 → R2 → P2 → R1 → P1
```
شرح: وجود دورة في الرسم معناه احتمال deadlock. لو كل نوع مورد منه نسخة واحدة بس، الدورة معناها deadlock مؤكد. لو فيه نسخ متعددة، الدورة مجرد احتمال ومحتاجة فحص أعمق.

## نقاط بتيجي في الامتحان
- شروط Coffman الأربعة لازم تتحقق كلها مع بعض.
- لو الرسم مافيهوش دورة → مفيش deadlock. لو فيه دورة → ممكن (ومؤكد لو نسخة واحدة لكل مورد).
- prevention بتكسر شرط، وavoidance بتتجنب الحالة الخطرة.
- Banker's algorithm من أساليب الـavoidance.
- recovery: نوقف عمليات أو نسحب موارد لحد ما الحلقة تتكسر.$md$)
)
update lessons l
   set summary_md = v.md,
       updated_at = now()
  from v
 where l.subject_id = (select id from grade_subjects where slug = 'operating-systems-it303')
   and l.number = v.n
returning l.number, length(l.summary_md) as len;