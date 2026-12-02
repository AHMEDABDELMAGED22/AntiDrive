// Demo preview only: the real Kotlin L1 bank (13 questions) so previews match production.
import type { LessonQuiz, QuizQuestionRecord } from "@/lib/types";

export const DEMO_KOTLIN_L1_QUESTIONS: QuizQuestionRecord[] = [
 {
  "id": "demo-kotlin-q-1",
  "quiz_id": "demo-quiz-kotlin-1",
  "kind": "mcq",
  "question": "Kotlin بتشتغل على أي منصة؟",
  "options": [
   "JVM (Java Virtual Machine)",
   "المتصفح بس",
   ".NET",
   "Python interpreter"
  ],
  "answer": "JVM (Java Virtual Machine)",
  "explanation": "Kotlin لغة بتستهدف منصة Java وبرامجها بتشتغل على الـJVM، زي Groovy وScala وJython.",
  "difficulty": "easy",
  "code_snippet": null,
  "language": null,
  "rubric": null,
  "sort_order": 1
 },
 {
  "id": "demo-kotlin-q-2",
  "quiz_id": "demo-quiz-kotlin-1",
  "kind": "mcq",
  "question": "مين اللي عمل Kotlin؟",
  "options": [
   "JetBrains",
   "Google",
   "Oracle",
   "Microsoft"
  ],
  "answer": "JetBrains",
  "explanation": "Kotlin من JetBrains، نفس الشركة اللي عملت IntelliJ وPyCharm وWebStorm.",
  "difficulty": "easy",
  "code_snippet": null,
  "language": null,
  "rubric": null,
  "sort_order": 2
 },
 {
  "id": "demo-kotlin-q-3",
  "quiz_id": "demo-quiz-kotlin-1",
  "kind": "mcq",
  "question": "إيه الفرق بين var و val؟",
  "options": [
   "var قيمة ممكن تتغير، وval ثابتة مينفعش تتغير بعد الإسناد",
   "val ممكن تتغير وvar ثابتة",
   "مفيش فرق",
   "var للنصوص بس"
  ],
  "answer": "var قيمة ممكن تتغير، وval ثابتة مينفعش تتغير بعد الإسناد",
  "explanation": "val زي final في Java — immutable؛ وvar mutable.",
  "difficulty": "easy",
  "code_snippet": null,
  "language": null,
  "rubric": null,
  "sort_order": 3
 },
 {
  "id": "demo-kotlin-q-4",
  "quiz_id": "demo-quiz-kotlin-1",
  "kind": "mcq",
  "question": "في السطر val age = 22، إيه نوع المتغير؟",
  "options": [
   "Int",
   "Double",
   "String",
   "Boolean"
  ],
  "answer": "Int",
  "explanation": "Kotlin بتستنتج النوع من القيمة (type inference): 22 → Int، 3.85 → Double، \"Sara\" → String، true → Boolean.",
  "difficulty": "easy",
  "code_snippet": null,
  "language": null,
  "rubric": null,
  "sort_order": 4
 },
 {
  "id": "demo-kotlin-q-5",
  "quiz_id": "demo-quiz-kotlin-1",
  "kind": "mcq",
  "question": "الدالة readLine() بترجع إيه؟",
  "options": [
   "String دايمًا",
   "Int",
   "Boolean",
   "Double"
  ],
  "answer": "String دايمًا",
  "explanation": "لازم تحوّل الناتج لو عايز رقم، مثلاً readLine()!!.toInt().",
  "difficulty": "medium",
  "code_snippet": null,
  "language": null,
  "rubric": null,
  "sort_order": 5
 },
 {
  "id": "demo-kotlin-q-6",
  "quiz_id": "demo-quiz-kotlin-1",
  "kind": "mcq",
  "question": "إزاي تقرا رقم من المستخدم وتحوّله لـInt؟",
  "options": [
   "readLine()!!.toInt()",
   "readLine().toNumber()",
   "readInt()",
   "readLine().int"
  ],
  "answer": "readLine()!!.toInt()",
  "explanation": "readLine() بترجع String، وtoInt() بتحوّل، و!! بتأكد إن القيمة مش null.",
  "difficulty": "medium",
  "code_snippet": null,
  "language": null,
  "rubric": null,
  "sort_order": 6
 },
 {
  "id": "demo-kotlin-q-7",
  "quiz_id": "demo-quiz-kotlin-1",
  "kind": "mcq",
  "question": "إيه ناتج 10 % 3 في Kotlin؟",
  "options": [
   "1",
   "3",
   "0",
   "3.33"
  ],
  "answer": "1",
  "explanation": "% هي باقي القسمة (modulus): 10 على 3 = 3 والباقي 1.",
  "difficulty": "medium",
  "code_snippet": null,
  "language": null,
  "rubric": null,
  "sort_order": 7
 },
 {
  "id": "demo-kotlin-q-8",
  "quiz_id": "demo-quiz-kotlin-1",
  "kind": "mcq",
  "question": "إزاي تحط قيمة متغير جوه نص في Kotlin؟",
  "options": [
   "println(\"Name: $name\")",
   "println(\"Name: \" + $name)",
   "println(\"Name: {name}\")",
   "println(\"Name: %name\")"
  ],
  "answer": "println(\"Name: $name\")",
  "explanation": "الـstring templates بتستخدم $ قبل اسم المتغير، أو ${التعبير} لو تعبير.",
  "difficulty": "medium",
  "code_snippet": null,
  "language": null,
  "rubric": null,
  "sort_order": 8
 },
 {
  "id": "demo-kotlin-q-9",
  "quiz_id": "demo-quiz-kotlin-1",
  "kind": "true_false",
  "question": "Kotlin فيها truthy/falsy زي JavaScript وPython، يعني ينفع تكتب if (count) على متغير رقمي.",
  "options": [
   "صح",
   "غلط"
  ],
  "answer": "غلط",
  "explanation": "Kotlin مفيش فيها truthy/falsy؛ لازم تدّي Boolean حقيقي في الشرط.",
  "difficulty": "easy",
  "code_snippet": null,
  "language": null,
  "rubric": null,
  "sort_order": 9
 },
 {
  "id": "demo-kotlin-q-10",
  "quiz_id": "demo-quiz-kotlin-1",
  "kind": "true_false",
  "question": "الدالة compareTo بترجع 0 لو النصين متساويين.",
  "options": [
   "صح",
   "غلط"
  ],
  "answer": "صح",
  "explanation": "compareTo(string) بترجع 0 لو النصين زي بعض.",
  "difficulty": "medium",
  "code_snippet": null,
  "language": null,
  "rubric": null,
  "sort_order": 10
 },
 {
  "id": "demo-kotlin-q-11",
  "quiz_id": "demo-quiz-kotlin-1",
  "kind": "true_false",
  "question": "الحرف (Char) في Kotlin ينفع تقارنه برقم زي keyCode == 97.",
  "options": [
   "صح",
   "غلط"
  ],
  "answer": "غلط",
  "explanation": "الحروف في Kotlin مش بتتعامل كأرقام مباشرة؛ المقارنة دي مش هتشتغل.",
  "difficulty": "medium",
  "code_snippet": null,
  "language": null,
  "rubric": null,
  "sort_order": 11
 },
 {
  "id": "demo-kotlin-q-12",
  "quiz_id": "demo-quiz-kotlin-1",
  "kind": "write_code",
  "question": "اكتب برنامج Kotlin فيه main يطبع الاسم والعمر باستخدام val وstring templates، بحيث يطلع: Name: Ali و Age: 20.",
  "options": null,
  "answer": "fun main() {\n  val name = \"Ali\"\n  val age = 20\n  println(\"Name: $name\")\n  println(\"Age: $age\")\n}",
  "explanation": "main هي نقطة البداية، وval بتعرّف قيمة ثابتة، و$name بيحط قيمة المتغير جوه النص.",
  "difficulty": "easy",
  "code_snippet": null,
  "language": "kotlin",
  "rubric": [
   {
    "check": "fun\\s+main\\s*\\(",
    "weight": 25,
    "label": "دالة main"
   },
   {
    "check": "val\\s+name\\s*=\\s*\"Ali\"",
    "weight": 25,
    "label": "val name بالقيمة Ali"
   },
   {
    "check": "val\\s+age\\s*=\\s*20",
    "weight": 25,
    "label": "val age بالقيمة 20"
   },
   {
    "check": "println\\s*\\(\\s*\"Name:\\s*\\$name\"",
    "weight": 25,
    "label": "استخدام string template"
   }
  ],
  "sort_order": 12
 },
 {
  "id": "demo-kotlin-q-13",
  "quiz_id": "demo-quiz-kotlin-1",
  "kind": "fix_code",
  "question": "الكود ده المفروض يطبع اسم الطالب وعمره، بس فيه خطأين: بيحاول يغيّر قيمة val، والنص مش بياخد قيمة المتغير. صلّحه.",
  "options": null,
  "answer": "fun main() {\n  var name = \"Sara\"\n  name = \"Sara Ali\"\n  println(\"Name: $name\")\n}",
  "explanation": "val مينفعش يتغير بعد الإسناد، فلازم var؛ والنص لازم $name عشان يطبع القيمة مش الكلمة نفسها.",
  "difficulty": "medium",
  "code_snippet": null,
  "language": "kotlin",
  "rubric": [
   {
    "check": "var\\s+name\\s*=",
    "weight": 35,
    "label": "استخدام var للمتغير اللي بيتغير"
   },
   {
    "check": "\\$name",
    "weight": 35,
    "label": "string template بـ$name"
   },
   {
    "check": "val\\s+name\\s*=\\s*\"Sara\"\\s*\\n\\s*name\\s*=",
    "weight": 30,
    "negate": true,
    "label": "مفيش تعديل على val"
   }
  ],
  "sort_order": 13
 }
];

export const DEMO_KOTLIN_L1_QUIZ: LessonQuiz = {
  id: "demo-quiz-kotlin-1",
  subject_id: "demo-subject-kotlin",
  lesson_id: "demo-lesson-kotlin-1",
  covers_lessons: [1],
  title: "Kotlin — L1: Introduction — Data Types and If Statement",
  author: "AntiDrive",
  source_url: null,
  attribution: "أسئلة من سلايدات المحاضرة الأولى (IT301).",
  question_count: DEMO_KOTLIN_L1_QUESTIONS.length,
  questions: DEMO_KOTLIN_L1_QUESTIONS,
};
