-- 025: rewrite the System Analysis (IT302) lesson explanations in the fixed structure.
with v(n, md) as (
values
  (1, $md$## الفكرة في 3 سطور
تحليل وتصميم النظم منهج لبناء نظم معلومات تخدم احتياجات العمل، وبيتحرك في دورة حياة اسمها SDLC.
الـSDLC أربع مراحل: Planning وAnalysis وDesign وImplementation، وكل مرحلة بتطلع مخرجات (deliverables) بتدخل اللي بعدها.
قبل ما المشروع يبدأ أصلاً، بنكتب system request وبنعمل feasibility analysis بثلاث أنواع.

## المصطلحات
- **SDLC** — دورة حياة تطوير النظام: تخطيط ثم تحليل ثم تصميم ثم تنفيذ.
- **Systems analyst** — الشخص اللي بيفهم الموقف ويحدد فرص التحسين ويصمم النظام.
- **System request** — وثيقة بتوصف احتياج العمل والقيمة المتوقعة والمشاكل الخاصة.
- **Feasibility analysis** — تقييم المشروع تقنيًا واقتصاديًا وتنظيميًا قبل ما تبدأ.
- **ROI** — (إجمالي المنافع − إجمالي التكاليف) ÷ إجمالي التكاليف.
- **NPV** — الفرق بين القيمة الحالية للمنافع والقيمة الحالية للتكاليف بعد الخصم.
- **BEP** — نقطة التعادل، الوقت اللي بعده المنافع تغطي التكاليف.

## مثال محلول
من السلايدات: system request لمشروع، وبعده feasibility analysis.
لو التكاليف الكلية 100,000 والمنافع الكلية 140,000:
```text
ROI = (140,000 - 100,000) / 100,000 = 0.40  →  40%
```
شرح: ROI موجب يعني المشروع بيرجّع أكتر من تكلفته، ولو سالب يبقى مابيستاهلش. والـNPV بيفرّق لأن بيفضّل المنافع القريبة (بعد الخصم) بدل ما يجمعها زي ما هي.

## نقاط بتيجي في الامتحان
- ترتيب المراحل: Planning ثم Analysis ثم Design ثم Implementation، والتنفيذ أطول وأغلى مرحلة.
- أنواع الـfeasibility الثلاثة: technical وeconomic وorganizational.
- مهارات محلل النظم ست مجموعات: تقنية، تجارية، تحليلية، شخصية، إدارية، أخلاقية.
- أدوار الفريق: business analyst وsystems analyst وinfrastructure analyst وchange management analyst وproject manager.
- التنفيذ بيشمل system construction وinstallation وsupport plan.$md$),
  (2, $md$## الفكرة في 3 سطور
اختيار المشروع بيتم في إطار محفظة مشاريع المنظمة كلها، مش كل مشروع لوحده.
إدارة المشروع بتمشي على خمس مراحل: initiation وplanning وexecution وcontrol وclosure.
المنهجية (methodology) هي الطريقة الرسمية اللي بنمشي بيها في الـSDLC، واختيارها بيتحدد بحاجات واضحة.

## المصطلحات
- **Project portfolio management** — توزيع موارد المنظمة على كل المشاريع مع بعض.
- **Waterfall** — مراحل متتابعة، كل مرحلة تخلص قبل اللي بعدها (وV-model تنويعة منه).
- **RAD** — تطوير سريع بـiterative development وsystem prototyping.
- **Agile** — منهجيات تركّز على البرمجة والتواصل وجه لوجه، ومنها Extreme Programming.
- **Function point** — وحدة تقدير حجم النظام من وجهة نظر المستخدم.
- **Scope creep** — زيادة الطلبات على المشروع، وأشهر سبب للتأخير.
- **Timeboxing** — موعد نهائي ثابت، ولو الوقت ضاق بنقلل الوظايف مش الموعد.

## مثال محلول
من السلايدات: التقدير على ثلاث خطوات لنظام حجمه 3,000 سطر كود.
```text
effort   = 1.4 × 3            = 4.2 person-months
schedule = 3.0 × 4.2^(1/3)    ≈ 4.8 months
team     = 4.2 ÷ 4.8          ≈ 0.9  →  شخص واحد
```
شرح: الـeffort بيتحسب من عدد آلاف أسطر الكود، والجدول الزمني من الـeffort بجذر تكعيبي، ومتوسط الفريق = مجموع الـperson-months مقسوم على الجدول. ومرحلة التخطيط مش داخلة في حساب الجدول ده.

## نقاط بتيجي في الامتحان
- مراحل إدارة المشروع: initiation وplanning وexecution وcontrol وclosure.
- اختيار المنهجية بيتوقف على وضوح المتطلبات والإلمام بالتكنولوجيا والتعقيد والموثوقية وضيق الوقت.
- Waterfall مناسب لما المتطلبات واضحة وثابتة، وAgile لما المتطلبات بتتغير.
- المجهود = 1.4 × عدد آلاف أسطر الكود، والجدول = 3.0 × person-months^(1/3).
- scope creep وtimeboxing وإدارة المخاطر هي أدوات مواجهة مشاكل المشروع.$md$),
  (3, $md$## الفكرة في 3 سطور
مرحلة التحليل بتجاوب: مين هيستخدم النظام، وإيه اللي هيعمله، وفين، وإمتى.
الخطوات التلاتة: نفهم الوضع الحالي (as-is)، نحدد التحسينات، ونعرّف متطلبات النظام الجديد (to-be).
المخرج النهائي هو system proposal اللي بيتقدم للجنة الموافقة في شكل walk-through.

## المصطلحات
- **Requirements determination** — تحويل الطلب العام في الـsystem request لقائمة دقيقة بما يجب أن يفعله النظام.
- **Functional requirement** — العمليات والبيانات اللي البرنامج لازم يعملها.
- **Non-functional requirement** — خصائص زي الأداء والأمان وسهولة الاستخدام.
- **Interview** — أكتر تقنية استخدامًا لاستخراج المتطلبات.
- **JAD** — جلسة منظمة لمجموعة مستخدمين مع facilitator محايد.
- **Questionnaire** — استبيان لما يكون المستخدمين كتير ومتفرقين.
- **Observation** — ملاحظة الناس وهي بتشتغل عشان تشوف المشاكل الحقيقية.
- **Root cause analysis** — الوصول لسبب المشكلة مش لشكلها.

## مثال محلول
من السلايدات: طلب المستخدم «عايز أشوف كل عميل اشترى الشهر ده» بيتحول كده:
- Functional: النظام يعرض قائمة العملاء اللي عندهم طلب في الشهر الحالي، مع إجمالي مشتريات كل عميل.
- Non-functional: الصفحة ترد في أقل من ثانيتين لأي عدد عملاء.
- Business: نعرف العملاء النشطين عشان نستهدفهم بالعروض.

شرح: نفس الطلب بيتفرّع لتلات أنواع، وكل نوع بيتكتب بشكل قابل للاختبار.

## نقاط بتيجي في الامتحان
- خمسة أنواع متطلبات: business وuser وfunctional وnon-functional وsystem.
- خمس تقنيات استخراج: interviews وJAD وquestionnaires وdocument analysis وobservation.
- الـJAD بتقلل الـscope creep بنسبة 50% تقريبًا، وفي منها e-JAD بمداخلات مجهولة.
- استراتيجيات التحليل: problem analysis وroot cause وduration analysis وactivity-based costing وbenchmarking وoutcome analysis وtechnology analysis وactivity elimination.
- مفيش استراتيجية أفضل من التانية؛ كل واحدة بتُختار حسب المشروع.$md$),
  (4, $md$## الفكرة في 3 سطور
الـuse case طريقة للتعبير عن متطلبات المستخدم، وبيوضح تفاعل النظام مع بيئته عن طريق الأنشطة اللي المستخدم بيعملها وردود فعل النظام.
بيتبني غالبًا جوه مقابلات المستخدمين أو جلسات JAD، ومخرجاته بتتحول لمتطلبات وظيفية من وجهة نظر المطور.
وبيستخدم كمان في بناء الـtest cases.

## المصطلحات
- **Actor** — شخص أو نظام أو جهاز بيتفاعل مع النظام.
- **Trigger** — الحدث اللي بيبدأ الـuse case.
- **Preconditions** — الحالة اللي لازم النظام يكون فيها قبل البداية.
- **Normal course** — الخطوات الأساسية والمدخلات والمخرجات.
- **Alternative course** — فرع منطقي بيوصل لنهاية ناجحة.
- **Exceptions** — أخطاء وظروف غير عادية بتوصل لنهاية غير ناجحة.
- **Postconditions** — الناتج النهائي، وبيعمل كـprecondition للـuse case اللي بعده.
- **Full-dressed** — الصيغة الشاملة المفصلة، مقابل صيغة أبسط غير رسمية.

## مثال محلول
من السلايدات: use case بصيغة full-dressed لطلب شراء.
```text
Use case: Place Order          ID: UC-3    Priority: High
Actor: Customer
Trigger: العميل يضغط "تأكيد الطلب"
Preconditions: العميل مسجل وداخل، والسلة فيها عنصر واحد على الأقل
Normal course:
  1. العميل يضغط تأكيد الطلب
  2. النظام يحسب الإجمالي والضريبة
  3. النظام يسجل الطلب ويرجّع رقم طلب
Alternative: لو الكارت مرفوض → يتحول لصفحة الدفع تاني وينتهي بنجاح لو الدفع عدّى
Exceptions: نفاد المخزون → رسالة خطأ والطلب مايتسجلش
Postconditions: طلب جديد متسجل بحالة "قيد التجهيز"
```

## نقاط بتيجي في الامتحان
- عناصر الـuse case: المعلومات الأساسية وactor وtrigger وpreconditions والـnormal والـalternative والـexceptions والـpostconditions.
- الـpostconditions بتاعة use case بتشتغل كـpreconditions لللي بعده.
- أربع خطوات للبناء: تحديد الـuse cases، الخطوات الرئيسية، العناصر جوه كل خطوة، والتأكيد بـrole-play مع المستخدمين.
- الـuse case بيوصف وجهة نظر المستخدم بس، فلازم يتحول لمتطلبات وظيفية للمطور.
- الـalternative بينتهي بنجاح، والـexception بينتهي بفشل.$md$),
  (5, $md$## الفكرة في 3 سطور
نمذجة العمليات طريقة رسومية لتمثيل إزاي نظام العمل المفروض يشتغل، وبتنمذج النظام الحالي أو الجديد سواء محوسب أو لأ.
الـlogical model بيوصف العمليات من غير ما يحدد إزاي بتتنفذ، والـphysical model بيدي المعلومات اللازمة لبنائه.
الأداة الأساسية هي الـDFD، وبتتحلل على مستويات لأن العملية أعقد من رسم واحد.

## المصطلحات
- **DFD** — Data Flow Diagram، رسم لتدفق البيانات بين العمليات والمخازن والكيانات.
- **Process** — نشاط أو وظيفة لسبب عمل محدد، وبيترقم.
- **Data flow** — قطعة بيانات أو تجميعة منطقية بتتحرك بين عنصرين.
- **Data store** — بيانات مخزنة، زي جدول أو ملف.
- **External entity** — شخص أو جهاز أو نظام خارج حدود النظام.
- **Context diagram** — النظام كله كنشاط واحد رقم 0، من غير data stores.
- **Level 0** — العمليات الرئيسية وعلاقتها بالمخازن والكيانات، وواحد بس لكل نظام.
- **Balancing** — كل معلومة في مستوى موجودة بدقة في المستوى اللي بعده.

## مثال محلول
من السلايدات: نظام مبيعات بسيط.
```text
Context diagram:   Customer ──order──▶ (0) Sales System ──receipt──▶ Customer
Level 0:           1. Validate order
                   2. Calculate total
                   3. Record sale
                   D1 Orders (data store)
```
شرح: الـcontext بيعرض النظام كله كنشاط واحد، والـlevel 0 بيفتحه لثلاث عمليات. التوازن معناه إن تدفق «order» اللي داخل للنظام في الـcontext لازم يظهر داخل العملية 1 في الـlevel 0.

## نقاط بتيجي في الامتحان
- عناصر الـDFD أربعة: process وdata flow وdata store وexternal entity.
- الـcontext diagram فيه عملية واحدة رقم 0 ومن غير data stores.
- كل نموذج له level 0 واحد بس، وعدد عمليات الـlevel 1 بيساوي عدد عمليات الـlevel 0.
- كل DFD فيه على الأقل 3 عمليات وعلى الأكثر 7–9.
- الـprocess descriptions بتتكتب بـStructured English أو decision trees أو decision tables.$md$),
  (6, $md$## الفكرة في 3 سطور
نمذجة البيانات بتعرّف إزاي البيانات بتتنظم وتُعرض، وبتبدأ في التحليل بـlogical data model وتكمل في التصميم بـphysical.
الأداة هي الـERD، وبتوضح الكيانات وخصائصها والعلاقات بينها.
الـERD بيتحقق منه بإرشادات التصميم والـnormalization ومطابقته مع الـDFDs.

## المصطلحات
- **Entity** — شخص أو مكان أو حدث أو شيء بنجمع عنه بيانات، وله أكتر من instance.
- **Attribute** — معلومة عن الـentity، والـidentifier بيميز الـinstance.
- **Relationship** — ارتباط بين كيانين، وله parent وchild وبيتسمى بفعل.
- **Cardinality** — نسبة instances الأب للابن: 1:1 أو 1:N أو M:N.
- **Modality** — null يعني الابن يقدر يوجد من غير أب، وnot null يعني مستحيل.
- **Intersection entity** — كيان بيتضاف لتخزين معلومات علاقة M:N.
- **Data dictionary** — مكان حفظ الـmetadata للكيانات والخصائص والعلاقات.
- **Normalization** — 1NF و2NF و3NF، وبتشيل تكرار البيانات.

## مثال محلول
من السلايدات: عميل بيعمل طلبات.
```text
CUSTOMER ──1── places ──N── ORDER
CUSTOMER: id (identifier), name
ORDER:    id (identifier), date, total
Cardinality: 1:N  (عميل واحد له أكتر من طلب)
Modality:    not null على ناحية ORDER
```
شرح: العميل الواحد ليه كذا طلب، وكل طلب لازم يكون تابع لعميل (not null)، فمستحيل يوجد طلب من غير عميل.

## نقاط بتيجي في الامتحان
- الفرق بين logical وphysical data model.
- خطوات الـintersection entity: نشيل خط الـM:N، نضيف كيان في النص، نضيف علاقتين 1:N، ونسّمّيها.
- الـidentifier بيميز الـinstance، ولو أكتر من خصيصة بيتجمعوا يبقى concatenated identifier.
- التحقق من الـERD: إرشادات التصميم + normalization + مطابقة الـDFDs.
- الـCRUD matrix بتوضح أي عملية بتعمل create/read/update/delete على أي entity.$md$)
)
update lessons l
   set summary_md = v.md,
       updated_at = now()
  from v
 where l.subject_id = (select id from grade_subjects where slug = 'system-analysis-it302')
   and l.number = v.n
returning l.number, length(l.summary_md) as len;