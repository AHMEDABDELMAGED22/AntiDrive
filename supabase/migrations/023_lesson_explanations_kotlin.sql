-- 023: rewrite the Kotlin (IT301) lesson explanations in the fixed structure:
-- idea in 3 lines, terms, one solved slide example, exam points.
-- Content only: updates lessons.summary_md for the 6 Kotlin lessons.
with v(n, md) as (
values
  (1, $md$## الفكرة في 3 سطور
Kotlin لغة حديثة بتشتغل على الـ JVM وبتتحول لـ native أو كود JavaScript، فبتشتغل في أي مكان بيشتغل فيه Java.
بتجمع البرمجة الكائنية والوظيفية، وميزتها إنها أقصر من Java وأأمن في موضوع الـ null.
الدرس ده أساس اللي بعده: المتغيرات val و var، والأنواع، والـ if كتعبير، والتحويل بين الأنواع.

## المصطلحات
- **JVM** — الآلة الافتراضية اللي بيشتغل عليها كود Kotlin بعد الكومبايل.
- **val** — متغير ثابت؛ بعد ما تدي له قيمة ما بيتغيرش، زي final في Java.
- **var** — متغير عادي ينفع تغيّر قيمته في أي وقت.
- **Type inference** — Kotlin بتستنتج نوع المتغير من القيمة، فمش لازم تكتب النوع.
- **String template** — تحط قيمة متغير جوه نص بعلامة $، وتعبير كامل بين ${}.
- **IDE** — برنامج فيه الإديتور والكومبايلر والديباجر في مكان واحد، زي IntelliJ IDEA.

## مثال محلول
مثال السلايدات: برنامج بيطبع بيانات طالب.

```kotlin
fun main() {
  val name = "Ali"
  val age = 20
  var x: Int = 5
  x = 7
  println("Name: $name")
  println("Age: $age")
  println("x = $x")
}
```

المخرَج: Name: Ali و Age: 20 و x = 7.
ليه شغال: الـ val استنتجت النوع لوحدها من القيمة، والـ var x نوعه مكتوب صريح Int وقيمته اتغيرت من 5 لـ 7، والـ $name حط القيمة جوه النص بدل الجمع بـ +.

## نقاط بتيجي في الامتحان
- الفرق بين val و var: val ثابتة القيمة، var بتتغير.
- Kotlin لغة compiled مش interpreted، وبرامجها بتشتغل على الـ JVM.
- مفيش تحويل ضمني بين الأنواع الرقمية؛ لازم toInt() أو toDouble().
- readLine() بترجع String دايماً، ولو عايز رقم حوّلها بـ toInt().
- الـ if تعبير بيرجع قيمة، مش جملة تحكم بس.$md$),
  (2, $md$## الفكرة في 3 سطور
المصفوفة (Array) بتخزن عدد ثابت من القيم من نفس النوع في متغير واحد.
في Kotlin المصفوفة كلاس generic، فبتتعمل بـ arrayOf أو Array(size) { } أو arrayOfNulls.
حجمها ثابت ومابيكبرش، وعشان كده المجموعات (collections) بتبقى أنسب في حالات كتير.

## المصطلحات
- **arrayOf()** — بيعمل مصفوفة من القيم اللي بتديها على طول.
- **Array(size) { index -> value }** — بيعمل مصفوفة بحجم معيّن، ودالة بتحسب قيمة كل عنصر من الـ index.
- **arrayOfNulls<T>(n)** — مصفوفة بحجم n كل عناصرها null لحد ما تملأها.
- **size** — عدد العناصر، وآخر index دايمًا size - 1.
- **IntArray / LongArray** — مصفوفات أرقام أولية من غير boxing.
- **ArrayIndexOutOfBoundsException** — الخطأ اللي بيحصل لما تخرج عن حدود المصفوفة.

## مثال محلول
مثال السلايدات: مصفوفة عربيات، قراءة عنصر وعدد العناصر ولف عليها.

```kotlin
fun main() {
  val cars = arrayOf("Volvo", "BMW", "Ford", "Mazda")
  println(cars[0])
  println(cars.size)
  for (x in cars) {
    println(x)
  }
}
```

المخرَج: Volvo، وبعده 4، وبعده الأربع عناصر كل واحد في سطر.
ليه شغال: cars[0] أول عنصر لأن العد بيبدأ من صفر، وsize عدد العناصر، والـ for بتلف على العناصر واحد واحد. لو كتبت cars[4] هتاخد ArrayIndexOutOfBoundsException لأن آخر index هو 3.

## نقاط بتيجي في الامتحان
- الحجم ثابت بعد الإنشاء؛ مافيش add ولا remove على المصفوفة.
- آخر index دايمًا size - 1.
- arrayOfNulls لازم تحدد النوع، زي arrayOfNulls<String>(2).
- المصفوفة نوع واحد بس؛ خلط أنواع بيحتاج Array<Any>.
- Array(size) بتاخد دالة بتستقبل الـ index وترجع القيمة.$md$),
  (3, $md$## الفكرة في 3 سطور
الدالة (function) بلوك كود له اسم، وبتتعرّف بكلمة fun.
باراميتراتها بين قوسين، ونوع الإرجاع اختياري لأن الكومبايلر بيستنتجه.
الدالة ممكن تكون member جوه كلاس، أو top-level بره الكلاسات، أو local جوه دالة تانية.

## المصطلحات
- **fun** — الكلمة اللي بيبدأ بيها تعريف الدالة.
- **Unit** — نوع الدالة اللي مش بترجع قيمة، زي void في Java.
- **default argument** — قيمة افتراضية للباراميتر، فالمستدعي يقدر يسيبها.
- **named argument** — بتحدد اسم الباراميتر وقت الاستدعاء، فتقدر تغيّر ترتيب الوسائط.
- **Pair** — بيرجع قيمتين مع بعض، وتفكهم بـ destructuring.
- **vararg** — بتخلي الدالة تستقبل عدد متغير من الوسائط.
- **expression body** — دالة جسمها تعبير واحد، بتتكتب بـ = من غير أقواس ولا return.

## مثال محلول
مثال السلايدات: دالة بترجع Pair، ودالة جسمها تعبير واحد.

```kotlin
fun bigSmall(a: Int, b: Int): Pair<Int, Int> {
  if (a > b) return Pair(a, b)
  else return Pair(b, a)
}

fun sumInt(a: Int, b: Int) = a + b

fun main() {
  var (x, y) = bigSmall(5, 3)
  println(x)
  println(y)
  println(sumInt(b = 2, a = 3))
}
```

المخرَج: 5 وبعده 3 وبعده 5.
ليه شغال: bigSmall بترجع Pair فبتتفك في متغيرين على طول، وsumInt جسمها تعبير واحد فمكتوبة بـ = من غير return، والاستدعاء sumInt(b = 2, a = 3) بيستخدم أسماء الباراميترات فالترتيب بقى مش مهم.

## نقاط بتيجي في الامتحان
- نوع الإرجاع Unit مش لازم تكتبه.
- الدالة مابترجعش أكتر من قيمة إلا بـ Pair أو كلاس.
- default و named arguments بيخلوك تسيب باراميتر أو تغيّر ترتيبه، بس بعد ما تسمي وسيط لازم تسمي اللي بعده.
- اسم الدالة مايبدأش برقم، ومايكونش keyword، ومافيهوش رموز خاصة، والأفضل فيه فعل.
- vararg بياخد عدد متغير من الوسائط، والـ spread operator * بيفك المصفوفة عليه.$md$),
  (4, $md$## الفكرة في 3 سطور
البرنامج بيمشي بالترتيب، بس فيه تراكيب بتخلي المسار يتفرع (branch) أو يلف (loop).
Kotlin مفيهاش switch، وعندها بدلها when اللي بتطابق على الفروع وتوقف عند أول تطابق.
الحلقات تلاتة: while و do...while و for، والمدى بيتكتب بـ ..

## المصطلحات
- **when** — بديل switch؛ بتطابق على فروع، ومش محتاجة break.
- **else** — الفرع الافتراضي، ولازم في when لما تستخدمها كتعبير.
- **range** — مدى أرقام بـ .. زي 1..10، والانتماء ليه بيتفحص بـ in.
- **while** — بتفحص الشرط قبل كل دورة.
- **do...while** — بتنفذ الجسم مرة قبل ما تفحص الشرط.
- **break / continue** — خروج من الحلقة / تخطي الدورة الحالية.

## مثال محلول
مثال السلايدات: when بفروع متعددة ومدى، وdo...while.

```kotlin
fun main() {
  val response = 44
  val message = when (response) {
    42 -> "So long, and thanks for the all fish"
    43, 44, 45 -> "either 43,44 or 45"
    in 46..100 -> "forty six to one hundred"
    else -> "Not what I'm looking for"
  }
  println(message)

  var count = 0
  do {
    println(count)
    count++
  } while (count < 3)
}
```

المخرَج: either 43,44 or 45، وبعده 0 و1 و2.
ليه شغال: when قبلت أكتر من قيمة في فرع واحد (43, 44, 45) ومدى في فرع تاني (in 46..100)، والـ else لزمت عشان when مستخدمة كتعبير بترجع قيمة. والـ do...while نفذت الجسم قبل ما تفحص الشرط، فطبعت 0 حتى لو الشرط اتفحص بعدين.

## نقاط بتيجي في الامتحان
- when مش محتاجة break، عكس switch.
- when كتعبير لازم يكون فيها else عشان تكون شاملة.
- do...while بتنفذ الجسم مرة على الأقل، وwhile ممكن متتنفذش خالص.
- 1..10 بتشمل 10، وuntil بيستثني النهاية.
- 9 in zeroToTen اختبار انتماء، وrangeTo هي صورة ..$md$),
  (5, $md$## الفكرة في 3 سطور
الاستثناء (exception) حدث غير متوقع وقت التشغيل، زي القسمة على صفر أو index غلط في array.
Kotlin بتستخدم try-catch-finally زي Java، بس استثناءاتها كلها unchecked فكتابة try-catch اختيارية.
الـ try نفسها تعبير بيرجع قيمة، والـ finally بيتنفذ في كل الحالات.

## المصطلحات
- **exception** — خطأ وقت التشغيل، ولو مش متعالج البرنامج بيقف.
- **try** — الكود اللي ممكن يرمي استثناء.
- **catch** — بيمسك نوع استثناء معيّن ويعالجه.
- **finally** — بيتنفذ دايماً، حصل خطأ أو لأ.
- **unchecked** — مفيش إجبار تكتب try-catch، عكس checked في Java.
- **String? و ?.** — نوع nullable والـ safe call اللي بتنفذ بس لو القيمة مش null.

## مثال محلول
مثال السلايدات: try كتعبير بترجع قيمة، وأكتر من catch.

```kotlin
fun main() {
  val result = try {
    10 / 0
  } catch (e: Exception) {
    -1
  }
  println(result)

  try {
    val arr = arrayOf(1, 2, 3)
    println(arr[5])
  } catch (e: ArrayIndexOutOfBoundsException) {
    println("Index error")
  } catch (e: Exception) {
    println("General error")
  }
}
```

المخرَج: -1، وبعده Index error.
ليه شغال: القسمة على صفر رمت استثناء، فالـ catch رجّع -1 والـ try كتعبير سندتها لـ result. وفي التاني الترتيب صح: ArrayIndexOutOfBoundsException الأخص جه قبل Exception الأعم، فمسك الخطأ الأول.

## نقاط بتيجي في الامتحان
- رتب الـ catch من الأخص للأعم، وException آخر واحد.
- finally بيتنفذ حتى لو حصل return جوه try.
- الـ try تعبير، فتقدر تسند نتيجتها لمتغير.
- الاستثناءات في Kotlin unchecked، فكتابة try-catch اختيارية.
- String? معناها nullable، والوصول من غير ?. أو فحص null بيعرّضك لـ NullPointerException.$md$),
  (6, $md$## الفكرة في 3 سطور
المجموعة (collection) زي المصفوفة بس أمرن: بتكبر وتصغر، وفيها دوال جاهزة للبحث والترتيب.
نوعين: immutable للقراءة بس زي listOf وsetOf وmapOf، وmutable بتقبل إضافة وحذف.
تلات أنواع: List مرتبة وبتقبل التكرار، Set عناصر فريدة، Map أزواج مفتاح وقيمة.

## المصطلحات
- **List** — مرتبة، الوصول بالـ index، وبتقبل التكرار.
- **Set** — عناصر فريدة، مابتقبلش تكرار.
- **Map** — مفتاح وقيمة، والوصول بـ map["key"]، والزوج بيتكتب بـ "key" to value.
- **immutable** — قراءة بس، زي listOf وsetOf.
- **mutableListOf / mutableSetOf** — بتقبل add و remove.
- **iterator** — hasNext() و next() للمرور على العناصر بنفسك.
- **forEachIndexed** — بيديك الـ index والعنصر مع بعض.

## مثال محلول
مثال السلايدات: mutableListOf بضفت وحذف، وsetOf بيمنع التكرار، وMap بالوصول بالمفتاح.

```kotlin
fun main() {
  val fruits = mutableListOf<String>("Apple")
  fruits.add("Orange")
  fruits.add(1, "Banana")
  fruits.add("Guava")
  println(fruits)
  fruits.remove("Guava")
  fruits.removeAt(2)
  println(fruits)

  val immutableSet = setOf(6, 9, 9, 0, 0, "Mahipal")
  println(immutableSet)

  val numbersMap = mapOf("key1" to 1, "key2" to 2)
  println(numbersMap["key2"])
}
```

المخرَج: [Apple, Orange, Banana, Guava]، وبعده [Apple, Banana]، والـ Set من غير تكرار، وبعده 2.
ليه شغال: add(1, "Banana") حط العنصر في مكان معيّن، وremove شال بالقيمة وremoveAt شال بالـ index. الـ Set شال التكرار لوحده (9 و0 ظهروا مرة واحدة). والـ Map اترجعت قيمتها بالمفتاح مش بالـ index.

## نقاط بتيجي في الامتحان
- listOf immutable، وmutableListOf mutable.
- Set بيمنع التكرار، وList بيسمح بيه.
- Map الوصول فيها بالمفتاح، ومفيش index.
- المصفوفة حجمها ثابت، والمجموعة لأ.
- removeIf بتشيل كل العناصر اللي بتحقق شرط، زي (1..100).toMutableSet() بعد شيل الأرقام الزوجية.$md$)
)
update lessons l
   set summary_md = v.md,
       updated_at = now()
  from v
 where l.subject_id = (select id from grade_subjects where slug = 'kotlin-it301')
   and l.number = v.n
returning l.number, length(l.summary_md) as len;