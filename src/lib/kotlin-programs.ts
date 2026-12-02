export interface KotlinStep {
  title: string;
  goal: string;
  code: string;
  output: string[];
}

export interface KotlinProgram {
  id: string;
  title: string;
  summary: string;
  steps: KotlinStep[];
}

export const KOTLIN_PROGRAMS: KotlinProgram[] = [
  {
    id: "grades",
    title: "١) سجل درجات",
    summary: "متغيرات، حساب متوسط، لوب، وشرط بسيط — أبسط برنامج كامل.",
    steps: [
      {
        title: "الخطوة ١: main و println",
        goal: "كل برنامج Kotlin بيبدأ من fun main(). أول حاجة: اطبع عنوان البرنامج بس.",
        code: `fun main() {
    println("Student grades")
    println("----------------")
}`,
        output: ["Student grades", "----------------"],
      },
      {
        title: "الخطوة ٢: val و var",
        goal: "val للقيمة اللي مش هتتغير، وvar للقيمة اللي هتتغير. وجوّه النص بنستخدم $اسم_المتغير عشان نحقن القيمة.",
        code: `fun main() {
    val student = "Mona"
    var grade = 88
    grade = grade + 4

    println("Student: $student")
    println("Grade: $grade")
}`,
        output: ["Student: Mona", "Grade: 92"],
      },
      {
        title: "الخطوة ٣: listOf و for",
        goal: "بنحط الدرجات في listOf، وبنجمعها بلوب for، وبعدها بنقسم على grades.size. لاحظ toDouble عشان القسمة تطلع كسر مش عدد صحيح.",
        code: `fun main() {
    val grades = listOf(88, 40, 95, 67)

    var total = 0
    for (g in grades) {
        total += g
    }

    val average = total.toDouble() / grades.size
    println("Students: " + grades.size)
    println("Average: $average")

    for (g in grades) {
        val status = if (g >= 50) "Pass" else "Fail"
        println("$g -> $status")
    }
}`,
        output: [
          "Students: 4",
          "Average: 72.5",
          "88 -> Pass",
          "40 -> Fail",
          "95 -> Pass",
          "67 -> Pass",
        ],
      },
    ],
  },
  {
    id: "account",
    title: "٢) BankAccount",
    summary: "كلاس، constructor، دوال، وإرجاع Boolean — نفس سؤال اللاب.",
    steps: [
      {
        title: "الخطوة ١: الكلاس والـconstructor",
        goal: "الكلاس بيحتفظ بالرصيد جواه (private var balance)، والـconstructor بياخد الرصيد الابتدائي.",
        code: `class BankAccount(private var balance: Int) {
    fun showBalance() {
        println("Balance: $balance")
    }
}

fun main() {
    val acc = BankAccount(100)
    acc.showBalance()
}`,
        output: ["Balance: 100"],
      },
      {
        title: "الخطوة ٢: deposit",
        goal: "دالة deposit بتاخد مبلغ وتزيده على الرصيد. الدالة اللي بترجع Nothing (يعني Unit) مش محتاجة return.",
        code: `class BankAccount(private var balance: Int) {
    fun deposit(amount: Int) {
        balance += amount
    }

    fun withdraw(amount: Int): Boolean {
        if (amount > balance) {
            return false
        }
        balance -= amount
        return true
    }

    fun showBalance() {
        println("Balance: $balance")
    }
}

fun main() {
    val acc = BankAccount(100)
    acc.deposit(50)
    acc.showBalance()
}`,
        output: ["Balance: 150"],
      },
      {
        title: "الخطوة ٣: withdraw والتحقق",
        goal: "withdraw بترجع true لو السحب نجح، وfalse لو الرصيد مش كفاية — والرصيد ما بيتغيرش في حالة الرفض.",
        code: `fun main() {
    val acc = BankAccount(100)

    acc.deposit(50)
    println("After deposit:")
    acc.showBalance()

    val ok = acc.withdraw(200)
    println("Withdraw 200 -> $ok")
    acc.showBalance()

    val ok2 = acc.withdraw(120)
    println("Withdraw 120 -> $ok2")
    acc.showBalance()
}`,
        output: [
          "After deposit:",
          "Balance: 150",
          "Withdraw 200 -> false",
          "Balance: 150",
          "Withdraw 120 -> true",
          "Balance: 30",
        ],
      },
    ],
  },
  {
    id: "shapes",
    title: "٣) وراثة وأشكال",
    summary: "open class، override، وتعدد الأشكال في listOf — أهم فكرة في الكورس.",
    steps: [
      {
        title: "الخطوة ١: كلاس أساسي وكلاس بيورث",
        goal: "open class Shape معناها إن كلاس تاني يقدر يورث منها. Circle بيورث Shape وبيعيد تعريف area بـoverride.",
        code: `open class Shape(val name: String) {
    open fun area(): Double = 0.0
}

class Circle(private val r: Double) : Shape("Circle") {
    override fun area(): Double = 3.14 * r * r
}

fun main() {
    val c = Circle(2.0)
    println(c.name + " area = " + c.area())
}`,
        output: ["Circle area = 12.56"],
      },
      {
        title: "الخطوة ٢: كلاس تاني بنفس الطريقة",
        goal: "Rectangle بيورث نفس Shape وبيعمل override لـarea بطريقته. الاثنين بيتعاملوا من خلال Shape.",
        code: `class Rectangle(private val w: Double, private val h: Double) : Shape("Rectangle") {
    override fun area(): Double = w * h
}

fun main() {
    val c = Circle(2.0)
    val r = Rectangle(3.0, 4.0)

    println(c.name + ": " + c.area())
    println(r.name + ": " + r.area())
}`,
        output: ["Circle: 12.56", "Rectangle: 12.0"],
      },
      {
        title: "الخطوة ٣: قائمة أشكال (تعدد الأشكال)",
        goal: "listOf بتشيل Circle وRectangle مع بعض لأن نوعهم المشترك Shape، واللوب بينادي area بتاعة كل كلاس لوحده. %.2f بتنسّق الرقم لخانتين عشريتين.",
        code: `fun main() {
    val shapes = listOf(Circle(2.0), Rectangle(3.0, 4.0), Circle(1.0))

    var total = 0.0
    for (s in shapes) {
        println(s.name + " -> " + "%.2f".format(s.area()))
        total += s.area()
    }

    println("Total area = " + "%.2f".format(total))
}`,
        output: ["Circle -> 12.56", "Rectangle -> 12.00", "Circle -> 3.14", "Total area = 27.70"],
      },
    ],
  },
];
