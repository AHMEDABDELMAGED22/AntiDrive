-- 026: rewrite the Advanced Web (IT351) lesson explanations in the fixed structure.
with v(n, md) as (
values
  (1, $md$## الفكرة في 3 سطور
تطبيق الويب برنامج بيشتغل على الإنترنت مش على جهازك، وبيتبني عادةً كـ3-tier: client وserver وdatabase.
المتصفح بيبعت HTTP request والسيرفر بيرد بـresponse فيها status code وheaders وbody.
الصفحة نفسها بتتبني بـHTML: عناصر (tags) وattributes، ومترتبة في شجرة head وbody.

## المصطلحات
- **3-tier** — عميل (المتصفح) وسيرفر (بيشغّل الكود) وقاعدة بيانات.
- **Static page** — محتواها ثابت في الملف زي ما هو.
- **Dynamic page** — السيرفر بيولّد محتواها وقت الطلب (مثلاً من قاعدة البيانات).
- **HTTP** — البروتوكول اللي بين المتصفح والسيرفر: request وresponse.
- **Status code** — 200 تمام، 404 مش موجود، 500 خطأ في السيرفر.
- **Tag / Attribute** — العنصر في HTML، والخصيصة اللي عليه زي id وclass وsrc.
- **URL** — protocol + domain + path، وأحيانًا query string.

## مثال محلول
من السلايدات: المتصفح بيطلب صفحة والسيرفر بيرد.
```text
GET /index.html HTTP/1.1        ← المتصفح بيطلب
HTTP/1.1 200 OK                 ← السيرفر بيرد
Content-Type: text/html
<body> ... </body>
```
والصفحة اللي بيرد بيها:
```html
<!DOCTYPE html>
<html>
<head><title>My Page</title></head>
<body><h1>Hello</h1></body>
</html>
```
شرح: الـrequest فيه المسار، والـresponse فيها الكود 200 والمحتوى. لو المسار غلط السيرفر بيرد 404.

## نقاط بتيجي في الامتحان
- مكونات تطبيق الويب الخمسة: HTTP server وclient وdatabase server وسيرفر الكود وملفات HTML.
- الفرق بين static وdynamic page.
- معاني 200 و404 و500.
- HTML عناصرها بتبدأ بـtag وتقفل بـclosing tag، وفيه عناصر standalone زي <br>.
- CSS بيفصل الشكل عن المحتوى، وJavaScript بيضيف السلوك.$md$),
  (2, $md$## الفكرة في 3 سطور
CSS بتحدد شكل عناصر HTML: الألوان والخطوط والمسافات والترتيب.
كلمة cascading معناها إن التنسيق بيتنقل من الأعلى للأدنى، ولو أكتر من قاعدة بتنطبق بيفوز الأعلى أولوية (specificity).
تلات طرق لإضافة CSS، والأفضل فيهم الملف الخارجي.

## المصطلحات
- **Inline CSS** — في attribute اسمه style جوه العنصر نفسه.
- **Internal CSS** — بلوك <style> جوه الـhead.
- **External CSS** — ملف .css منفصل بيتوصل بـ<link>.
- **Selector** — المحدد: اسم عنصر (p) أو كلاس (.card) أو id (#header).
- **Specificity** — أولوية القاعدة لما أكتر من قاعدة تنطبق على نفس العنصر.
- **Padding / Margin** — مسافة جوه العنصر / مسافة برّه.
- **Inheritance** — خصائص زي الخط واللون بتتنقل من الأب للابن، وmargin وborder لأ.

## مثال محلول
من السلايدات: تنسيق كارت بملف خارجي.
```html
<link rel="stylesheet" href="style.css">
<p class="note">Important</p>
```
```css
p { color: #333; font-family: Arial; }
.note { background-color: #fff3cd; padding: 8px; border: 1px solid #ffe08a; }
#header { font-size: 24px; }
```
شرح: p بيأثر على كل الفقرات، و.note على أي عنصر واخد الكلاس ده، و#header على العنصر اللي id بتاعه header بس. لو حصل تعارض، الـid بيكسب الكلاس، والكلاس بيكسب اسم العنصر.

## نقاط بتيجي في الامتحان
- ترتيب الأولوية: inline ثم id ثم class ثم element.
- الملف الخارجي أفضل لأنه reusable وبيتحفظ في الكاش.
- الكلاس بيتكرر على أكتر من عنصر، والـid فريد.
- padding جوه العنصر وmargin برّه، والاتنين مش بيتورثوا.
- visibility: hidden بيخفي ويسيب المكان، وdisplay: none بيشيله من التخطيط.$md$),
  (3, $md$## الفكرة في 3 سطور
المتصفح بيرتب العناصر بترتيب الكود، وده اسمه normal flow، وكل عنصر له نوع عرض.
الـpositioning بيخرج العنصر عن التدفق الطبيعي ويحطه في مكان محدد.
قبل Flexbox وGrid كان التخطيط بيتعمل بـfloat، ودول أسهل وأدق.

## المصطلحات
- **Normal flow** — الترتيب الطبيعي للعناصر زي ما هي مكتوبة.
- **block** — بياخد سطر لوحده زي div وp.
- **inline** — بيمشي جوه السطر زي span وa.
- **display: none** — بيخفي العنصر ويشيله من التخطيط.
- **position: relative** — بيتحرك بالنسبة لمكانه الأصلي.
- **position: absolute** — بيتحرك بالنسبة لأقرب أب عنده position.
- **position: fixed** — بيتثبت بالنسبة للشاشة فمايتحركش مع السكرول.
- **z-index** — مين فوق مين.

## مثال محلول
من السلايدات: شريط علوي ثابت وصندوق في نص الشاشة.
```css
.topbar { position: fixed; top: 0; left: 0; right: 0; z-index: 10; }
.wrap { position: relative; }
.badge { position: absolute; top: 8px; right: 8px; }
.hidden { display: none; }
.invisible { visibility: hidden; }
```
شرح: الـfixed بيفضل في مكانه مع السكرول، والـabsolute بيتحرك جوه أقرب أب عنده position (وهنا .wrap)، والـdisplay: none بيشيل العنصر خلاص بينما visibility: hidden بيسيب مكانه فاضي.

## نقاط بتيجي في الامتحان
- أنواع العرض: block وinline وinline-block وnone.
- الفرق بين display: none وvisibility: hidden.
- absolute بيتحرك بالنسبة لأقرب أب عنده position، مش للصفحة.
- fixed بيتثبت على الشاشة، وsticky بيثبت لما توصل لنقطة.
- float بيخلي النص يلف حوالين العنصر، وclear بتمنع الالتفاف.$md$),
  (4, $md$## الفكرة في 3 سطور
Flexbox تخطيط في بعد واحد (صف أو عمود)، وبيتحكم في توزيع المسافات والمحاذاة تلقائي.
بتحوّل الأب لـflex container بـdisplay: flex، وكل أبنائه المباشرين بيبقوا flex items.
أنسب من float لأنه بيراعي أحجام المحتوى وبيوزع المساحة لوحده.

## المصطلحات
- **flex container** — العنصر اللي عليه display: flex.
- **flex item** — كل ابن مباشر للـcontainer.
- **flex-direction** — اتجاه العناصر: row أو column.
- **justify-content** — التوزيع على المحور الرئيسي.
- **align-items** — المحاذاة على المحور المتقاطع.
- **flex-wrap** — بيسمح للعناصر تنزل سطر جديد بدل ما تتزنق.
- **gap** — المسافة بين العناصر.
- **flex-grow / flex-shrink / flex-basis** — تتمدد إزاي، تتقلّص إزاي، وحجمها الأساسي.

## مثال محلول
من السلايدات: كروت جنب بعض على الشاشة الكبيرة وتحت بعض على الموبايل.
```css
.cards { display: flex; flex-wrap: wrap; gap: 16px; }
.card  { flex: 1 1 220px; }
```
شرح: flex-wrap بيسمح بالالتفاف، وflex: 1 1 220px معناها يبدأ من 220px، يتمدد ويتقلّص حسب المساحة. على شاشة ضيقة الكروت بتنزل تحت بعض لوحدها من غير أي media query.

## نقاط بتيجي في الامتحان
- Flexbox بعد واحد، وGrid بعدين.
- القيمة الافتراضية لـflex-direction هي row، ولـflex-wrap هي nowrap.
- justify-content للمحور الرئيسي وalign-items للمتقاطع.
- عشان توسّط رأسياً بـcolumn لازم يكون فيه ارتفاع للكونتينر.
- flex: 1 1 auto هي اختصار grow وshrink وbasis.$md$),
  (5, $md$## الفكرة في 3 سطور
CSS Grid تخطيط في بعدين (صفوف وأعمدة مع بعض)، وبيتناسب مع تصميم الصفحة الكامل.
بتحوّل الأب لـgrid container بـdisplay: grid، وبتحدد الأعمدة والصفوف.
عمليًا Grid لشكل الصفحة، وFlexbox جوه الكروت والأزرار.

## المصطلحات
- **grid container** — العنصر اللي عليه display: grid.
- **grid item** — كل ابن مباشر للـcontainer.
- **grid-template-columns** — عدد الأعمدة وعرض كل واحد.
- **fr** — وحدة بتوزع المساحة الفاضلة بنسب.
- **repeat()** — اختصار لتكرار نمط الأعمدة.
- **gap** — المسافة بين الصفوف والأعمدة.
- **grid-column / grid-row** — مكان العنصر في الشبكة.
- **grid-template-areas** — تسمية المناطق وترتيبها بالاسم.

## مثال محلول
من السلايدات: ليّاوت 3 أعمدة بيتحول لعمود واحد على الموبايل.
```css
.layout {
  display: grid;
  grid-template-columns: 200px 1fr 200px;
  gap: 20px;
}
@media (max-width: 700px) {
  .layout { grid-template-columns: 1fr; }
}
```
شرح: العمودين الجانبيين 200px، والمحتوى الرئيسي واخد 1fr يعني كل المساحة الفاضلة. وفي الموبايل بقى عمود واحد بس بتغيير سطر واحد.

## نقاط بتيجي في الامتحان
- Grid بعدين وFlexbox بعد واحد.
- fr بتوزع المساحة الفاضلة بعد الأعمدة الثابتة.
- auto-fill بيعمل مسارات فاضية، وauto-fit بيشيلها.
- العناصر بتتدفق بالصفوف افتراضيًا مش بالأعمدة.
- قبل Grid كان التخطيط بـfloat أو tables، ودول أتعب في الـresponsive.$md$),
  (6, $md$## الفكرة في 3 سطور
JavaScript لغة بتشتغل في المتصفح وبتخلي الصفحة تفاعلية، وبتتنفذ من الكود المصدري (interpreted) من غير ملف تنفيذي.
الكود بيتحط جوه <script> أو في ملف .js منفصل، والأفضل في آخر الـbody أو بـdefer.
أهم فكرة فيها إنها بتوصل لعناصر الصفحة وتغيّرها عن طريق الـDOM.

## المصطلحات
- **var** — الطريقة القديمة، وليها مشاكل في النطاق.
- **let** — متغير ممكن يتغير ونطاقه البلوك.
- **const** — ثابت مايعادش تعيينه.
- **== / ===** — مقارنة بالقيمة بعد تحويل النوع / بالقيمة والنوع مع بعض.
- **function / arrow function** — طريقتين لتعريف الدوال.
- **console.log** — طباعة للتشخيص في أدوات المطور.
- **DOM** — شجرة كائنات الصفحة اللي JavaScript بتعدل فيها.

## مثال محلول
من السلايدات: متغيرات وطباعة ومقارنة.
```html
<script>
  let count = 0;
  const name = "Ali";
  count = count + 1;
  console.log("Hello " + name + ", count = " + count);

  console.log("5" == 5);    // true  (تحويل نوع)
  console.log("5" === 5);   // false (نوع مختلف)
</script>
```
شرح: const مابيتعادش تعيينه، وlet بيتغير. و== بتحوّل النص لرقم قبل المقارنة، و=== بتقارن النوع كمان فبترجّع false.

## نقاط بتيجي في الامتحان
- الفرق بين let وconst وvar.
- == بتحوّل النوع، و=== لأ، فالأأمن ===.
- وضع السكربت في آخر الـbody بيحسّن سرعة عرض الصفحة.
- الأنواع: number وstring وboolean وnull وundefined وobject وarray.
- JavaScript مش Java، والملف الخارجي .js ومابيحتويش على <script>.$md$),
  (7, $md$## الفكرة في 3 سطور
الفورم هو البوابة اللي المستخدم بيدخل منها البيانات، وعناصره هي الوسيلة الأساسية للإدخال.
البيانات بتتبعت للسيرفر بـGET (في الـURL) أو POST (في جسم الطلب).
الأحداث هي اللي بتخلي الصفحة تتفاعل، والتحقق في المتصفح بيسرّع التجربة بس مش بديل عن التحقق على السيرفر.

## المصطلحات
- **GET** — البيانات في الـURL، مناسبة للبحث ومابتنفعش للبيانات الحساسة.
- **POST** — البيانات في جسم الطلب، مناسبة للبيانات الحساسة والكميات الكبيرة.
- **action** — العنوان اللي الفورم بيتبعت له.
- **validation** — التحقق من المدخلات قبل الإرسال.
- **event** — حدث زي click وsubmit وchange وinput وload.
- **addEventListener** — الطريقة الأفضل لربط حدث بدالة.
- **preventDefault** — بيمنع السلوك الافتراضي زي إرسال الفورم.
- **CGI** — طريقة قديمة لتشغيل برنامج على السيرفر وردّه للمتصفح.

## مثال محلول
من السلايدات: فورم بيتحقق من الإيميل قبل الإرسال.
```html
<form id="f" action="/signup" method="post">
  <input id="email" name="email">
  <button type="submit">Send</button>
</form>
<script>
  document.getElementById("f").addEventListener("submit", function (e) {
    const email = document.getElementById("email").value;
    if (!email.includes("@")) {
      e.preventDefault();
      alert("Enter a valid email");
    }
  });
</script>
```
شرح: لو الإيميل مش فيه @ بنمنع الإرسال بـpreventDefault ونعرض رسالة، ولو سليم الفورم بيتبعت بـPOST للعنوان /signup.

## نقاط بتيجي في الامتحان
- GET في الـURL وPOST في جسم الطلب.
- validation في المتصفح مش كفاية، لازم تحقق على السيرفر كمان.
- addEventListener أفضل من onclick لأنه بيسمح بأكتر من handler.
- preventDefault بتمنع السلوك الافتراضي، وstopPropagation بتوقف انتشار الحدث.
- CGI هي اللي مهّدت لتطبيقات الويب الديناميكية زي PHP.$md$),
  (8, $md$## الفكرة في 3 سطور
لما الصفحة بتتحمل، المتصفح بيبني منها شجرة كائنات اسمها DOM، والـdocument هو الجذر.
JavaScript بتقرأ وتعدّل الصفحة عن طريق الشجرة دي من غير ما تعمل reload.
كل عنصر HTML هو node في الشجرة، وتحته أبناؤه.

## المصطلحات
- **DOM** — شجرة كائنات الصفحة اللي الكود بيشتغل عليها.
- **document.getElementById** — بيجيب عنصر بالـid.
- **querySelector / querySelectorAll** — بيدور بمحدد CSS، والأول بيرجّع أول تطابق.
- **innerHTML / textContent** — المحتوى كـHTML / كنص خام.
- **classList** — add وremove وtoggle للكلاسات.
- **createElement + appendChild** — إنشاء عنصر وإضافته للصفحة.
- **remove** — بيشيل العنصر من الشجرة.

## مثال محلول
من السلايدات: زرار «أضف مهمة» بيضيف عنصر للقائمة.
```html
<input id="task"><button id="add">Add</button>
<ul id="list"></ul>
<script>
  document.getElementById("add").addEventListener("click", function () {
    const text = document.getElementById("task").value;
    if (!text) return;
    const li = document.createElement("li");
    li.textContent = text;
    document.getElementById("list").appendChild(li);
    document.getElementById("task").value = "";
  });
</script>
```
شرح: بنقرأ قيمة الحقل، نعمل li جديدة، نحط النص جواها بـtextContent، ونضيفها للـul. الصفحة مابتعملش reload، وده أساس أي واجهة تفاعلية.

## نقاط بتيجي في الامتحان
- الـdocument هو جذر الشجرة، وتحته html وفيه head وbody.
- textContent بيحط نص، وinnerHTML بيفسّر HTML.
- createElement + appendChild لإضافة عنصر، وremove لمسحه.
- classList.add/remove/toggle لتغيير الشكل من غير لمس الـstyle مباشرة.
- كل ده بيحصل من غير reload.$md$),
  (9, $md$## الفكرة في 3 سطور
addEventListener بيربط حدث بدالة، وبيضيف من غير ما يمسح اللي قبله.
الحدث بيوصل للدالة كـevent object فيه معلومات عن العنصر ونوع الحدث.
الأحداث بتنتشر من العنصر للأب (bubbling)، وده اللي بيسمح بـevent delegation.

## المصطلحات
- **addEventListener(type, handler)** — يضيف handler لنوع حدث معيّن.
- **event.target** — العنصر اللي حصل عليه الحدث فعلاً.
- **event.type** — نوع الحدث.
- **preventDefault()** — بيمنع السلوك الافتراضي.
- **stopPropagation()** — بيوقف انتشار الحدث للأب.
- **bubbling** — انتشار الحدث من العنصر لأعلى.
- **event delegation** — listener واحد على الأب بيتعامل مع كل الأبناء.
- **window / document** — كائنات ينفع تحط عليها listeners زي resize وload.

## مثال محلول
من السلايدات: delegation على قائمة.
```html
<ul id="list">
  <li>Milk</li><li>Bread</li>
</ul>
<script>
  document.getElementById("list").addEventListener("click", function (e) {
    if (e.target.tagName === "LI") {
      e.target.classList.toggle("done");
    }
  });
</script>
```
شرح: listener واحد على الـul بيمسك ضغطات كل الـli عن طريق e.target. لو ضفنا عناصر جديدة بعدين، بتشتغل من غير ما نضيف listener جديد.

## نقاط بتيجي في الامتحان
- addEventListener بيسمح بأكتر من handler لنفس العنصر ونفس الحدث، وonclick بيستبدل.
- preventDefault لمنع السلوك الافتراضي، وstopPropagation لإيقاف الانتشار.
- event delegation أوفر من listener على كل عنصر.
- listeners بتشتغل على window وdocument مش بس على عناصر HTML.
- bubbling هي اللي بتخلي الحدث يوصل للأب.$md$),
  (10, $md$## الفكرة في 3 سطور
PHP لغة سكربت مفتوحة المصدر بتشتغل على السيرفر (server-side) وبتندمج جوه HTML.
السيرفر هو اللي بينفّذ الكود وبيبعت للمتصفح HTML جاهز، فالمستخدم مايشوفش كود PHP.
بتستخدم أساسًا لبناء مواقع ديناميكية بتتعامل مع قواعد بيانات.

## المصطلحات
- **server-side** — الكود بيتنفذ على السيرفر مش في المتصفح.
- **<?php ... ?>** — البلوك اللي بيتكتب فيه كود PHP.
- **$variable** — المتغيرات بتبدأ بعلامة $، ومش محتاجة تعريف نوع.
- **echo / print** — الطباعة في مخرجات الصفحة.
- **define()** — تعريف ثابت.
- **.php** — امتداد الملف.
- **;** — كل أمر بينتهي بيها.

## مثال محلول
من السلايدات: صفحة PHP بسيطة.
```php
<?php
  define("SITE", "AntiDrive");
  $name = "Ali";
  $age = 20;
  echo "Welcome to " . SITE . ", " . $name;
  echo "<br>";
  echo "Age: $age";     // علامات التنصيص المزدوجة بتفهم المتغير
?>
```
شرح: السيرفر بينفّذ الكود وبيبعت للمتصفح نص HTML جاهز. علامات التنصيص المزدوجة بتستبدل $age بقيمته، والمفردة مابتستبدلش.

## نقاط بتيجي في الامتحان
- PHP server-side، والمستخدم مايشوفش الكود.
- المتغيرات بتبدأ بـ$ ومش محتاجة تعريف نوع.
- echo وprint للطباعة، والأوامر بتنتهي بـ;.
- التعليقات // و# و/* */.
- PHP بتشتغل على Windows وLinux ومع Apache، وده اللي خلاها منتشرة.$md$),
  (11, $md$## الفكرة في 3 سطور
الدرس ده بيكمل أساسيات PHP: الشروط والحلقات والمصفوفات والدوال.
المصفوفات نوعين: indexed بفهارس أرقام، وassociative بمفاتيح بأسماء.
وفرق مهم بين == و=== في المقارنة.

## المصطلحات
- **if / elseif / else** — الشروط.
- **switch** — مقارنة قيمة على حالات.
- **while / do...while / for** — الحلقات.
- **foreach** — المرور على المصفوفة، وهي الأهم مع المصفوفات.
- **indexed array** — فهارس أرقام تبدأ من 0.
- **associative array** — مفاتيح بأسماء زي "name" => "Ali".
- **== / ===** — مقارنة بالقيمة بعد تحويل النوع / بالقيمة والنوع.
- **superglobals** — $_GET و$_POST و$_SERVER، بيانات الطلب للكود.

## مثال محلول
من السلايدات: مصفوفة أسماء وطباعتها.
```php
<?php
  $student = ["name" => "Ali", "age" => 20];
  $grades = [90, 75, 88];

  foreach ($student as $key => $value) {
    echo "$key: $value<br>";
  }

  $sum = 0;
  for ($i = 0; $i < count($grades); $i++) {
    $sum += $grades[$i];
  }
  echo "Average: " . ($sum / count($grades));

  var_dump("5" == 5);   // true
  var_dump("5" === 5);  // false
?>
```
شرح: foreach بتلف على المفتاح والقيمة مع بعض، وcount بترجّع عدد العناصر، و== بتحوّل النوع فبترجّع true بينما === بترجّع false.

## نقاط بتيجي في الامتحان
- المصفوفة indexed فهارسها من 0، والـassociative مفاتيحها أسماء.
- foreach هي الأنسب للمرور على المصفوفات.
- "5" == 5 صح، و"5" === 5 غلط.
- دوال المصفوفات: count وarray_push وsort.
- $_GET و$_POST بيوصلوا بيانات الفورم للكود.$md$),
  (12, $md$## الفكرة في 3 سطور
PHP بتتصل بقواعد البيانات، وMySQL أشهر نظام مستخدم معاها.
الاتصال بيتم بـmysqli أو PDO، وبعده بتعمل الجداول وتضيف وتقرأ وتعدّل.
أهم نقطة أمنية: ماتحطش مدخلات المستخدم في الاستعلام مباشرة، استخدم prepared statements.

## المصطلحات
- **mysqli** — امتداد PHP المحسّن للتعامل مع MySQL.
- **PDO** — طبقة عامة بتشتغل مع أكتر من نوع قاعدة بيانات.
- **CREATE DATABASE / CREATE TABLE** — إنشاء قاعدة بيانات وجدول.
- **INSERT / SELECT / UPDATE / DELETE** — إضافة وقراءة وتعديل ومسح.
- **prepared statement** — استعلام بباراميترات منفصلة عن القيم.
- **SQL Injection** — هجوم بيحط كود SQL جوه مدخلات المستخدم.
- **cross-platform** — شغالة على أكتر من نظام تشغيل.

## مثال محلول
من السلايدات: إضافة صف وقراءته بأمان.
```php
<?php
  $conn = new mysqli("localhost", "root", "", "school");
  if ($conn->connect_error) die("Connection failed");

  $stmt = $conn->prepare("INSERT INTO students (name, age) VALUES (?, ?)");
  $stmt->bind_param("si", $name, $age);
  $name = "Ali"; $age = 20;
  $stmt->execute();

  $result = $conn->query("SELECT name, age FROM students");
  while ($row = $result->fetch_assoc()) {
    echo $row["name"] . " - " . $row["age"] . "<br>";
  }
?>
```
شرح: القيم بتتبعت بـbind_param مش متلزّقة في نص الاستعلام، فمستحيل المستخدم يحقن SQL. والقراءة بـfetch_assoc بترجّع صف كـarray بمفاتيح الأعمدة.

## نقاط بتيجي في الامتحان
- الاتصال بـmysqli أو PDO، والاتنين بيدعموا MySQL.
- خطوات العمل: CREATE DATABASE ثم CREATE TABLE ثم INSERT ثم SELECT.
- prepared statements هي الحماية من SQL Injection.
- التحقق من المدخلات على السيرفر مش في المتصفح بس.
- MySQL مجانية وسريعة وبتستخدمها مواقع كبيرة زي فيسبوك وويكيبيديا.$md$)
)
update lessons l
   set summary_md = v.md,
       updated_at = now()
  from v
 where l.subject_id = (select id from grade_subjects where slug = 'advanced-web-it351')
   and l.number = v.n
returning l.number, length(l.summary_md) as len;