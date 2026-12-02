-- 024: rewrite the Advanced Database (IT304) lesson explanations in the fixed structure.
with v(n, md) as (
values
  (1, $md$## الفكرة في 3 سطور
قاعدة البيانات العلائقية هي مجموعة من العلاقات (relations)، والعلاقة هي جدول ثنائي الأبعاد فيه صفوف وأعمدة.
الفكرة دي جت من نموذج E. F. Codd سنة 1970، وهو الأساس اللي كل RDBMS مبني عليه.
قبل ما تكتب أي SQL، بتصمّم بـER model: كيانات وعلاقات بينها، وبعدها تحوّلها لجداول.

## المصطلحات
- **Relation** — الجدول نفسه؛ مجموعة صفوف من نفس الشكل.
- **Tuple / Row** — صف واحد في الجدول.
- **Attribute / Column** — عمود في الجدول، وله نوع بيانات.
- **Primary key** — العمود اللي يميز كل صف، وبيتعلم بـ# في الـER diagram.
- **Foreign key** — عمود بيربط صف في جدول بصف في جدول تاني.
- **ER model** — رسم الكيانات والعلاقات قبل تحويلها لجداول.
- **Entity** — الكيان اللي بيتحول لجدول، واسمه مفرد وبالحروف الكبيرة.

## مثال محلول
من السلايدات: العلاقة بين EMPLOYEE وDEPARTMENT مكتوبة «assigned to»، ومعاها ملاحظتين من وصف العمل:
- «Assign one or more employees to a department» → موظف واحد على الأقل لكل قسم.
- «Some departments do not yet have assigned employees» → القسم ممكن يكون من غير موظفين.

النتيجة: العلاقة one-to-many من DEPARTMENT لـEMPLOYEE، والـforeign key بيتحط في EMPLOYEE.
وبعد ما الجداول تتكوّن، أبسط استعلام بيرجّع صفوف:
```sql
SELECT last_name, salary
FROM employees
WHERE salary > 5000;
```

## نقاط بتيجي في الامتحان
- Codd اقترح النموذج العلائقي سنة 1970، وهو أساس الـRDBMS.
- العلاقة = جدول، والصف = tuple، والعمود = attribute.
- في الـER: mandatory بـ* وoptional بـo، والـprimary key بـ# والـsecondary بـ(#).
- one-to-many: الـforeign key بيتحط في الجدول اللي في الناحية many.
- الـER diagram بيتعمل من وصف العمل (business specifications) مش من الكود.$md$),
  (2, $md$## الفكرة في 3 سطور
دوال المجموعة (group functions) بتشتغل على مجموعة صفوف وترجّع نتيجة واحدة لكل مجموعة، مش صف لكل صف.
أشهرها AVG وSUM وMIN وMAX وCOUNT، ومعاها STDDEV وVARIANCE.
GROUP BY بتقسّم الصفوف لمجموعات، وHAVING بتفلتر المجموعات بعد التجميع.

## المصطلحات
- **Group function** — دالة بتاخد عمود على مجموعة صفوف وترجّع قيمة واحدة.
- **COUNT(*)** — عدد كل الصفوف، بما فيها اللي فيها NULL.
- **COUNT(expr)** — عدد الصفوف اللي العمود فيها مش NULL.
- **GROUP BY** — بيقسّم الصفوف لمجموعات حسب عمود.
- **HAVING** — شرط على المجموعة بعد التجميع، مش على الصف.
- **DISTINCT** — جوه الدالة بتخليها تحسب القيم المختلفة بس.

## مثال محلول
من السلايدات: متوسط وأعلى وأقل ومجموع الرواتب للموظفين اللي وظيفتهم فيها REP.
```sql
SELECT AVG(salary), MAX(salary), MIN(salary), SUM(salary)
FROM employees
WHERE job_id LIKE '%REP%';
```
النتيجة: أربع قيم في صف واحد، لأن الدوال دي بتجمّع كل الصفوف اللي عدّت من WHERE.
ولو عايز التجميع لكل قسم لوحده:
```sql
SELECT department_id, AVG(salary)
FROM employees
GROUP BY department_id
HAVING AVG(salary) > 8000;
```

## نقاط بتيجي في الامتحان
- COUNT(*) بيعد كل الصفوف، وCOUNT(column) بيتجاهل NULL.
- دوال المجموعة بتتجاهل NULL في الحساب (ما عدا COUNT(*)).
- WHERE بتفلتر الصفوف قبل التجميع، وHAVING بعد التجميع.
- أي عمود في SELECT مع دالة مجموعة لازم يكون في GROUP BY.
- MIN وMAX بيشتغلوا على الأرقام والتواريخ والنصوص، وAVG وSUM للأرقام بس.$md$),
  (3, $md$## الفكرة في 3 سطور
الـDDL هي أوامر تعريف البيانات اللي بتبني الجداول وتغيّر شكلها: CREATE وALTER وDROP.
قبل ما تعمل جدول، لازم تعرف اسمه صح، وأعمدة كل واحد نوعها إيه، والقيود (constraints) اللي عليه.
القيود هي اللي بتحمي البيانات: NOT NULL وUNIQUE وPRIMARY KEY وFOREIGN KEY وCHECK.

## المصطلحات
- **Database object** — table أو view أو sequence أو index أو synonym.
- **Naming rules** — الاسم يبدأ بحرف، من 1 لـ30 حرف، حروف وأرقام و_ و$ و#، ومش كلمة محجوزة.
- **Data type** — نوع العمود: CHAR وVARCHAR2 وNUMBER وDATE.
- **NOT NULL** — العمود مايقبلش قيمة فاضية.
- **PRIMARY KEY** — مفتاح فريد لكل صف، ومش بيقبل NULL.
- **FOREIGN KEY** — بيربط العمود بمفتاح في جدول تاني.
- **CHECK** — شرط على القيمة المسموح بيها في العمود.

## مثال محلول
من السلايدات: إنشاء جدول بسيط مع قيود.
```sql
CREATE TABLE employees (
  employee_id  NUMBER(6)   PRIMARY KEY,
  last_name    VARCHAR2(25) NOT NULL,
  email        VARCHAR2(25) UNIQUE,
  hire_date    DATE        DEFAULT SYSDATE,
  salary       NUMBER(8,2) CHECK (salary > 0)
);
```
شرح: employee_id مفتاح أساسي، وlast_name إجباري، وemail فريد، وhire_date بياخد تاريخ اليوم لو مفيش قيمة، وsalary لازم يكون أكبر من صفر.

## نقاط بتيجي في الامتحان
- أسماء الجداول والأعمدة: تبدأ بحرف، 1–30 حرف، ومش كلمة محجوزة.
- PRIMARY KEY = UNIQUE + NOT NULL في قيد واحد.
- FOREIGN KEY بيربط بجدول تاني، والقيمة لازم تكون موجودة هناك أو NULL.
- ينفع تعمل جدول من استعلام بـCREATE TABLE ... AS SELECT.
- ALTER TABLE بتضيف أو تعدّل عمود أو قيد، وDROP TABLE بتمسح الجدول كله.$md$),
  (4, $md$## الفكرة في 3 سطور
DML هي أوامر تعديل البيانات: INSERT لإضافة صفوف، UPDATE لتعديلها، DELETE لمسحها، وTRUNCATE لتفريغ الجدول.
مجموعة أوامر DML بيعملوا مع بعض معاملة (transaction) واحدة، وبتتحكم فيها بـCOMMIT وROLLBACK وSAVEPOINT.
COMMIT بيثبّت، وROLLBACK بيرجّع كل حاجة قبل آخر COMMIT.

## المصطلحات
- **INSERT** — بيضيف صف جديد، وبتحدد الأعمدة أو تسيبها بترتيب الجدول.
- **UPDATE** — بيعدّل قيم صفوف موجودة، والشرط في WHERE هو اللي بيحدد أي صفوف.
- **DELETE** — بيمسح صفوف حسب WHERE، وينفع ترجع بـROLLBACK.
- **TRUNCATE** — بيفرّغ الجدول كله، أسرع، ومش DML ومش بيرجع بـROLLBACK.
- **COMMIT** — بيثبّت المعاملة نهائي.
- **ROLLBACK** — بيلغي كل التعديلات من آخر COMMIT.
- **SAVEPOINT** — نقطة وسط المعاملة ينفع ترجع لها لوحدها.

## مثال محلول
من السلايدات: إضافة قسم جديد بكل أعمدته.
```sql
INSERT INTO departments (department_id, department_name, manager_id, location_id)
VALUES (70, 'Public Relations', 100, 1700);
```
شرح: الأعمدة مكتوبة بالترتيب، والقيم بنفس الترتيب. ولو عايز تلغي قبل ما تثبّت:
```sql
DELETE FROM departments WHERE department_id = 70;
ROLLBACK;
```

## نقاط بتيجي في الامتحان
- INSERT بيضيف صف واحد بالشكل ده، والإضافة الجماعية بـINSERT ... SELECT.
- UPDATE وDELETE من غير WHERE بيأثروا على الجدول كله.
- TRUNCATE مش DML، ومابينفعش يتلغي بـROLLBACK.
- COMMIT وROLLBACK وSAVEPOINT هما أدوات التحكم في المعاملة.
- FOR UPDATE في SELECT بيقفل الصفوف لحد ما المعاملة تخلص.$md$)
)
update lessons l
   set summary_md = v.md,
       updated_at = now()
  from v
 where l.subject_id = (select id from grade_subjects where slug = 'advanced-database-it304')
   and l.number = v.n
returning l.number, length(l.summary_md) as len;