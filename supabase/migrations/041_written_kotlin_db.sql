-- 041: Kotlin (3 papers) and Advanced Database (2 papers) written questions.
-- Additive only: inserts into written_* tables from migration 037.
begin;
insert into public.written_papers (id, subject_id, label, kind, academic_year, exam_date, marks_total, duration, source_url, source_note, sort_order) values ('b5700971-1541-5d49-914b-4be1eb9f8558'::uuid, 'ee8d692b-d08e-4344-9113-a55b55b79b91'::uuid, $q$Midterm 2023-2024$q$, $q$midterm$q$, $q$2023-2024$q$, null, null, $q$1 hour$q$, null, $q$ورقة الامتحان الرسمية (ملف IT301 Midterm - Answers). السؤال الثاني «إيه الغلط في الكود» هو الجزء المقالي.$q$, 20) on conflict (id) do nothing;
insert into public.written_papers (id, subject_id, label, kind, academic_year, exam_date, marks_total, duration, source_url, source_note, sort_order) values ('fb2c9bb0-287f-5a94-946e-3bd1f0d8ced3'::uuid, 'ee8d692b-d08e-4344-9113-a55b55b79b91'::uuid, $q$Final 2023-2024$q$, $q$final$q$, $q$2023-2024$q$, null, null, null, null, $q$ورقة الامتحان الرسمية بإجاباتها (ملف IT301 - Final - Answers). الأسئلة ٣ و٤ و٥ هي الجزء المقالي.$q$, 21) on conflict (id) do nothing;
insert into public.written_papers (id, subject_id, label, kind, academic_year, exam_date, marks_total, duration, source_url, source_note, sort_order) values ('2a6699f2-8a20-527b-99c2-61f24ab821da'::uuid, 'ee8d692b-d08e-4344-9113-a55b55b79b91'::uuid, $q$Final 2024-2025$q$, $q$final$q$, $q$2024-2025$q$, null, null, null, null, $q$ورقة الامتحان الرسمية (ملف Application Development IT301 Final 24-25). السؤال الثالث هو الجزء المقالي.$q$, 22) on conflict (id) do nothing;
insert into public.written_papers (id, subject_id, label, kind, academic_year, exam_date, marks_total, duration, source_url, source_note, sort_order) values ('2ec9059e-2a16-56a5-9bd9-06b7bff450dc'::uuid, 'e7ae3091-985d-43d5-8ec0-74c7d40d0ea5'::uuid, $q$Final 2024-2025$q$, $q$final$q$, $q$2024-2025$q$, $q$15 January 2025$q$, null, $q$2 hours$q$, null, $q$ورقة الامتحان الرسمية (ملف Advanced Database IT304 24-25). الأسئلة ٢ و٣ هي الجزء المقالي. الإجابات مكتوبة من عندنا بصيغة Oracle.$q$, 20) on conflict (id) do nothing;
insert into public.written_papers (id, subject_id, label, kind, academic_year, exam_date, marks_total, duration, source_url, source_note, sort_order) values ('0e7825fc-bba4-5474-8740-cdfdce6464d6'::uuid, 'e7ae3091-985d-43d5-8ec0-74c7d40d0ea5'::uuid, $q$Final 2022-2023 (extra questions)$q$, $q$final$q$, $q$2022-2023$q$, $q$14 January 2023$q$, null, $q$2 hours$q$, null, $q$ورقة الامتحان الرسمية (ملف Database Final 23). هنا الأسئلة اللي مش متكررة في ورقة 2024-2025 بس. الإجابات مكتوبة من عندنا بصيغة Oracle.$q$, 21) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('bdde7e04-1851-5a9a-83da-848014c36f22'::uuid, 'b5700971-1541-5d49-914b-4be1eb9f8558'::uuid, null, $q$Q2.1$q$, $q$What is wrong in the following code?$q$, $q$Class students (var name:string) {
  Init() { Println("student has got a name as $name") }
  Constructor(sectionName: string, var id: Int) this(sectionName) {
  }
}$q$, null, $q$Three problems:
1) Syntax: it must be `class` and `init { }` (lowercase, no parentheses), and the type is `String`, not `string`.
2) A secondary constructor cannot declare `var`/`val` parameters. `id` must be declared as a property inside the class body.
3) The secondary constructor must delegate to the primary constructor with `: this(...)`.$q$, $q$class students (var name: String) {
    init { println("student has got a name as $name") }
    var id: Int = 0
    constructor(sectionName: String, id: Int) : this(sectionName) {
        this.id = id
    }
}$q$, $q$الكود الصح مأخوذ من صور الإجابة في ملف الامتحان. الشرح مكتوب من عندنا.$q$, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('c67529fa-dff8-540a-8523-8fa81a50badd'::uuid, 'bdde7e04-1851-5a9a-83da-848014c36f22'::uuid, $q$Fixes the keywords/types: class, init { }, String$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('09dfa788-87ef-5bc2-9722-7165799c2f0d'::uuid, 'bdde7e04-1851-5a9a-83da-848014c36f22'::uuid, $q$Says a secondary constructor cannot have var/val parameters, so id becomes a property in the body$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('20224bb2-603a-50a3-84ba-411386c71cfb'::uuid, 'bdde7e04-1851-5a9a-83da-848014c36f22'::uuid, $q$Says the secondary constructor must call the primary one with : this(sectionName)$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('6624eab9-d6e9-5cf7-ac7f-d249900a6515'::uuid, 'b5700971-1541-5d49-914b-4be1eb9f8558'::uuid, null, $q$Q2.2$q$, $q$What is wrong in the following code?$q$, $q$class Employee {
  var name: String = ""
  get() {
    Log("Getting lastname")
    return this.name
  }
  set(value) {
    Log("Setting value of lastname")
    this.name = value
  }
}$q$, null, $q$The getter and setter use `this.name`, which calls the getter/setter again, so it recurses forever (StackOverflowError). Inside a custom getter/setter you must use the backing field: `field`. Also `Log(...)` is not a Kotlin function; use `println(...)`.$q$, $q$class Employee {
    var name: String = ""
        get() {
            println("Getting lastname")
            return field
        }
        set(value) {
            println("Setting value of lastname")
            field = value
        }
}$q$, $q$الكود الصح مأخوذ من صور الإجابة في ملف الامتحان. الشرح مكتوب من عندنا.$q$, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('4ffdde8f-57b1-5fe7-b3ef-c5ab16696a7d'::uuid, '6624eab9-d6e9-5cf7-ac7f-d249900a6515'::uuid, $q$Identifies the infinite recursion from this.name inside get()/set()$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('d8408e4c-3390-5d65-94d0-a1eeccf4b902'::uuid, '6624eab9-d6e9-5cf7-ac7f-d249900a6515'::uuid, $q$Fixes it with the backing field `field`$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('ed3605e5-d3dd-5140-8747-e992acde5077'::uuid, '6624eab9-d6e9-5cf7-ac7f-d249900a6515'::uuid, $q$Notes Log() should be println()$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('0d08ecd8-2828-54d5-82cf-6218d28e1f47'::uuid, 'b5700971-1541-5d49-914b-4be1eb9f8558'::uuid, null, $q$Q2.3$q$, $q$What is wrong in the following code?$q$, $q$interface Parent {
  fun Dad(println("welcome"))
  fun Home(println("welcome to your home"))
}
class Child : Parent {
  override fun Dad() {}
  override fun Home() {}
}
fun main() {
  val obj = Parent()
  obj.Dad()
  obj.Home()
}$q$, null, $q$1) The functions in the interface are written wrongly: `fun Dad(println("welcome"))`. A function needs `()` then a body in braces: `fun Dad() { println("welcome") }`.
2) `val obj = Parent()` creates an object of an interface, which is not allowed. Create the implementing class instead: `Child()`.$q$, $q$interface Parent {
    fun Dad() { println("welcome") }
    fun Home() { println("welcome to your home") }
}
class Child : Parent {
    override fun Dad() {
        super.Dad()
        println("Child")
    }
    override fun Home() {
        super.Home()
        println("Child")
    }
}
fun main() {
    val obj = Child()
    obj.Dad()
    obj.Home()
}$q$, $q$الكود الصح مأخوذ من صور الإجابة في ملف الامتحان. الشرح مكتوب من عندنا.$q$, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('2d22d0b9-a91b-5f8f-acb6-2a4d9c75d6ca'::uuid, '0d08ecd8-2828-54d5-82cf-6218d28e1f47'::uuid, $q$Fixes the function syntax: fun Dad() { ... } with a body in braces$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('f22635a7-f399-5e89-8626-8ac2e10f5038'::uuid, '0d08ecd8-2828-54d5-82cf-6218d28e1f47'::uuid, $q$Says an interface cannot be instantiated (Parent())$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('abd33cb6-4a1c-54ee-97d3-473efe18418d'::uuid, '0d08ecd8-2828-54d5-82cf-6218d28e1f47'::uuid, $q$Creates the object from the implementing class: Child()$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('e85d4f56-4881-5b98-8e6d-7446c7df80eb'::uuid, 'b5700971-1541-5d49-914b-4be1eb9f8558'::uuid, '3e34c4b6-f74f-4939-8c83-eb30c84b52ce'::uuid, $q$Q2.4$q$, $q$What is wrong in the following code?$q$, $q$fun main() {
  var sum: Int = 0
  var input: String
  do print("Enter an integer: ")
    input = readLine()!!
    sum += input.toint()
  while (input != 0)
  println("sum = $sum")
}$q$, null, $q$1) The body of the do-while must be inside braces `do { ... }`.
2) `input` is a String, so `input != 0` compares a String with an Int and does not compile. Convert first: `input.toInt() != 0`.$q$, $q$fun main() {
    var sum: Int = 0
    var input: String
    do {
        print("Enter an integer: ")
        input = readLine()!!
        sum += input.toInt()
    } while (input.toInt() != 0)
    println("sum = $sum")
}$q$, $q$الكود الصح مأخوذ من صور الإجابة في ملف الامتحان. الشرح مكتوب من عندنا.$q$, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('2fdae9b0-3e5c-5ac4-a9e5-f6a4ee82f7b3'::uuid, 'e85d4f56-4881-5b98-8e6d-7446c7df80eb'::uuid, $q$Puts the do-while body inside { }$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('bce7800f-4648-5749-96ef-5db601cfa86d'::uuid, 'e85d4f56-4881-5b98-8e6d-7446c7df80eb'::uuid, $q$Spots String compared with Int (input != 0)$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('b496df6c-554f-5324-bc6c-c69d88fa78ab'::uuid, 'e85d4f56-4881-5b98-8e6d-7446c7df80eb'::uuid, $q$Fixes it with input.toInt() != 0$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('495fc245-7ee9-57f1-a06f-e8070b2fd93f'::uuid, 'fb2c9bb0-287f-5a94-946e-3bd1f0d8ced3'::uuid, '35913ac7-5716-482c-b6c5-f5b41dd16f1b'::uuid, $q$Q3.1$q$, $q$What is the output of the following code?$q$, $q$fun main(args: Array<String>) {
    println("Hello, World!")
    var text = "Hello"
    print(text[5])
}$q$, null, $q$It prints `Hello, World!` and then crashes at runtime with an exception: the string "Hello" has indexes 0 to 4, so `text[5]` is out of bounds (StringIndexOutOfBoundsException).$q$, null, null, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('9e9101fd-f3e4-55a4-8870-41f7c4987625'::uuid, '495fc245-7ee9-57f1-a06f-e8070b2fd93f'::uuid, $q$Hello, World! is printed first$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('6c64a1d7-0293-5a92-88fb-c04a2653692f'::uuid, '495fc245-7ee9-57f1-a06f-e8070b2fd93f'::uuid, $q$Runtime exception, not a compile error$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('91a85300-227d-541c-8e90-a987eec38781'::uuid, '495fc245-7ee9-57f1-a06f-e8070b2fd93f'::uuid, $q$Reason: index 5 is out of range for a 5-character string$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('6afc6b30-0259-537e-870d-815bf098c356'::uuid, 'fb2c9bb0-287f-5a94-946e-3bd1f0d8ced3'::uuid, '3e34c4b6-f74f-4939-8c83-eb30c84b52ce'::uuid, $q$Q3.2$q$, $q$What is the output of the following code?$q$, $q$fun main(args: Array<String>) {
    val n = 5
    var t1 = 0
    var t2 = 1
    print("Upto $n: ")
    while (t1 <= n) {
        print("$t1 + ")
        val sum = t1 + t2
        t1 = t2
        t2 = sum
    }
}$q$, null, $q$Output: `Upto 5: 0 + 1 + 1 + 2 + 3 + 5 + `
The loop prints t1 followed by " + " while t1 <= 5: t1 goes 0, 1, 1, 2, 3, 5 (Fibonacci), then 8 stops it.$q$, null, $q$مفتاح الورقة كاتب الناتج بدون علامة +. الناتج الفعلي بيطبع " + " بعد كل رقم.$q$, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('23e5f00a-d44b-5adc-9e6e-0f73da8660c0'::uuid, '6afc6b30-0259-537e-870d-815bf098c356'::uuid, $q$Starts with Upto 5: $q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('efc07a92-26ad-52b8-a76f-b0edd1a2b178'::uuid, '6afc6b30-0259-537e-870d-815bf098c356'::uuid, $q$Prints the Fibonacci values 0 1 1 2 3 5$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('8c8ac942-3854-550b-999d-3f1b9f5b6669'::uuid, '6afc6b30-0259-537e-870d-815bf098c356'::uuid, $q$Each value is followed by " + " because of print("$t1 + ")$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('639c3815-8b05-5fda-8616-37014435602e'::uuid, '6afc6b30-0259-537e-870d-815bf098c356'::uuid, $q$Stops when t1 becomes 8 (8 <= 5 is false)$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('02e92efa-69c6-5967-a6e6-723706de5c9f'::uuid, 'fb2c9bb0-287f-5a94-946e-3bd1f0d8ced3'::uuid, '3e34c4b6-f74f-4939-8c83-eb30c84b52ce'::uuid, $q$Q3.3$q$, $q$What is the output of the following code?$q$, $q$fun main(args: Array<String>) {
    var x = 10
    var y = 10
    for (i in 0..4) {
        when (i % 4) {
            0 -> y--
            1 -> y++
            2 -> x++
            3 -> x--
        }
    }
    println("x=$x" + " " + "y=$y")
}$q$, null, $q$Output: `x=10 y=9`
i runs 0..4 and i % 4 gives 0,1,2,3,0:
i=0: y-- (9). i=1: y++ (10). i=2: x++ (11). i=3: x-- (10). i=4 (4 % 4 = 0): y-- (9).$q$, null, null, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('93d15287-7aa2-54a3-afc7-2d106e346f6a'::uuid, '02e92efa-69c6-5967-a6e6-723706de5c9f'::uuid, $q$Trace for i = 0..4 with i % 4$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('f1eae79e-dbac-5eda-9c83-65114b0a3bd3'::uuid, '02e92efa-69c6-5967-a6e6-723706de5c9f'::uuid, $q$x ends at 10$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('4e483df9-6b7e-5b49-82ac-362fb63fcb8e'::uuid, '02e92efa-69c6-5967-a6e6-723706de5c9f'::uuid, $q$y ends at 9$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('535aacc4-c2e8-5500-b078-7d81e2548927'::uuid, '02e92efa-69c6-5967-a6e6-723706de5c9f'::uuid, $q$Prints in the format x=10 y=9$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('162306fd-fb0f-5d8d-b532-2358bd38b451'::uuid, 'fb2c9bb0-287f-5a94-946e-3bd1f0d8ced3'::uuid, '3e34c4b6-f74f-4939-8c83-eb30c84b52ce'::uuid, $q$Q3.4$q$, $q$What is the output of the following code?$q$, $q$fun main(args: Array<String>) {
    val ch = 'i'
    val vowelConsonant = if (ch == 'a' || ch == 'e' || ch == 'i' || ch == 'o' || ch == 'u') "vowel" else "consonant"
    print(vowelConsonant)
}$q$, null, $q$Output: `vowel`
ch is 'i', which matches one of the vowels in the if expression, so vowelConsonant = "vowel".$q$, null, null, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('6671bce8-116d-56b9-be9a-426b3f105321'::uuid, '162306fd-fb0f-5d8d-b532-2358bd38b451'::uuid, $q$ch == 'i' is one of the vowel conditions$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('8690e17e-6ba0-5fc4-8128-2ad9c97db49a'::uuid, '162306fd-fb0f-5d8d-b532-2358bd38b451'::uuid, $q$The if is used as an expression that returns "vowel"$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('33f024e2-5b8a-5d5d-8753-fd3f8b9755dc'::uuid, '162306fd-fb0f-5d8d-b532-2358bd38b451'::uuid, $q$Prints vowel$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('b47cbdcc-91d9-5fe4-a789-5e4399c421cb'::uuid, 'fb2c9bb0-287f-5a94-946e-3bd1f0d8ced3'::uuid, '3e34c4b6-f74f-4939-8c83-eb30c84b52ce'::uuid, $q$Q4$q$, $q$a) Write a Kotlin method that prints all twin prime numbers less than 100. Twin primes are primes whose difference is 2 (e.g. 29, 31). b) Use the previous function in main and print the output.$q$, null, null, $q$Sample output: (3, 5) (5, 7) (11, 13) (17, 19) (29, 31) (41, 43) (59, 61) (71, 73)$q$, $q$fun isPrime(n: Int): Boolean {
    if (n <= 1) return false
    for (i in 2 until n) {
        if (n % i == 0)
            return false
    }
    return true
}

fun printPrime() {
    for (i in 2..100) {
        if (isPrime(i) && isPrime(i + 2)) {
            println("($i, ${i + 2})")
        }
    }
}

fun main() {
    printPrime()
}$q$, $q$الكود الصح مأخوذ من صور الإجابة في ملف الامتحان. الشرح مكتوب من عندنا.$q$, 5) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('1fc7df21-089d-5767-be16-ac3557e617a0'::uuid, 'b47cbdcc-91d9-5fe4-a789-5e4399c421cb'::uuid, $q$A helper isPrime(n) that returns false for n <= 1 and false if any i from 2 until n divides n$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('c9b4b7ce-8107-510c-b087-134fc32a5f2b'::uuid, 'b47cbdcc-91d9-5fe4-a789-5e4399c421cb'::uuid, $q$A loop over 2..100 that checks isPrime(i) && isPrime(i + 2)$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('afa306aa-27f7-5629-b8a6-7c7d68b27c09'::uuid, 'b47cbdcc-91d9-5fe4-a789-5e4399c421cb'::uuid, $q$Prints each pair as (i, i + 2)$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('a9977058-4241-5f9e-bbda-dad43ae2e83b'::uuid, 'b47cbdcc-91d9-5fe4-a789-5e4399c421cb'::uuid, $q$main() calls the function$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('280c398b-1f8c-581d-b8c9-6a52c3e5a76b'::uuid, 'fb2c9bb0-287f-5a94-946e-3bd1f0d8ced3'::uuid, 'b547b514-39ea-4cef-abf6-89ca255e34d7'::uuid, $q$Q5$q$, $q$Write a Kotlin program that reads content from a file and handles a FileNotFoundException exception, and an IOException.$q$, null, null, $q$Put the file reading in a try block and add two catch blocks. FileNotFoundException must come before IOException, because FileNotFoundException is a subclass of IOException.$q$, $q$import java.io.FileNotFoundException
import java.io.FileReader
import java.io.IOException

fun main() {
    try {
        var fileReader = FileReader("hema.txt")
        var content = fileReader.read()
        println(content)
    }
    catch (e: FileNotFoundException) {
        println("File Not Found!")
    }
    catch (e: IOException) {
        println("IOException!")
    }
}$q$, $q$الكود الصح مأخوذ من صور الإجابة في ملف الامتحان. الشرح مكتوب من عندنا.$q$, 6) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('6507626a-7b68-5124-9c2b-2c66052553ca'::uuid, '280c398b-1f8c-581d-b8c9-6a52c3e5a76b'::uuid, $q$Imports FileReader, FileNotFoundException and IOException$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('4beba379-045d-5a12-88a5-ff2d7ab5c075'::uuid, '280c398b-1f8c-581d-b8c9-6a52c3e5a76b'::uuid, $q$Reads the file inside a try block$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('c4cf3056-c62a-5c89-8cf1-c35424af4af2'::uuid, '280c398b-1f8c-581d-b8c9-6a52c3e5a76b'::uuid, $q$catch (e: FileNotFoundException) prints a not-found message$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('a8de3ebe-82a5-5aa6-9b81-6a487a2c787c'::uuid, '280c398b-1f8c-581d-b8c9-6a52c3e5a76b'::uuid, $q$catch (e: IOException) handles the general I/O error$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('a816c06f-b14c-55f7-9b96-6abd428419c6'::uuid, '2a6699f2-8a20-527b-99c2-61f24ab821da'::uuid, '128a884b-a6d0-4c17-8ea2-607e1e65d2b3'::uuid, $q$Q3.1$q$, $q$Write a Kotlin single-expression function that takes a number as an argument and returns true if it is negative, false otherwise.$q$, null, null, $q$fun isNegative(num: Int): Boolean = num < 0$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('52f3be08-c276-516f-9a55-2a1baa3ca43c'::uuid, 'a816c06f-b14c-55f7-9b96-6abd428419c6'::uuid, $q$A function with a number parameter and return type Boolean$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('e2b01341-8430-5c26-9bef-702fc434c279'::uuid, 'a816c06f-b14c-55f7-9b96-6abd428419c6'::uuid, $q$Single-expression form with = (no braces, no return)$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('e8967fa1-312f-52ca-9bdb-106a61d69738'::uuid, 'a816c06f-b14c-55f7-9b96-6abd428419c6'::uuid, $q$Expression is num < 0$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('9dc02ba4-d339-562d-8cfe-3c6e45e3871d'::uuid, '2a6699f2-8a20-527b-99c2-61f24ab821da'::uuid, '128a884b-a6d0-4c17-8ea2-607e1e65d2b3'::uuid, $q$Q3.2$q$, $q$Write a Kotlin function that calculates the Body Mass Index (BMI) of a person. BMI = weight / (height * height). The function should take the height and weight as arguments. Use default arguments for height and weight.$q$, null, null, $q$fun bmi(weight: Double = 70.0, height: Double = 1.75): Double {
    return weight / (height * height)
}

// fun main() { println(bmi()); println(bmi(80.0, 1.8)) }$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('39966c0e-0811-5193-ba06-048a69a4fd06'::uuid, '9dc02ba4-d339-562d-8cfe-3c6e45e3871d'::uuid, $q$Two parameters, weight and height$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('f55262ad-6acc-57e2-a8be-4422a57c6f9a'::uuid, '9dc02ba4-d339-562d-8cfe-3c6e45e3871d'::uuid, $q$Both have default values$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('e1daf530-8273-5d21-9f76-de6bb4865a48'::uuid, '9dc02ba4-d339-562d-8cfe-3c6e45e3871d'::uuid, $q$Returns weight / (height * height)$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('d4291d5e-d351-555d-8087-8fb2880ce0cf'::uuid, '2a6699f2-8a20-527b-99c2-61f24ab821da'::uuid, null, $q$Q3.3$q$, $q$Write a Kotlin program that implements a class Student with private member variables for name, class and marks. Two member functions: CalculateDegrees (Mark >= 90 returns "A+", >= 80 "A", >= 70 "B", >= 60 "C", else "D") and Display (prints name, class, marks and degree). In main create two objects: Student("John Doe", "10th Grade", 85.5) and Student("Jane Smith", "12th Grade", 92.0) and display their information.$q$, null, null, $q$class Student(private val name: String, private val studentClass: String, private val marks: Double) {
    fun calculateDegrees(): String {
        return when {
            marks >= 90 -> "A+"
            marks >= 80 -> "A"
            marks >= 70 -> "B"
            marks >= 60 -> "C"
            else -> "D"
        }
    }

    fun display() {
        println("Student Information: Name: $name")
        println("Class: $studentClass")
        println("Marks: $marks")
        println("Grade: ${calculateDegrees()}")
    }
}

fun main() {
    val student1 = Student("John Doe", "10th Grade", 85.5)
    val student2 = Student("Jane Smith", "12th Grade", 92.0)
    student1.display()
    student2.display()
}$q$, null, $q$الورقة بتقول الدرجة ٩٠ فأكتر A+ و٨٠ A، لكن الناتج النموذجي فيها كاتب 85.5 = B و92.0 = A. ده تعارض في الورقة نفسها. الكود هنا ماشي مع الشروط المكتوبة. الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('1f20e696-1441-50c3-a110-0eacd8de90cf'::uuid, 'd4291d5e-d351-555d-8087-8fb2880ce0cf'::uuid, $q$Class with private properties name, class and marks in the primary constructor$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('e2c3c0e1-2cc1-51e7-8678-76ddf1239c76'::uuid, 'd4291d5e-d351-555d-8087-8fb2880ce0cf'::uuid, $q$calculateDegrees() returns A+, A, B, C, D by the stated thresholds$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('3aeb8e14-9089-597b-aaaa-0552bd50d9e8'::uuid, 'd4291d5e-d351-555d-8087-8fb2880ce0cf'::uuid, $q$display() prints name, class, marks and grade$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('7800b18a-cd40-5a1a-80e0-103aa49a0038'::uuid, 'd4291d5e-d351-555d-8087-8fb2880ce0cf'::uuid, $q$main creates the two objects and calls display() on each$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('8f6053a8-c2fd-586d-a685-762af2eaeb21'::uuid, '2ec9059e-2a16-56a5-9bd9-06b7bff450dc'::uuid, 'd19f9f27-898c-4cce-a543-0209ce50e1c3'::uuid, $q$Q2.a$q$, $q$Write a CREATE TABLE statement that defines a table-level FOREIGN KEY constraint on DEPARTMENT_ID in the EMPLOYEES table, referencing DEPARTMENT_ID in the DEPARTMENTS table. Name the constraint "fk".$q$, $q$employees table: employee_id NUMBER(6), department_id NUMBER(4), last_name VARCHAR2(25), salary NUMBER(8,2).$q$, null, $q$CREATE TABLE employees (
  employee_id   NUMBER(6),
  department_id NUMBER(4),
  last_name     VARCHAR2(25),
  salary        NUMBER(8,2),
  CONSTRAINT fk FOREIGN KEY (department_id)
    REFERENCES departments (department_id)
);$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('27afd323-192e-5da7-98b3-2352ab680ea4'::uuid, '8f6053a8-c2fd-586d-a685-762af2eaeb21'::uuid, $q$The constraint is at table level, after the column list$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('3fc8f1d9-b26e-50d2-8b9b-74a5a1a9cde5'::uuid, '8f6053a8-c2fd-586d-a685-762af2eaeb21'::uuid, $q$CONSTRAINT fk FOREIGN KEY (department_id)$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('d8c1abc1-c7af-5e09-8226-b26365764865'::uuid, '8f6053a8-c2fd-586d-a685-762af2eaeb21'::uuid, $q$REFERENCES departments (department_id)$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('e19ce490-f93a-50eb-a388-c2a575528fd6'::uuid, '2ec9059e-2a16-56a5-9bd9-06b7bff450dc'::uuid, 'd19f9f27-898c-4cce-a543-0209ce50e1c3'::uuid, $q$Q2.b$q$, $q$Assume the employees table was created without the "fk" constraint. Write a statement to add it after creating the table.$q$, null, null, $q$ALTER TABLE employees
ADD CONSTRAINT fk FOREIGN KEY (department_id)
    REFERENCES departments (department_id);$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('46f5138a-dc81-504a-bec0-00d1e6f35670'::uuid, 'e19ce490-f93a-50eb-a388-c2a575528fd6'::uuid, $q$Uses ALTER TABLE ... ADD CONSTRAINT$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('31ea9c3f-07a2-5fdc-8e50-4f08b73b8669'::uuid, 'e19ce490-f93a-50eb-a388-c2a575528fd6'::uuid, $q$Names it fk and references departments (department_id)$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('b84c9a8b-cf24-5776-9e26-da47b6f4f78d'::uuid, '2ec9059e-2a16-56a5-9bd9-06b7bff450dc'::uuid, 'd19f9f27-898c-4cce-a543-0209ce50e1c3'::uuid, $q$Q2.c$q$, $q$Change the "fk" constraint settings so that the dependent rows in the child table are deleted when a row in the parent table is deleted.$q$, null, null, $q$A foreign key cannot be modified in place in Oracle. Drop it and add it again with ON DELETE CASCADE:

ALTER TABLE employees DROP CONSTRAINT fk;

ALTER TABLE employees
ADD CONSTRAINT fk FOREIGN KEY (department_id)
    REFERENCES departments (department_id)
    ON DELETE CASCADE;$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('b22e8c27-ea1b-502c-90c8-5afa94de5987'::uuid, 'b84c9a8b-cf24-5776-9e26-da47b6f4f78d'::uuid, $q$Drops the old constraint first$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('ce1256e1-686b-525e-a088-855df5a69d3f'::uuid, 'b84c9a8b-cf24-5776-9e26-da47b6f4f78d'::uuid, $q$Re-adds fk with ON DELETE CASCADE$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('f62a1d9b-06ea-5511-acea-384402d8829b'::uuid, '2ec9059e-2a16-56a5-9bd9-06b7bff450dc'::uuid, 'd19f9f27-898c-4cce-a543-0209ce50e1c3'::uuid, $q$Q2.d$q$, $q$Delete the constraint "fk".$q$, null, null, $q$ALTER TABLE employees DROP CONSTRAINT fk;$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('49f6f41f-8a5d-5566-be5e-f246f3041463'::uuid, 'f62a1d9b-06ea-5511-acea-384402d8829b'::uuid, $q$ALTER TABLE ... DROP CONSTRAINT fk$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('ec190d2e-7a7b-5602-b9b8-8c3651f4bb76'::uuid, '2ec9059e-2a16-56a5-9bd9-06b7bff450dc'::uuid, '9cde8e49-9e73-4dcd-8aba-21cd0572f2d0'::uuid, $q$Q3.A$q$, $q$Using the HR schema: display employee id, employee last name, and salary for the employees whose salary is within the range of the smallest salary and 2500.$q$, null, null, $q$SELECT employee_id, last_name, salary
FROM   employees
WHERE  salary BETWEEN (SELECT MIN(salary) FROM employees) AND 2500;$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 5) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('b4de4669-bf5f-57f9-91b8-2cb866978369'::uuid, 'ec190d2e-7a7b-5602-b9b8-8c3651f4bb76'::uuid, $q$Selects the three columns$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('d321268c-f786-5217-bb8e-e51421651ccd'::uuid, 'ec190d2e-7a7b-5602-b9b8-8c3651f4bb76'::uuid, $q$BETWEEN ... AND 2500$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('7f8ae412-2630-5852-b078-70dae0c71b9f'::uuid, 'ec190d2e-7a7b-5602-b9b8-8c3651f4bb76'::uuid, $q$The lower bound is a subquery: SELECT MIN(salary) FROM employees$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('f2f479a7-3a87-5bcf-96a1-0af947ed734a'::uuid, '2ec9059e-2a16-56a5-9bd9-06b7bff450dc'::uuid, '9cde8e49-9e73-4dcd-8aba-21cd0572f2d0'::uuid, $q$Q3.B$q$, $q$Display employee id and his/her manager id.$q$, null, null, $q$SELECT employee_id, manager_id
FROM   employees;$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 6) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('0aa30b69-8aa2-52d4-8480-60bcf88f2f46'::uuid, 'f2f479a7-3a87-5bcf-96a1-0af947ed734a'::uuid, $q$Selects employee_id and manager_id from employees$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('966b9e3c-065e-55fb-aab3-71fdfbad4863'::uuid, '2ec9059e-2a16-56a5-9bd9-06b7bff450dc'::uuid, '9cde8e49-9e73-4dcd-8aba-21cd0572f2d0'::uuid, $q$Q3.C$q$, $q$Display employee id, employee last name, and salary for the employees whose salary is greater than 2000.$q$, null, null, $q$SELECT employee_id, last_name, salary
FROM   employees
WHERE  salary > 2000;$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 7) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('0e93c226-a4bb-577b-a637-0df80fa6f2cf'::uuid, '966b9e3c-065e-55fb-aab3-71fdfbad4863'::uuid, $q$Selects the three columns$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('83cfc59f-7504-561c-b724-89747e9b5c56'::uuid, '966b9e3c-065e-55fb-aab3-71fdfbad4863'::uuid, $q$WHERE salary > 2000$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('9cf39b0e-9977-5e5b-a691-be36acc8f1f5'::uuid, '2ec9059e-2a16-56a5-9bd9-06b7bff450dc'::uuid, 'bb44e695-8f0b-4d30-9692-9429f9203f2e'::uuid, $q$Q3.D$q$, $q$If Dept30 is an empty table with three fields (id, name, salary), use the INSERT statement to fill the Dept30 table with the same data of the Employees table fields (employee_id, last_name, salary) for those employees with department_id 30.$q$, null, null, $q$INSERT INTO dept30 (id, name, salary)
SELECT employee_id, last_name, salary
FROM   employees
WHERE  department_id = 30;$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 8) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('243b9578-495e-5521-b17b-1349ad500825'::uuid, '9cf39b0e-9977-5e5b-a691-be36acc8f1f5'::uuid, $q$INSERT INTO dept30 with the column list$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('759ef894-2104-5578-be30-41320d08ff1b'::uuid, '9cf39b0e-9977-5e5b-a691-be36acc8f1f5'::uuid, $q$Uses a subquery (INSERT ... SELECT) instead of VALUES$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('c73c4d41-ba9d-57ad-b25f-5fa97302a2b2'::uuid, '9cf39b0e-9977-5e5b-a691-be36acc8f1f5'::uuid, $q$WHERE department_id = 30$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('0215e700-f9b1-5d25-8884-f077d4204844'::uuid, '2ec9059e-2a16-56a5-9bd9-06b7bff450dc'::uuid, 'd19f9f27-898c-4cce-a543-0209ce50e1c3'::uuid, $q$Q3.E$q$, $q$Create a sequence NewSeq: increment 10, initial value 50, end value 1000. It doesn't cache or cycle.$q$, null, null, $q$CREATE SEQUENCE NewSeq
  INCREMENT BY 10
  START WITH 50
  MAXVALUE 1000
  NOCACHE
  NOCYCLE;$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 9) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('8aa2ff68-08d9-5bd1-a8ab-b7c2141dec81'::uuid, '0215e700-f9b1-5d25-8884-f077d4204844'::uuid, $q$INCREMENT BY 10$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('28ad1262-e624-56c0-a9d2-e6162e33ec0e'::uuid, '0215e700-f9b1-5d25-8884-f077d4204844'::uuid, $q$START WITH 50$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('5b3a312a-f52d-50eb-9b38-be98e284f575'::uuid, '0215e700-f9b1-5d25-8884-f077d4204844'::uuid, $q$MAXVALUE 1000$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('b736f4d7-5f15-51c3-9aa8-b7da5d3ee128'::uuid, '0215e700-f9b1-5d25-8884-f077d4204844'::uuid, $q$NOCACHE and NOCYCLE$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('eef3c75e-af62-5fd6-a42d-c2459366cc43'::uuid, '2ec9059e-2a16-56a5-9bd9-06b7bff450dc'::uuid, 'd19f9f27-898c-4cce-a543-0209ce50e1c3'::uuid, $q$Q3.F$q$, $q$Create a view NewEmp that contains the employee id, department id, employee last name, and salary for all employees in departments 10, 20, 30, 40 and 50 who earn less than $5000. Include the WITH CHECK OPTION clause.$q$, null, null, $q$CREATE VIEW NewEmp AS
SELECT employee_id, department_id, last_name, salary
FROM   employees
WHERE  department_id IN (10, 20, 30, 40, 50)
AND    salary < 5000
WITH CHECK OPTION;$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 10) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('50d9b842-8a3f-5998-9d4f-3ab6d62a0770'::uuid, 'eef3c75e-af62-5fd6-a42d-c2459366cc43'::uuid, $q$Selects the four columns$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('e81eb35d-0331-5f41-bc88-a2fe3d6d664a'::uuid, 'eef3c75e-af62-5fd6-a42d-c2459366cc43'::uuid, $q$department_id IN (10, 20, 30, 40, 50)$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('920b6c0c-9e4f-54f5-9279-db506f627111'::uuid, 'eef3c75e-af62-5fd6-a42d-c2459366cc43'::uuid, $q$salary < 5000$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('13f49ccd-b1f7-502b-8d05-b7ec8daf841c'::uuid, 'eef3c75e-af62-5fd6-a42d-c2459366cc43'::uuid, $q$WITH CHECK OPTION at the end$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('a0facbe4-226a-5602-9ccf-3fe159d6f6eb'::uuid, '2ec9059e-2a16-56a5-9bd9-06b7bff450dc'::uuid, 'd19f9f27-898c-4cce-a543-0209ce50e1c3'::uuid, $q$Q3.F.i$q$, $q$Specify whether the query is valid, and answer it if valid: insert a new employee to NewEmp view with employee id 202, department id 50, last name 'Steve', and salary 4500.$q$, null, null, $q$Valid.

INSERT INTO NewEmp (employee_id, department_id, last_name, salary)
VALUES (202, 50, 'Steve', 4500);

Department 50 is one of the view's departments and 4500 < 5000, so the row passes WITH CHECK OPTION. (Other columns of employees must allow NULL, as the question assumes.)$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 11) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('b991dadf-80d5-5f2f-9a51-8899490f775f'::uuid, 'a0facbe4-226a-5602-9ccf-3fe159d6f6eb'::uuid, $q$Says it is valid$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('0bad12a9-ea28-56bb-bad9-ec9ac3497f79'::uuid, 'a0facbe4-226a-5602-9ccf-3fe159d6f6eb'::uuid, $q$Reason: dept 50 is in the list and salary 4500 < 5000, so the row passes the check option$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('825a3ce5-3928-5a6f-ba22-7dacd9847004'::uuid, 'a0facbe4-226a-5602-9ccf-3fe159d6f6eb'::uuid, $q$Writes the INSERT through the view$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('150e9fee-b8d7-59a8-858b-aea2cbd833d6'::uuid, '2ec9059e-2a16-56a5-9bd9-06b7bff450dc'::uuid, 'd19f9f27-898c-4cce-a543-0209ce50e1c3'::uuid, $q$Q3.F.ii$q$, $q$Specify whether the query is valid, and answer it if valid: insert a new employee to NewEmp with employee id 205, department id 20, last name 'Morgan', and salary 6000.$q$, null, null, $q$Not valid. Salary 6000 is not less than 5000, so the new row would not be visible through the view. WITH CHECK OPTION rejects it with an error (ORA-01402).$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 12) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('f84a0ffa-a5fa-52b4-bcbd-f068d4ea5edf'::uuid, '150e9fee-b8d7-59a8-858b-aea2cbd833d6'::uuid, $q$Says it is not valid$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('a13fd53b-7999-505f-9e8f-39a480caefcd'::uuid, '150e9fee-b8d7-59a8-858b-aea2cbd833d6'::uuid, $q$Reason: 6000 breaks the view's salary < 5000 condition$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('2b57a052-95a0-5f71-968d-d7b8f2cc71cc'::uuid, '150e9fee-b8d7-59a8-858b-aea2cbd833d6'::uuid, $q$Names WITH CHECK OPTION as the cause$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('8206b745-165c-580c-ba7d-6941b24369e9'::uuid, '2ec9059e-2a16-56a5-9bd9-06b7bff450dc'::uuid, 'd19f9f27-898c-4cce-a543-0209ce50e1c3'::uuid, $q$Q3.F.iii$q$, $q$Specify whether the query is valid, and answer it if valid: add to NewEmp all employees from the employees table who earn $3000 and are in department 70.$q$, null, null, $q$Not valid. Department 70 is not one of the view's departments (10 to 50), so rows inserted through NewEmp for department 70 are rejected by WITH CHECK OPTION.$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 13) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('bcee7aa1-2488-5e0f-91c8-62493c6392f6'::uuid, '8206b745-165c-580c-ba7d-6941b24369e9'::uuid, $q$Says it is not valid$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('fefd9e96-75c7-50df-af56-7f8242190d71'::uuid, '8206b745-165c-580c-ba7d-6941b24369e9'::uuid, $q$Reason: department 70 is outside the view's WHERE condition$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('14d80e8b-6377-54af-8300-ad95da5f754e'::uuid, '8206b745-165c-580c-ba7d-6941b24369e9'::uuid, $q$Names WITH CHECK OPTION as the cause$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('8d11c6c5-753a-510b-b958-f30a81201577'::uuid, '2ec9059e-2a16-56a5-9bd9-06b7bff450dc'::uuid, 'd19f9f27-898c-4cce-a543-0209ce50e1c3'::uuid, $q$Q3.F.iv$q$, $q$Specify whether the query is valid, and answer it if valid: modify the department id for employee id 300 to department id 10.$q$, null, null, $q$Valid.

UPDATE NewEmp
SET    department_id = 10
WHERE  employee_id = 300;

Department 10 is inside the view's list, so the updated row still satisfies WITH CHECK OPTION. It only affects employee 300 if that employee is visible through the view (dept 10 to 50 and salary < 5000).$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 14) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('66466353-35d9-5560-bab1-2e39612e4216'::uuid, '8d11c6c5-753a-510b-b958-f30a81201577'::uuid, $q$Says it is valid$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('638ab299-c27b-5ab2-8368-9637589dcef8'::uuid, '8d11c6c5-753a-510b-b958-f30a81201577'::uuid, $q$Reason: the new department 10 still satisfies the view condition$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('6502a7a0-6cf3-5dac-933e-d3bbe3192e7d'::uuid, '8d11c6c5-753a-510b-b958-f30a81201577'::uuid, $q$Writes UPDATE NewEmp SET department_id = 10 WHERE employee_id = 300$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('2d32df0b-cad0-5fac-9244-b146a9877c93'::uuid, '0e7825fc-bba4-5474-8740-cdfdce6464d6'::uuid, '9cde8e49-9e73-4dcd-8aba-21cd0572f2d0'::uuid, $q$Q4.A$q$, $q$Using the HR schema: display the employee id and last name for all employees who earn more than the average salary.$q$, null, null, $q$SELECT employee_id, last_name
FROM   employees
WHERE  salary > (SELECT AVG(salary) FROM employees);$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('fdb4cfa7-44c0-595b-bdeb-98d0198ca297'::uuid, '2d32df0b-cad0-5fac-9244-b146a9877c93'::uuid, $q$Selects employee_id and last_name$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('abc838bb-c739-5122-a92e-07ed4922d1aa'::uuid, '2d32df0b-cad0-5fac-9244-b146a9877c93'::uuid, $q$Compares salary with a subquery$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('2498e6dc-309f-50fb-ac64-958cbf794685'::uuid, '2d32df0b-cad0-5fac-9244-b146a9877c93'::uuid, $q$Subquery returns AVG(salary)$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('997e3176-4a63-53f5-94fa-fce127b4da21'::uuid, '0e7825fc-bba4-5474-8740-cdfdce6464d6'::uuid, 'fe0e5ca4-bfc5-4826-8d89-9d61f214f20a'::uuid, $q$Q4.D$q$, $q$Write a query to display the third highest salary.$q$, null, null, $q$SELECT MAX(salary)
FROM   employees
WHERE  salary < (SELECT MAX(salary)
                 FROM   employees
                 WHERE  salary < (SELECT MAX(salary) FROM employees));$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('13342022-aaca-575a-a146-08cfe660ca5f'::uuid, '997e3176-4a63-53f5-94fa-fce127b4da21'::uuid, $q$Uses MAX(salary) to find the highest$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('8d111146-e902-5495-9645-e0cc265f844e'::uuid, '997e3176-4a63-53f5-94fa-fce127b4da21'::uuid, $q$Nests subqueries to exclude the top salary twice$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('322463fe-ec59-57b7-822c-8ecaf1257a31'::uuid, '997e3176-4a63-53f5-94fa-fce127b4da21'::uuid, $q$The outer query returns the third highest$q$, 1, 3) on conflict (id) do nothing;
commit;
