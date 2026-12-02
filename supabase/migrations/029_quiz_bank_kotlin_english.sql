-- Kotlin (IT301) quiz bank rewritten in English (77 questions, 6 lessons)
with v(lesson_no, ord, question, options, answer, explanation, difficulty, code_snippet, language, rubric) as (
values
  (1, 1, $ss$Which platform does Kotlin run on?$ss$, $ss$["JVM (Java Virtual Machine)", "The browser only", ".NET", "The Python interpreter"]$ss$::jsonb, $ss$JVM (Java Virtual Machine)$ss$, $ss$Kotlin targets the Java platform and its programs run on the JVM, alongside Groovy, Scala and Jython.$ss$, $ss$easy$ss$, null, null, null),
  (1, 2, $ss$Who created Kotlin?$ss$, $ss$["JetBrains", "Google", "Oracle", "Microsoft"]$ss$::jsonb, $ss$JetBrains$ss$, $ss$Kotlin comes from JetBrains, the same company behind IntelliJ, PyCharm and WebStorm.$ss$, $ss$easy$ss$, null, null, null),
  (1, 3, $ss$What is the difference between var and val?$ss$, $ss$["var can change after it is assigned, val cannot", "val can change and var cannot", "There is no difference", "var is only for strings"]$ss$::jsonb, $ss$var can change after it is assigned, val cannot$ss$, $ss$val is like final in Java: immutable. var is mutable.$ss$, $ss$easy$ss$, null, null, null),
  (1, 4, $ss$In the line val age = 22, what is the type of the variable?$ss$, $ss$["Int", "Double", "String", "Boolean"]$ss$::jsonb, $ss$Int$ss$, $ss$Kotlin infers the type from the value (type inference): 22 is Int, 3.85 is Double, "Sara" is String, true is Boolean.$ss$, $ss$easy$ss$, null, null, null),
  (1, 5, $ss$What does readLine() return?$ss$, $ss$["A String, always", "An Int", "A Boolean", "A Double"]$ss$::jsonb, $ss$A String, always$ss$, $ss$You have to convert the result if you want a number, for example readLine()!!.toInt().$ss$, $ss$medium$ss$, null, null, null),
  (1, 6, $ss$How do you read a number from the user and convert it to Int?$ss$, $ss$["readLine()!!.toInt()", "readLine().toNumber()", "readInt()", "readLine().int"]$ss$::jsonb, $ss$readLine()!!.toInt()$ss$, $ss$readLine() returns a String, toInt() converts it, and !! asserts the value is not null.$ss$, $ss$medium$ss$, null, null, null),
  (1, 7, $ss$What is the result of 10 % 3 in Kotlin?$ss$, $ss$["1", "3", "0", "3.33"]$ss$::jsonb, $ss$1$ss$, $ss$% is the remainder (modulus): 10 divided by 3 is 3 with a remainder of 1.$ss$, $ss$medium$ss$, null, null, null),
  (1, 8, $ss$How do you put a variable value inside a string in Kotlin?$ss$, $ss$["println(\"Name: $name\")", "println(\"Name: \" + $name)", "println(\"Name: {name}\")", "println(\"Name: %name\")"]$ss$::jsonb, $ss$println("Name: $name")$ss$, $ss$String templates use $ before the variable name, or ${expression} for a full expression.$ss$, $ss$medium$ss$, null, null, null),
  (1, 9, $ss$Kotlin has truthy/falsy values like JavaScript and Python, so you can write if (count) on a number.$ss$, $ss$["True", "False"]$ss$::jsonb, $ss$False$ss$, $ss$Kotlin has no truthy/falsy: the condition must be a real Boolean.$ss$, $ss$easy$ss$, null, null, null),
  (1, 10, $ss$compareTo returns 0 when the two strings are equal.$ss$, $ss$["True", "False"]$ss$::jsonb, $ss$True$ss$, $ss$compareTo(string) returns 0 when the strings are the same.$ss$, $ss$medium$ss$, null, null, null),
  (1, 11, $ss$A Char in Kotlin can be compared directly with a number, like keyCode == 97.$ss$, $ss$["True", "False"]$ss$::jsonb, $ss$False$ss$, $ss$Characters in Kotlin cannot be treated as numbers directly, so that comparison does not work.$ss$, $ss$medium$ss$, null, null, null),
  (1, 12, $ss$Write a Kotlin program with a main that prints the name and the age using val and string templates, producing: Name: Ali and Age: 20.$ss$, null, $ss$fun main() {
  val name = "Ali"
  val age = 20
  println("Name: $name")
  println("Age: $age")
}$ss$, $ss$main is the entry point, val declares a fixed value, and $name puts the variable value inside the string.$ss$, $ss$easy$ss$, null, $ss$kotlin$ss$, $ss$[{"check": "fun\\s+main\\s*\\(", "weight": 25, "label": "main function"}, {"check": "val\\s+name\\s*=\\s*\"Ali\"", "weight": 25, "label": "val name with the value Ali"}, {"check": "val\\s+age\\s*=\\s*20", "weight": 25, "label": "val age with the value 20"}, {"check": "println\\s*\\(\\s*\"Name:\\s*\\$name\"", "weight": 25, "label": "uses a string template"}]$ss$::jsonb),
  (1, 13, $ss$This code should print the student's name and age, but it has two mistakes: it tries to change a val, and the text does not pick up the variable value. Fix it.$ss$, null, $ss$fun main() {
  var name = "Sara"
  name = "Sara Ali"
  println("Name: $name")
}$ss$, $ss$A val cannot be reassigned, so it has to be var; and the string needs $name so it prints the value, not the word itself.$ss$, $ss$medium$ss$, $ss$fun main() {
  val name = "Sara"
  name = "Sara Ali"
  println("Name: name")
}$ss$, $ss$kotlin$ss$, $ss$[{"check": "var\\s+name\\s*=", "weight": 35, "label": "uses var for the variable that changes"}, {"check": "\\$name", "weight": 35, "label": "string template with $name"}, {"check": "val\\s+name\\s*=\\s*\"Sara\"\\s*\\n\\s*name\\s*=", "weight": 30, "label": "no reassignment of a val", "negate": true}]$ss$::jsonb),
  (2, 1, $ss$How do you create an array in Kotlin?$ss$, $ss$["arrayOf(1, 2, 3, 4)", "int[] num = {1,2,3,4}", "new int[4]", "Array[1,2,3,4]"]$ss$::jsonb, $ss$arrayOf(1, 2, 3, 4)$ss$, $ss$Kotlin has no Java-style square-bracket syntax; you use arrayOf, arrayOfNulls or the Array constructor.$ss$, $ss$easy$ss$, null, null, null),
  (2, 2, $ss$What does arrayOfNulls<Int>(5) do?$ss$, $ss$["It creates an array of size 5 whose elements are all null", "It creates an array with five zeros", "It creates an empty array", "It creates an array of one string"]$ss$::jsonb, $ss$It creates an array of size 5 whose elements are all null$ss$, $ss$arrayOfNulls creates an array of the requested size with every element null until you fill it.$ss$, $ss$easy$ss$, null, null, null),
  (2, 3, $ss$How do you get the number of elements in an array called cars?$ss$, $ss$["cars.size", "cars.length()", "cars.count", "size(cars)"]$ss$::jsonb, $ss$cars.size$ss$, $ss$The size property returns the number of elements.$ss$, $ss$easy$ss$, null, null, null),
  (2, 4, $ss$How do you check that the element "Volvo" exists in an array called cars?$ss$, $ss$["if (\"Volvo\" in cars)", "if (cars.contains = \"Volvo\")", "if (cars[\"Volvo\"])", "if (\"Volvo\" == cars)"]$ss$::jsonb, $ss$if ("Volvo" in cars)$ss$, $ss$The in operator tests whether the element exists in the array.$ss$, $ss$medium$ss$, null, null, null),
  (2, 5, $ss$What does the Array constructor take in Kotlin?$ss$, $ss$["The size of the array and a function that takes the index and returns the initial value", "Only the number of elements", "Only the list of elements", "The array name and its type"]$ss$::jsonb, $ss$The size of the array and a function that takes the index and returns the initial value$ss$, $ss$The constructor takes the size and a lambda that computes each element's value from its index.$ss$, $ss$medium$ss$, null, null, null),
  (2, 6, $ss$In val cars = arrayOf("Volvo", "BMW", "Ford"), what is cars[0]?$ss$, $ss$["Volvo", "BMW", "Ford", "An error"]$ss$::jsonb, $ss$Volvo$ss$, $ss$Indexes start at 0, so the first element is Volvo.$ss$, $ss$easy$ss$, null, null, null),
  (2, 7, $ss$A Kotlin array is a generic class with a type parameter.$ss$, $ss$["True", "False"]$ss$::jsonb, $ss$True$ss$, $ss$The Kotlin array is a generic class, which is what allows arrayOf<Int>(...).$ss$, $ss$medium$ss$, null, null, null),
  (2, 8, $ss$The syntax int[] numbers = {1,2,3,4,5} is valid in Kotlin.$ss$, $ss$["True", "False"]$ss$::jsonb, $ss$False$ss$, $ss$That is Java syntax; Kotlin has no array object created with square brackets like that.$ss$, $ss$easy$ss$, null, null, null),
  (2, 9, $ss$The parameter of main is an Array<String>.$ss$, $ss$["True", "False"]$ss$::jsonb, $ss$True$ss$, $ss$fun main(args: Array<String>) — the parameter really is an array of strings.$ss$, $ss$medium$ss$, null, null, null),
  (2, 10, $ss$This code should print every element of the array, but it throws an index out of bounds error. Fix it.$ss$, null, $ss$val arrayname = arrayOf(1, 2, 3, 4, 5)
for (i in 0..arrayname.size - 1) {
  print(" " + arrayname[i])
}$ss$, $ss$The last index is size - 1, so the range 0..size tries to reach an element that does not exist.$ss$, $ss$medium$ss$, $ss$val arrayname = arrayOf(1, 2, 3, 4, 5)
for (i in 0..arrayname.size) {
  print(" " + arrayname[i])
}$ss$, $ss$kotlin$ss$, $ss$[{"check": "0\\s*\\.\\.\\s*\\w+\\.size\\s*-\\s*1", "weight": 45, "label": "the range ends at size - 1"}, {"check": "arrayname\\s*\\[\\s*i\\s*\\]", "weight": 25, "label": "access by index"}, {"check": "(for\\s*\\(\\s*\\w+\\s+in|indices|until)", "weight": 30, "label": "uses a correct loop"}]$ss$::jsonb),
  (2, 11, $ss$Write a Kotlin program with an array of numbers [1, 2, 3, 4, 5] that prints their sum.$ss$, null, $ss$fun main() {
  val nums = arrayOf(1, 2, 3, 4, 5)
  var sum = 0
  for (n in nums) {
    sum += n
  }
  println(sum)
}$ss$, $ss$Accumulate into a var and print it at the end, or use the built-in sum().$ss$, $ss$medium$ss$, null, $ss$kotlin$ss$, $ss$[{"check": "arrayOf\\s*\\(", "weight": 20, "label": "creates the array"}, {"check": "(for\\s*\\(\\s*\\w+\\s+in|indices|\\.sum\\(\\))", "weight": 30, "label": "walks over the elements"}, {"check": "sum\\s*\\+=", "weight": 30, "label": "adds the elements"}, {"check": "println", "weight": 20, "label": "prints the result"}]$ss$::jsonb),
  (2, 12, $ss$Name three ways to create an array in Kotlin, and explain the difference between walking with indices and the direct for (x in array) loop.$ss$, null, $ss$The three ways are arrayOf() for an array with values ready, arrayOfNulls() for an array of a given size with all elements null, and the Array constructor with a size and a lambda. Walking with indices gives you the position and lets you change elements by index, while for (x in array) hands you each element directly through the array's iterator and is shorter and safer.$ss$, $ss$Graded by keywords; an answer that does not reach the threshold goes to manual review.$ss$, $ss$medium$ss$, null, null, $ss$[{"check": "arrayOf\\s*\\(", "weight": 25, "label": "arrayOf"}, {"check": "arrayOfNulls", "weight": 20, "label": "arrayOfNulls"}, {"check": "(Array\\s*\\(|constructor)", "weight": 20, "label": "Array constructor"}, {"check": "(indices|index)", "weight": 20, "label": "walking with indices"}, {"check": "(iterator|for\\s*\\()", "weight": 15, "label": "the direct loop"}]$ss$::jsonb),
  (3, 1, $ss$Which reserved word declares a function in Kotlin?$ss$, $ss$["fun", "function", "def", "void"]$ss$::jsonb, $ss$fun$ss$, $ss$A function starts with fun, followed by the name and the parentheses holding the parameters.$ss$, $ss$easy$ss$, null, null, null),
  (3, 2, $ss$Where can you write functions in Kotlin?$ss$, $ss$["Inside a class (member), outside classes (top-level), or inside another function (local)", "Inside a class only", "Outside classes only", "Inside main only"]$ss$::jsonb, $ss$Inside a class (member), outside classes (top-level), or inside another function (local)$ss$, $ss$Those three forms are in the lecture, and the declaration mechanics are the same in all three.$ss$, $ss$medium$ss$, null, null, null),
  (3, 3, $ss$A function that returns no value has which return type in Kotlin?$ss$, $ss$["Unit", "void", "null", "Nothing"]$ss$::jsonb, $ss$Unit$ss$, $ss$In Java you write void, but Kotlin infers Unit and you do not have to write it.$ss$, $ss$medium$ss$, null, null, null),
  (3, 4, $ss$The function bigSmall returns Pair<Int, Int>. How do you take the two values into two variables?$ss$, $ss$["var (x, y) = bigSmall(5, 3)", "var x = bigSmall(5,3)[0]", "var x, y = bigSmall(5, 3)", "Pair x, y = bigSmall(5, 3)"]$ss$::jsonb, $ss$var (x, y) = bigSmall(5, 3)$ss$, $ss$A destructuring declaration unpacks the Pair into two variables at once.$ss$, $ss$medium$ss$, null, null, null),
  (3, 5, $ss$What does a single expression function look like?$ss$, $ss$["fun sumInt(a: Int, b: Int) = a + b", "fun sumInt(a, b) { return a + b }", "sumInt(a, b) = a + b", "fun sumInt(a: Int, b: Int): return a + b"]$ss$::jsonb, $ss$fun sumInt(a: Int, b: Int) = a + b$ss$, $ss$It drops the curly braces, the return statement and the return type, and the expression itself is the returned value.$ss$, $ss$easy$ss$, null, null, null),
  (3, 6, $ss$What is the point of default arguments?$ss$, $ss$["They let the caller omit some arguments, which then take the default value", "They make the function return two values", "They stop any arguments being passed", "They make the function local"]$ss$::jsonb, $ss$They let the caller omit some arguments, which then take the default value$ss$, $ss$For example fun connectToDb(hostname: String = "localhost", ...) lets the caller leave those parameters out.$ss$, $ss$medium$ss$, null, null, null),
  (3, 7, $ss$Kotlin infers the return type from the function body, so you do not have to write it.$ss$, $ss$["True", "False"]$ss$::jsonb, $ss$True$ss$, $ss$The return type is optional because the compiler infers it, but you can still write it explicitly.$ss$, $ss$easy$ss$, null, null, null),
  (3, 8, $ss$A function name may start with a number.$ss$, $ss$["True", "False"]$ss$::jsonb, $ss$False$ss$, $ss$A function name must not start with a number, must not be a reserved word, must not contain special characters, and should contain a verb.$ss$, $ss$easy$ss$, null, null, null),
  (3, 9, $ss$A single expression function needs curly braces.$ss$, $ss$["True", "False"]$ss$::jsonb, $ss$False$ss$, $ss$The braces are replaced by an = sign followed by the expression.$ss$, $ss$medium$ss$, null, null, null),
  (3, 10, $ss$This function should return the sum of two numbers, but the compiler rejects it because the return type does not match. Fix it.$ss$, null, $ss$fun add(a: Int, b: Int): Int {
  return a + b
}$ss$, $ss$The sum of two Ints is an Int, so the return type has to be Int (or you let Kotlin infer it).$ss$, $ss$medium$ss$, $ss$fun add(a: Int, b: Int): String {
  return a + b
}$ss$, $ss$kotlin$ss$, $ss$[{"check": "fun\\s+add\\s*\\(\\s*a\\s*:\\s*Int\\s*,", "weight": 55, "label": "return type is Int"}, {"check": "return\\s+a\\s*\\+\\s*b", "weight": 30, "label": "returns the sum"}, {"check": ":\\s*String", "weight": 15, "label": "no wrong String return type", "negate": true}]$ss$::jsonb),
  (3, 11, $ss$Write a BankAccount class with a starting balance and two functions: deposit adds an amount, withdraw subtracts an amount when the balance allows it, and a third function prints the balance. In main, add 100 and withdraw 30.$ss$, null, $ss$class BankAccount(var balance: Double) {
  fun deposit(amount: Double) {
    balance += amount
  }

  fun withdraw(amount: Double) {
    if (amount <= balance) balance -= amount
  }

  fun show() {
    println("Balance: $balance")
  }
}

fun main() {
  val acc = BankAccount(0.0)
  acc.deposit(100.0)
  acc.withdraw(30.0)
  acc.show()
}$ss$, $ss$The class keeps its state in balance and the functions change it; the withdrawal checks the balance is enough first.$ss$, $ss$medium$ss$, null, $ss$kotlin$ss$, $ss$[{"check": "class\\s+BankAccount", "weight": 20, "label": "BankAccount class"}, {"check": "fun\\s+deposit\\s*\\(", "weight": 15, "label": "deposit function"}, {"check": "fun\\s+withdraw\\s*\\(", "weight": 15, "label": "withdraw function"}, {"check": "balance\\s*\\+=", "weight": 15, "label": "adds to the balance"}, {"check": "balance\\s*-=", "weight": 15, "label": "subtracts from the balance"}, {"check": "(if\\s*\\(|amount\\s*<=?\\s*balance)", "weight": 20, "label": "checks the balance is enough"}]$ss$::jsonb),
  (3, 12, $ss$Write a single expression function called maxOf2 that returns the larger of two numbers.$ss$, null, $ss$fun maxOf2(a: Int, b: Int) = if (a > b) a else b$ss$, $ss$The function is one line with =, and the if expression returns the value directly.$ss$, $ss$easy$ss$, null, $ss$kotlin$ss$, $ss$[{"check": "fun\\s+maxOf2\\s*\\(\\s*a\\s*:\\s*Int", "weight": 50, "label": "single expression form"}, {"check": "if\\s*\\(\\s*a\\s*>\\s*b\\s*\\)", "weight": 30, "label": "compares the two numbers"}, {"check": "(else|maxOf)", "weight": 20, "label": "returns the larger one"}]$ss$::jsonb),
  (3, 13, $ss$Explain where you can write a function in Kotlin, and what default arguments and named arguments are good for.$ss$, null, $ss$A function can be written inside a class (member function), outside classes (top-level function), or inside another function (local function). Default arguments give a parameter a value so the caller can skip it, and named arguments let the caller write the parameter name at the call site, so the order does not matter and the call is easier to read.$ss$, $ss$Graded by keywords; an answer that does not reach the threshold goes to manual review.$ss$, $ss$medium$ss$, null, null, $ss$[{"check": "(member)", "weight": 25, "label": "member functions"}, {"check": "(top-level)", "weight": 25, "label": "top-level functions"}, {"check": "(local)", "weight": 20, "label": "local functions"}, {"check": "(default)", "weight": 15, "label": "default arguments"}, {"check": "(named)", "weight": 15, "label": "named arguments"}]$ss$::jsonb),
  (4, 1, $ss$Kotlin has no switch, so what does it use instead?$ss$, $ss$["when", "case", "match", "select"]$ss$::jsonb, $ss$when$ss$, $ss$when is the replacement for switch in Kotlin and looks very close to it.$ss$, $ss$easy$ss$, null, null, null),
  (4, 2, $ss$When you use when as an expression that returns a value, what must be present?$ss$, $ss$["An else branch", "break at the end of every branch", "return before every branch", "A default branch"]$ss$::jsonb, $ss$An else branch$ss$, $ss$The compiler has to know every case is covered, so else is required when when returns a value.$ss$, $ss$medium$ss$, null, null, null),
  (4, 3, $ss$What is the difference between when and switch regarding break?$ss$, $ss$["when does not need break, because it does not fall through to the next branch", "when needs break like switch", "switch does not need break", "Both need break"]$ss$::jsonb, $ss$when does not need break, because it does not fall through to the next branch$ss$, $ss$In switch you need break to avoid fall-through; when stops at the first match automatically.$ss$, $ss$medium$ss$, null, null, null),
  (4, 4, $ss$What is the main difference between while and do...while?$ss$, $ss$["do...while runs the body once before testing the condition", "while runs the body at least once", "do...while does not repeat", "There is no difference"]$ss$::jsonb, $ss$do...while runs the body once before testing the condition$ss$, $ss$In do...while the condition is tested after the first run, so the body always runs at least once.$ss$, $ss$medium$ss$, null, null, null),
  (4, 5, $ss$How do you write a range from 1 to 10 in Kotlin?$ss$, $ss$["1..10", "1...10", "range(1,10)", "1 to 10"]$ss$::jsonb, $ss$1..10$ss$, $ss$A range is written with the .. operator (the form of rangeTo()), and membership is tested with in.$ss$, $ss$easy$ss$, null, null, null),
  (4, 6, $ss$How do you check that 9 is inside the range zeroToTen?$ss$, $ss$["if (9 in zeroToTen)", "if (9 inside zeroToTen)", "if (zeroToTen.has(9))", "if (9..zeroToTen)"]$ss$::jsonb, $ss$if (9 in zeroToTen)$ss$, $ss$The in operator tests membership in the range.$ss$, $ss$easy$ss$, null, null, null),
  (4, 7, $ss$You can put several values in one when branch, like 43, 44, 45.$ss$, $ss$["True", "False"]$ss$::jsonb, $ss$True$ss$, $ss$A branch accepts several comma-separated values, and it also accepts a range such as in 46..100.$ss$, $ss$medium$ss$, null, null, null),
  (4, 8, $ss$You can use a range inside a when branch, like in 46..100.$ss$, $ss$["True", "False"]$ss$::jsonb, $ss$True$ss$, $ss$That is exactly what the lecture example does.$ss$, $ss$medium$ss$, null, null, null),
  (4, 9, $ss$while and do...while in Kotlin are expressions that return a value.$ss$, $ss$["True", "False"]$ss$::jsonb, $ss$False$ss$, $ss$Both are statements, not expressions, just like in Java.$ss$, $ss$medium$ss$, null, null, null),
  (4, 10, $ss$This code should turn a student score into a letter grade using when as an expression, but the compiler rejects it. Fix it.$ss$, null, $ss$val grade = when (score) {
  in 90..100 -> "A"
  in 80..89 -> "B"
  else -> "F"
}$ss$, $ss$When when is used as an expression it needs else so that it covers every case.$ss$, $ss$medium$ss$, $ss$val grade = when (score) {
  in 90..100 -> "A"
  in 80..89 -> "B"
}$ss$, $ss$kotlin$ss$, $ss$[{"check": "when\\s*\\(\\s*score\\s*\\)", "weight": 30, "label": "when on the score variable"}, {"check": "else\\s*->", "weight": 45, "label": "an else branch is present"}, {"check": "in\\s+90\\.\\.100", "weight": 25, "label": "the range 90..100"}]$ss$::jsonb),
  (4, 11, $ss$Write a Kotlin program that reads a score from 0 to 100 and prints the grade using when: 90 and above A, 80 and above B, 70 and above C, 60 and above D, otherwise F.$ss$, null, $ss$fun main() {
  val score = readLine()!!.toInt()
  val grade = when (score) {
    in 90..100 -> "A"
    in 80..89 -> "B"
    in 70..79 -> "C"
    in 60..69 -> "D"
    else -> "F"
  }
  println(grade)
}$ss$, $ss$when as an expression returns the letter, the ranges cover every band, and else catches the rest.$ss$, $ss$medium$ss$, null, $ss$kotlin$ss$, $ss$[{"check": "readLine\\s*\\(", "weight": 20, "label": "reads the input"}, {"check": "when\\s*\\(", "weight": 20, "label": "uses when"}, {"check": "in\\s+90\\.\\.100", "weight": 20, "label": "the range 90..100"}, {"check": "in\\s+80\\.\\.89", "weight": 15, "label": "the range 80..89"}, {"check": "else\\s*->", "weight": 25, "label": "an else branch"}]$ss$::jsonb),
  (4, 12, $ss$Write a program that reads numbers from the user and adds them up, stopping when the user enters 0, then prints the sum. Use do...while.$ss$, null, $ss$fun main() {
  var sum = 0
  var input: String
  do {
    print("Enter an integer: ")
    input = readLine()!!
    sum += input.toInt()
  } while (input != "0")
  println("sum = $sum")
}$ss$, $ss$do...while runs the body before testing the condition, and the loop stops when the input is 0.$ss$, $ss$medium$ss$, null, $ss$kotlin$ss$, $ss$[{"check": "do\\s*\\{", "weight": 30, "label": "a do loop"}, {"check": "while\\s*\\(\\s*input\\s*!=", "weight": 30, "label": "stops when the input is 0"}, {"check": "sum\\s*\\+=", "weight": 20, "label": "adds the numbers"}, {"check": "readLine\\s*\\(", "weight": 20, "label": "reads the input"}]$ss$::jsonb),
  (4, 13, $ss$Compare when and switch in terms of fall-through and break, and explain how to use when as an expression that returns a value.$ss$, null, $ss$Kotlin has no switch and uses when instead. In switch, without break the code falls through to the next branch; when stops at the first match so it never needs break. When it is used as an expression, every branch becomes the returned value, and else is required so the expression covers every case.$ss$, $ss$Graded by keywords; an answer that does not reach the threshold goes to manual review.$ss$, $ss$medium$ss$, null, null, $ss$[{"check": "when.*switch", "weight": 20, "label": "when replaces switch"}, {"check": "(fall-through|break)", "weight": 30, "label": "the break difference"}, {"check": "(expression)", "weight": 30, "label": "when as an expression"}, {"check": "else", "weight": 20, "label": "else is required"}]$ss$::jsonb),
  (5, 1, $ss$Which construct does Kotlin use to handle exceptions?$ss$, $ss$["try-catch-finally", "try-except-finally", "catch-finally", "throw-catch"]$ss$::jsonb, $ss$try-catch-finally$ss$, $ss$Same idea as Java: try for the code, catch to handle it, finally for code that always runs.$ss$, $ss$easy$ss$, null, null, null),
  (5, 2, $ss$What runs in finally?$ss$, $ss$["Code that always runs, whether an error happened or not", "Code that runs only when there is an error", "Code that runs only when there is no error", "Code that runs once in the whole program"]$ss$::jsonb, $ss$Code that always runs, whether an error happened or not$ss$, $ss$finally is for cleanup code that must run in every case.$ss$, $ss$medium$ss$, null, null, null),
  (5, 3, $ss$Kotlin treats exceptions as unchecked. What does that mean?$ss$, $ss$["Writing try-catch is optional, not mandatory like checked exceptions", "Errors cannot happen at runtime", "You have to declare every exception yourself", "Exceptions do not stop the program"]$ss$::jsonb, $ss$Writing try-catch is optional, not mandatory like checked exceptions$ss$, $ss$Kotlin simplifies things: you do not have to write try-catch, but if the error is not handled the program stops.$ss$, $ss$medium$ss$, null, null, null),
  (5, 4, $ss$What is the result of: val result = try { 10/0 } catch (e: Exception) { -1 }$ss$, $ss$["result is -1", "result is 0", "The program stops with an error", "result is null"]$ss$::jsonb, $ss$result is -1$ss$, $ss$try can be an expression: it returns the value of the branch that ran, and dividing by zero went to catch and returned -1.$ss$, $ss$medium$ss$, null, null, null),
  (5, 5, $ss$With more than one catch block, what is the right order?$ss$, $ss$["The most specific exceptions first, then the general one such as Exception", "Exception first, then the specific ones", "The order does not matter", "Alphabetical order"]$ss$::jsonb, $ss$The most specific exceptions first, then the general one such as Exception$ss$, $ss$If Exception comes first it catches everything and the blocks after it never run.$ss$, $ss$medium$ss$, null, null, null),
  (5, 6, $ss$How do you declare a String variable that can hold null?$ss$, $ss$["var str: String? = null", "var str: String = null", "var str: nullable String = null", "var str: String! = null"]$ss$::jsonb, $ss$var str: String? = null$ss$, $ss$The question mark after the type makes it nullable.$ss$, $ss$medium$ss$, null, null, null),
  (5, 7, $ss$Dividing by zero and reaching an invalid array index are examples of exceptions.$ss$, $ss$["True", "False"]$ss$::jsonb, $ss$True$ss$, $ss$The lecture lists dividing by zero, an invalid array index, NullPointerException, an invalid number conversion and a missing file.$ss$, $ss$easy$ss$, null, null, null),
  (5, 8, $ss$arr?.forEach { println(it) } runs normally when arr is null.$ss$, $ss$["True", "False"]$ss$::jsonb, $ss$True$ss$, $ss$The safe call ?. skips the whole call when the value is null instead of throwing NullPointerException.$ss$, $ss$medium$ss$, null, null, null),
  (5, 9, $ss$If an exception is not handled, the program keeps running normally.$ss$, $ss$["True", "False"]$ss$::jsonb, $ss$False$ss$, $ss$If it is not handled the program stops with an error.$ss$, $ss$easy$ss$, null, null, null),
  (5, 10, $ss$This code should divide 10 by the variable y and handle division by zero, but there is no handling. Add the right try-catch.$ss$, null, $ss$try {
  println(10 / y)
} catch (e: ArithmeticException) {
  println("Divide by zero exception")
}$ss$, $ss$Code that may throw goes inside try, and the handling goes inside catch.$ss$, $ss$medium$ss$, $ss$println(10 / y)$ss$, $ss$kotlin$ss$, $ss$[{"check": "try\\s*\\{", "weight": 30, "label": "a try block"}, {"check": "catch\\s*\\(\\s*\\w+\\s*:\\s*(Arithmetic|Exception)", "weight": 40, "label": "a catch for the exception"}, {"check": "10\\s*/\\s*y", "weight": 30, "label": "the division inside try"}]$ss$::jsonb),
  (5, 11, $ss$Write a function DivideOperation(x: Int, y: Int) that returns the result of the division, or an error message when dividing by zero, using try as an expression.$ss$, null, $ss$fun DivideOperation(x: Int, y: Int): Any {
  return try {
    x / y
  } catch (exp: Exception) {
    "Divide by zero exception occurred"
  }
}$ss$, $ss$try/catch as an expression returns the success value or the fallback from catch, and the return type is Any so it can hold an Int or a String.$ss$, $ss$medium$ss$, null, $ss$kotlin$ss$, $ss$[{"check": "fun\\s+DivideOperation\\s*\\(", "weight": 25, "label": "the function declaration"}, {"check": "try\\s*\\{", "weight": 25, "label": "try as an expression"}, {"check": "catch\\s*\\(", "weight": 25, "label": "a catch is present"}, {"check": "x\\s*/\\s*y", "weight": 25, "label": "the division"}]$ss$::jsonb),
  (5, 12, $ss$Write a Calculator class with a divide(x, y) function that throws an exception with a message when y = 0, and in main call it inside try-catch and print the message.$ss$, null, $ss$class Calculator {
  fun divide(x: Int, y: Int): Int {
    if (y == 0) throw ArithmeticException("Divide by zero")
    return x / y
  }
}

fun main() {
  val c = Calculator()
  try {
    println(c.divide(10, 0))
  } catch (e: ArithmeticException) {
    println(e.message)
  }
}$ss$, $ss$The function checks the condition and throws, and the caller catches it with try-catch.$ss$, $ss$medium$ss$, null, $ss$kotlin$ss$, $ss$[{"check": "class\\s+Calculator", "weight": 20, "label": "the Calculator class"}, {"check": "fun\\s+divide\\s*\\(", "weight": 15, "label": "the divide function"}, {"check": "throw\\s+", "weight": 25, "label": "throws an exception"}, {"check": "try\\s*\\{", "weight": 20, "label": "try in main"}, {"check": "catch\\s*\\(", "weight": 20, "label": "catch in main"}]$ss$::jsonb),
  (5, 13, $ss$Explain how Kotlin handles exceptions, what finally is for, and how nullable types and the safe call avoid NullPointerException.$ss$, null, $ss$Kotlin uses try-catch-finally like Java, but its exceptions are unchecked so try-catch is optional. finally always runs, whether an error happened or not, which makes it the place for cleanup. Nullable types marked with ? only allow null when you say so, and the safe call ?. runs the operation only when the value is not null, so you never hit NullPointerException by accident.$ss$, $ss$Graded by keywords; an answer that does not reach the threshold goes to manual review.$ss$, $ss$medium$ss$, null, null, $ss$[{"check": "try.*catch", "weight": 25, "label": "try-catch"}, {"check": "finally", "weight": 20, "label": "finally"}, {"check": "(unchecked|optional)", "weight": 20, "label": "unchecked or optional"}, {"check": "(nullable|String\\?)", "weight": 20, "label": "nullable types"}, {"check": "(safe call|\\?\\.)", "weight": 15, "label": "safe call"}]$ss$::jsonb),
  (6, 1, $ss$How do you create a list that cannot be modified (immutable) in Kotlin?$ss$, $ss$["listOf(...)", "mutableListOf(...)", "arrayListOf(...)", "new ArrayList()"]$ss$::jsonb, $ss$listOf(...)$ss$, $ss$listOf creates a read-only list; any add or remove fails at compile time.$ss$, $ss$easy$ss$, null, null, null),
  (6, 2, $ss$What is the main difference between List and Set?$ss$, $ss$["A Set does not accept duplicate elements, while a List allows duplicates and keeps insertion order", "A Set is ordered and a List is not", "A List cannot be modified and a Set can", "There is no difference"]$ss$::jsonb, $ss$A Set does not accept duplicate elements, while a List allows duplicates and keeps insertion order$ss$, $ss$A Set removes duplicates automatically; a List is an ordered collection that allows repeated elements.$ss$, $ss$medium$ss$, null, null, null),
  (6, 3, $ss$How do you create a Map with keys and values in Kotlin?$ss$, $ss$["mapOf(\"key1\" to 1, \"key2\" to 2)", "mapOf(\"key1\": 1, \"key2\": 2)", "mapOf(\"key1\" => 1)", "hashMap[\"key1\" to 1]"]$ss$::jsonb, $ss$mapOf("key1" to 1, "key2" to 2)$ss$, $ss$A Map is a set of key-value pairs, created with mapOf and the key joined to the value with to.$ss$, $ss$medium$ss$, null, null, null),
  (6, 4, $ss$What is forEachIndexed good for?$ss$, $ss$["It gives you the element index and the element itself on every pass", "It sorts the elements", "It removes duplicates", "It converts the array to a list"]$ss$::jsonb, $ss$It gives you the element index and the element itself on every pass$ss$, $ss$The form is x.forEachIndexed { index, element -> ... }.$ss$, $ss$medium$ss$, null, null, null),
  (6, 5, $ss$Which array type works on primitive numbers without boxing?$ss$, $ss$["IntArray", "Array<Int>", "arrayOf<Int>()", "IntegerArray"]$ss$::jsonb, $ss$IntArray$ss$, $ss$Array<Int> stores Integer objects; IntArray, ByteArray, LongArray and ShortArray are for primitives.$ss$, $ss$medium$ss$, null, null, null),
  (6, 6, $ss$The Array constructor takes the array size and a lambda that returns the initial value for each element.$ss$, $ss$["True", "False"]$ss$::jsonb, $ss$True$ss$, $ss$For example Array(5, { i -> i * 1 }): the size first, then a lambda taking the index and returning the value.$ss$, $ss$medium$ss$, null, null, null),
  (6, 7, $ss$setOf(6, 9, 9, 0, 0) prints the duplicate elements as they are.$ss$, $ss$["True", "False"]$ss$::jsonb, $ss$False$ss$, $ss$A Set removes duplicates, so each value is printed once.$ss$, $ss$medium$ss$, null, null, null),
  (6, 8, $ss$One disadvantage of arrays is that the size is fixed and cannot grow or shrink at runtime.$ss$, $ss$["True", "False"]$ss$::jsonb, $ss$True$ss$, $ss$The lecture also notes they store one type only and provide no ready-made sorting and searching methods.$ss$, $ss$easy$ss$, null, null, null),
  (6, 9, $ss$This code fails to compile when adding an element. Fix it so elements can be added and removed.$ss$, null, $ss$val fruits = mutableListOf<String>("Apple")
fruits.add("Orange")
fruits.remove("Orange")$ss$, $ss$listOf is immutable and does not accept add or remove; you need mutableListOf to modify it.$ss$, $ss$medium$ss$, $ss$val fruits = listOf<String>("Apple")
fruits.add("Orange")
fruits.remove("Orange")$ss$, $ss$kotlin$ss$, $ss$[{"check": "mutableListOf", "weight": 50, "label": "uses mutableListOf"}, {"check": "add\\s*\\(", "weight": 25, "label": "adds an element"}, {"check": "remove", "weight": 25, "label": "removes an element"}]$ss$::jsonb),
  (6, 10, $ss$This code should print the value for each key of the map, but the declaration is wrong. Fix it.$ss$, null, $ss$val numbersMap = mapOf("key1" to 1, "key2" to 2, "key3" to 3)
println(numbersMap["key2"])$ss$, $ss$A Map is created with "key" to value, and the value is reached with numbersMap["key"], not by calling it.$ss$, $ss$medium$ss$, $ss$val numbersMap = mapOf("key1" = 1, "key2" = 2, "key3" = 3)
println(numbersMap("key2"))$ss$, $ss$kotlin$ss$, $ss$[{"check": "mapOf\\s*\\(", "weight": 25, "label": "mapOf"}, {"check": "\"key1\"\\s*to\\s*1", "weight": 40, "label": "the key to value form"}, {"check": "numbersMap\\s*\\[", "weight": 35, "label": "access by key in square brackets"}]$ss$::jsonb),
  (6, 11, $ss$Write a Course class with a mutableList of student names and functions addStudent, removeStudent and printStudents that prints every name. Try it in main.$ss$, null, $ss$class Course {
  private val students = mutableListOf<String>()

  fun addStudent(name: String) {
    students.add(name)
  }

  fun removeStudent(name: String) {
    students.remove(name)
  }

  fun printStudents() {
    students.forEach { println(it) }
  }
}

fun main() {
  val c = Course()
  c.addStudent("Ali")
  c.addStudent("Mona")
  c.removeStudent("Ali")
  c.printStudents()
}$ss$, $ss$The class keeps the students in a mutableList so it can add and remove, and printing walks over the elements.$ss$, $ss$medium$ss$, null, $ss$kotlin$ss$, $ss$[{"check": "class\\s+Course", "weight": 15, "label": "the Course class"}, {"check": "mutableListOf", "weight": 20, "label": "a mutableList"}, {"check": "fun\\s+addStudent", "weight": 15, "label": "the addStudent function"}, {"check": "fun\\s+removeStudent", "weight": 15, "label": "the removeStudent function"}, {"check": "fun\\s+printStudents", "weight": 15, "label": "the printStudents function"}, {"check": "(forEach|for\\s*\\()", "weight": 20, "label": "walks over the elements"}]$ss$::jsonb),
  (6, 12, $ss$Write a program that stores student grades in a Map (name to grade), prints every student with their grade, and prints the highest grade.$ss$, null, $ss$fun main() {
  val grades = mapOf("Ali" to 80, "Mona" to 95, "Omar" to 70)
  for ((name, grade) in grades) {
    println("$name: $grade")
  }
  println("Top: ${grades.values.maxOrNull()}")
}$ss$, $ss$The Map holds the name and grade pairs, iterating unpacks the key and value, and the top grade comes from values.$ss$, $ss$medium$ss$, null, $ss$kotlin$ss$, $ss$[{"check": "mapOf\\s*\\(", "weight": 25, "label": "mapOf"}, {"check": "to\\s+\\d+", "weight": 20, "label": "the key to value form"}, {"check": "(for\\s*\\(|\\.forEach)", "weight": 25, "label": "walks over the Map"}, {"check": "(maxOrNull|max\\(\\)|maxBy)", "weight": 30, "label": "finds the highest grade"}]$ss$::jsonb),
  (6, 13, $ss$Explain the difference between Arrays and Collections in Kotlin, the difference between immutable and mutable, and name the three collection types.$ss$, null, $ss$An Array holds a fixed number of values of the same type, must be initialised, and its size never changes at runtime. A collection can grow and shrink and comes with ready-made functions for sorting and searching. Immutable collections such as listOf and setOf are read-only, while mutable ones such as mutableListOf accept add and remove. The three types are List (ordered, allows duplicates), Set (unique elements) and Map (key-value pairs).$ss$, $ss$Graded by keywords; an answer that does not reach the threshold goes to manual review.$ss$, $ss$medium$ss$, null, null, $ss$[{"check": "Array.*(fixed|size)", "weight": 25, "label": "the array size is fixed"}, {"check": "(immutable|read-only)", "weight": 20, "label": "immutable"}, {"check": "mutable", "weight": 20, "label": "mutable"}, {"check": "(List|listOf)", "weight": 12, "label": "List"}, {"check": "(Set|setOf)", "weight": 12, "label": "Set"}, {"check": "(Map|mapOf)", "weight": 11, "label": "Map"}]$ss$::jsonb)
)
update quiz_questions qq
set question = v.question,
    options = v.options,
    answer = v.answer,
    explanation = v.explanation,
    difficulty = v.difficulty,
    code_snippet = v.code_snippet,
    language = v.language,
    rubric = v.rubric
from v, quizzes q, grade_subjects s
where qq.quiz_id = q.id
  and q.subject_id = s.id
  and s.name ilike '%kotlin%'
  and q.title like 'Kotlin — L' || v.lesson_no || ':%'
  and qq.sort_order = v.ord;
