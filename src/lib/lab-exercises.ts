export interface LabCheck {
  check: string;
  label: string;
}

export interface LabExercise {
  id: string;
  title: string;
  task: string;
  starter: string;
  language: string;
  checks: LabCheck[];
  model: string;
}

export const KOTLIN_EXERCISES: LabExercise[] = [
  {
    id: "k1",
    title: "1) كلاس BankAccount",
    task: "اكتب كلاس BankAccount فيه رصيد ابتدائي، ودالة deposit بتزيد الرصيد، ودالة withdraw بترجع false لو الرصيد مش كفاية. وفي main جرّب.",
    starter: "class BankAccount(private var balance: Int) {\n  // اكتب deposit و withdraw هنا\n}\n\nfun main() {\n  val acc = BankAccount(100)\n  // جرّب\n}",
    language: "kotlin",
    checks: [
      { check: "class\\s+BankAccount", label: "class BankAccount" },
      { check: "fun\\s+deposit\\s*\\(", label: "دالة deposit" },
      { check: "fun\\s+withdraw\\s*\\(", label: "دالة withdraw" },
      { check: "balance\\s*[+\\-]=", label: "تعديل الرصيد" },
      { check: "return\\s+false", label: "ترجع false لما الرصيد مش كفاية" },
      { check: "fun\\s+main\\s*\\(", label: "main" },
    ],
    model: "class BankAccount(private var balance: Int) {\n  fun deposit(amount: Int) {\n    balance += amount\n  }\n\n  fun withdraw(amount: Int): Boolean {\n    if (amount > balance) return false\n    balance -= amount\n    return true\n  }\n}\n\nfun main() {\n  val acc = BankAccount(100)\n  acc.deposit(50)\n  println(acc.withdraw(200))\n}",
  },
  {
    id: "k2",
    title: "2) دالة single expression",
    task: "اكتب دالة maxOf2(a, b) بجسم تعبير واحد بترجع الأكبر، وprintGrade(score) بترجع الحرف باستخدام when كتعبير.",
    starter: "fun maxOf2(a: Int, b: Int) = \n\nfun printGrade(score: Int): String = when {\n  // اكمل\n}",
    language: "kotlin",
    checks: [
      { check: "fun\\s+maxOf2\\s*\\([^)]*\\)\\s*=", label: "maxOf2 بجسم تعبير واحد" },
      { check: "if\\s*\\(", label: "if داخل التعبير" },
      { check: "fun\\s+printGrade\\s*\\(", label: "دالة printGrade" },
      { check: "when\\s*\\{", label: "when كتعبير" },
      { check: "in\\s+90\\.\\.100", label: "مدى 90..100" },
      { check: "else\\s*->", label: "فرع else" },
    ],
    model: "fun maxOf2(a: Int, b: Int) = if (a > b) a else b\n\nfun printGrade(score: Int): String = when {\n  score in 90..100 -> \"A\"\n  score in 80..89 -> \"B\"\n  score in 70..79 -> \"C\"\n  else -> \"F\"\n}",
  },
  {
    id: "k3",
    title: "3) استثناءات",
    task: "اكتب دالة divide(x, y) ترمي ArithmeticException لو y = 0، وفي main امسكها بـtry-catch واطبع الرسالة.",
    starter: "fun divide(x: Int, y: Int): Int {\n  // اكتب\n}\n\nfun main() {\n  try {\n  } catch (e: Exception) {\n  }\n}",
    language: "kotlin",
    checks: [
      { check: "fun\\s+divide\\s*\\(", label: "دالة divide" },
      { check: "throw\\s+", label: "throw" },
      { check: "try\\s*\\{", label: "try" },
      { check: "catch\\s*\\(", label: "catch" },
      { check: "println\\s*\\(", label: "طباعة الرسالة" },
    ],
    model: "fun divide(x: Int, y: Int): Int {\n  if (y == 0) throw ArithmeticException(\"Divide by zero\")\n  return x / y\n}\n\nfun main() {\n  try {\n    println(divide(10, 0))\n  } catch (e: Exception) {\n    println(e.message)\n  }\n}",
  },
  {
    id: "k4",
    title: "4) مجموعات",
    task: "اكتب كلاس Course فيه mutableList من أسماء الطلاب، ودوال addStudent و removeStudent و printStudents، وجرّب في main.",
    starter: "class Course {\n  // اكتب\n}\n\nfun main() {\n}",
    language: "kotlin",
    checks: [
      { check: "class\\s+Course", label: "class Course" },
      { check: "mutableListOf", label: "mutableListOf" },
      { check: "fun\\s+addStudent", label: "addStudent" },
      { check: "fun\\s+removeStudent", label: "removeStudent" },
      { check: "fun\\s+printStudents", label: "printStudents" },
      { check: "forEach|for\\s*\\(", label: "المرور على العناصر" },
    ],
    model: "class Course {\n  private val students = mutableListOf<String>()\n\n  fun addStudent(name: String) { students.add(name) }\n  fun removeStudent(name: String) { students.remove(name) }\n  fun printStudents() { students.forEach { println(it) } }\n}\n\nfun main() {\n  val c = Course()\n  c.addStudent(\"Ali\")\n  c.addStudent(\"Mona\")\n  c.printStudents()\n}",
  },
];

export const DB_EXERCISES: LabExercise[] = [
  {
    id: "d1",
    title: "1) SELECT + WHERE",
    task: "اعرض first_name و last_name و salary للموظفين اللي راتبهم أكبر من 10000، مرتبين تنازليًا بالراتب.",
    starter: "SELECT\nFROM employees\n",
    language: "sql",
    checks: [
      { check: "SELECT\\s+first_name", label: "first_name في SELECT" },
      { check: "last_name", label: "last_name" },
      { check: "salary", label: "salary" },
      { check: "FROM\\s+employees", label: "FROM employees" },
      { check: "WHERE\\s+salary\\s*>\\s*10000", label: "شرط الراتب" },
      { check: "ORDER\\s+BY\\s+salary\\s+DESC", label: "ترتيب تنازلي" },
    ],
    model: "SELECT first_name, last_name, salary\nFROM employees\nWHERE salary > 10000\nORDER BY salary DESC;",
  },
  {
    id: "d2",
    title: "2) GROUP BY + HAVING",
    task: "اعرض department_id وأعلى راتب في كل قسم، للأقسام اللي أعلى راتب فيها أكبر من 10000.",
    starter: "SELECT department_id,\nFROM employees\n",
    language: "sql",
    checks: [
      { check: "MAX\\s*\\(\\s*salary\\s*\\)", label: "MAX(salary)" },
      { check: "GROUP\\s+BY\\s+department_id", label: "GROUP BY department_id" },
      { check: "HAVING\\s+MAX\\s*\\(", label: "HAVING على MAX" },
    ],
    model: "SELECT department_id, MAX(salary)\nFROM employees\nGROUP BY department_id\nHAVING MAX(salary) > 10000;",
  },
  {
    id: "d3",
    title: "3) NULL و IS NULL",
    task: "اعرض last_name و commission_pct للموظفين اللي مالهاش commission.",
    starter: "SELECT\nFROM employees\n",
    language: "sql",
    checks: [
      { check: "commission_pct", label: "العمود commission_pct" },
      { check: "IS\\s+NULL", label: "IS NULL" },
    ],
    model: "SELECT last_name, commission_pct\nFROM employees\nWHERE commission_pct IS NULL;",
  },
  {
    id: "d4",
    title: "4) المعاملة",
    task: "احذف الموظف رقم 99999، أضف قسم (290, 'Corporate Tax', NULL, 1700)، وبعدين COMMIT.",
    starter: "",
    language: "sql",
    checks: [
      { check: "DELETE\\s+FROM\\s+employees", label: "DELETE" },
      { check: "WHERE\\s+employee_id\\s*=\\s*99999", label: "شرط الحذف" },
      { check: "INSERT\\s+INTO\\s+departments", label: "INSERT" },
      { check: "290", label: "رقم القسم" },
      { check: "COMMIT", label: "COMMIT" },
    ],
    model: "DELETE FROM employees\nWHERE employee_id = 99999;\n\nINSERT INTO departments\nVALUES (290, 'Corporate Tax', NULL, 1700);\n\nCOMMIT;",
  },
];
