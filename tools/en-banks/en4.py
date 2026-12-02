import json
P="/tmp/web-bank-en.json"
rows=json.load(open(P,encoding="utf-8"))
def setq(i,q=None,o=None,a=None,e=None,r=None):
    x=rows[i]
    if q is not None: x["question"]=q
    if o is not None: x["options"]=o
    if a is not None: x["answer"]=a
    if e is not None: x["explanation"]=e
    if r is not None: x["rubric"]=r
def R(c,w,l,n=False):
    d={"check":c,"weight":w,"label":l}
    if n: d["negate"]=True
    return d
TF=["True","False"]

setq(112,"Where does PHP code run?",
 ["On the server, and the result goes back to the browser as plain HTML","In the browser on the user's machine",
  "In a CSS file","In the database only"],
 "On the server, and the result goes back to the browser as plain HTML",
 "PHP is a server-side scripting language: the code runs on the server and is stripped from the page, and the browser receives HTML only.")
setq(113,"What extension do PHP files use?",
 [".php",".html",".ph",".phtml only"],".php",
 "PHP files use .php and can contain HTML, CSS, JavaScript and PHP code.")
setq(114,"How do you open and close PHP code inside an HTML page?",
 ["<?php and ?>","<script> and </script>","<php> and </php>","{{ and }}"],
 "<?php and ?>",
 "The <?php and ?> instructions take you in and out of PHP mode inside the page.")
setq(115,"What must every PHP statement end with?",
 ["A semicolon ;","A dot .","A brace {","Nothing"],"A semicolon ;","PHP statements end with a semicolon.")
setq(116,"What is the concatenation operator for strings in PHP?",
 ["The dot .","The + sign","The & sign","The comma ,"],"The dot .",
 "The lecture states the concatenation operator (.) joins two strings together.")
setq(117,"What does WAMP stand for?",
 ["Windows, Apache, MySQL, PHP","Web, Apache, MySQL, Python","Windows, Apache, Mongo, PHP",
  "Web App Management Platform"],
 "Windows, Apache, MySQL, PHP",
 "WAMP is Windows + Apache + MySQL + PHP, so one install gives you the server, the database and the interpreter.")
setq(118,"Variable names in PHP are case sensitive.",
 TF,"True","$color, $COLOR and $coLOR are three different variables.")
setq(119,"Keywords and function names in PHP are case sensitive.",
 TF,"False","Keywords and function names are not case sensitive: ECHO, echo and EcHo all work. Only variables are case sensitive.")
setq(120,"You have to declare a variable's type in PHP before assigning a value to it.",
 TF,"False","PHP sets the variable's type automatically from the value, so no prior declaration is needed.")
setq(121,"This code should print Hello world! What a nice day! but it does not run. Fix the mistakes (variables, operator and semicolon).",
 None,
 '<?php\n$txt1 = "Hello world!";\n$txt2 = "What a nice day!";\necho $txt1 . " " . $txt2;\n?>',
 "Every variable starts with $, strings are joined with the dot not +, and every statement ends with a semicolon.",
 [R(r"\$txt1\s*=",25,"$ before the variable name"),
  R(r"\$txt2\s*=",20,"$txt2 declared correctly"),
  R(r"echo\s+\$txt1\s*\.",35,"uses . to concatenate"),
  R(r";",20,"semicolon at the end of the statement")])
setq(122,'Write PHP code that defines two variables, $txt1 = "Hello world!" and $txt2 = "What a nice day!", and prints them joined with a space using echo.',
 None,
 '<?php\n$txt1 = "Hello world!";\n$txt2 = "What a nice day!";\necho $txt1 . " " . $txt2;\n?>',
 "Joining is done with the dot, and the space between them is written as a quoted string.",
 [R(r"<\?php",15,"PHP opening tag"),
  R(r'\$txt1\s*=\s*["\']Hello world!',25,"$txt1 with the required value"),
  R(r'\$txt2\s*=\s*["\']What a nice day!',25,"$txt2 with the required value"),
  R(r'echo\s+\$txt1\s*\.\s*["\']\s*["\']\s*\.',35,"joined with a space between them")])
setq(123,"Explain how PHP code works from the moment the user opens the page until the result appears in the browser.",
 None,
 "The user requests the page from the server, and the server runs the PHP code between <?php and ?> and produces HTML. That HTML is what is sent back to the browser. The PHP code itself never reaches the browser, because it is executed and removed on the server.",
 "Graded by keywords; an answer that does not reach the threshold goes to manual review.",
 [R(r"(server|السيرفر)",30,"execution happens on the server"),
  R(r"(HTML|result)",30,"the result is HTML sent to the browser"),
  R(r"(stripped|not visible|hidden|الكود)",20,"the code is not sent to the browser"),
  R(r"(Apache|MySQL|parser|interpreter)",20,"the pieces that run it")])
setq(124,"What is the difference between == and === in PHP?",
 ["== compares the value only, and === compares both value and type",
  "== compares the type only","There is no difference","=== compares the value only"],
 "== compares the value only, and === compares both value and type",
 'The lecture example: $x = 100 and $y = "100", so $x == $y is true but $x === $y is false because the types differ.')
setq(125,"What does the <=> (spaceship) operator return?",
 ["An integer: less than zero, zero, or greater than zero depending on the comparison",
  "Only true or false","A string","An array"],
 "An integer: less than zero, zero, or greater than zero depending on the comparison",
 "It returns -1 when $x is smaller, 0 when they are equal, and +1 when $x is greater.")
setq(126,"Which logical operator returns true when only one of the two conditions is true, not both?",
 ["xor","and","or","!"],"xor","xor is true when one of them is true but not both.")
setq(127,"When do you use switch?",
 ["When you want to run one block out of several possibilities","When you want to repeat code a number of times",
  "When you declare a variable","When you link a CSS file"],
 "When you want to run one block out of several possibilities",
 "A switch statement selects one of many blocks of code to execute.")
setq(128,"Which one is NOT a conditional statement in PHP?",
 ["for","if","if...else","switch"],"for",
 "The conditionals are if, if...else, if...elseif...else and switch; for is a loop.")
setq(129,"and and && in PHP both mean AND.",
 TF,"True","Same logic: true when both conditions are true. or and || work the same way.")
setq(130,'!= and <> both mean "not equal" in PHP.',
 TF,"True","The lecture table lists both as Not equal.")
setq(131,"if...elseif...else is used when you have more than two conditions.",
 TF,"True","The lecture says it executes different code for more than two conditions.")
setq(132,'This code should print Have a good day! when the hour is below 20, and Have a good night! otherwise, but it does not work. Fix it.',
 None,
 '<?php\n$t = date("H");\nif ($t < 20) {\n  echo "Have a good day!";\n} else {\n  echo "Have a good night!";\n}\n?>',
 "The if condition must be in parentheses, each block needs braces, and every statement ends with a semicolon.",
 [R(r"if\s*\(\s*\$t\s*<",35,"the condition is in parentheses"),
  R(r"\}\s*else\s*\{",30,"else has its own braced block"),
  R(r'echo\s+["\']Have a good night!',20,"the else message"),
  R(r";\s*\}",15,"statements are closed properly")])
setq(133,'Write PHP code that takes a number in $num and prints "even" when it is even and "odd" when it is odd.',
 None,
 '<?php\n$num = 7;\nif (($num % 2) == 0) {\n  echo "even";\n} else {\n  echo "odd";\n}\n?>',
 "A number is even when the remainder of dividing it by 2 is zero, otherwise it is odd.",
 [R(r"\$num\s*=",15,"the $num variable"),
  R(r"%\s*2",30,"tests the remainder with % 2"),
  R(r"if\s*\(",20,"uses if"),
  R(r"else",15,"uses else"),
  R(r'echo\s+["\']?(even|odd)',20,"prints even/odd")])
setq(134,"Explain the difference between == and === with an example, and compare if...elseif...else with switch and when to pick each.",
 None,
 "== compares the value only, so 100 == \"100\" is true, while === compares value and type, so 100 === \"100\" is false. Use if...elseif...else when the conditions are different expressions or ranges, and switch when you are matching one variable against a list of fixed values, because switch is clearer and easier to read.",
 "Graded by keywords; an answer that does not reach the threshold goes to manual review.",
 [R(r"==.*(value)",25,"== compares the value"),
  R(r"===.*(type)",30,"=== compares the type too"),
  R(r"(elseif|if\.\.\.else)",20,"if...elseif...else"),
  R(r"switch",25,"switch for several possibilities")])
setq(135,"From PHP 5 onwards, how does PHP talk to MySQL?",
 ["MySQLi or PDO","mysql_connect only","ODBC only","JavaScript"],"MySQLi or PDO",
 "The lecture mentions the MySQLi extension and PDO (PHP Data Objects), and uses MySQLi.")
setq(136,"What does the i in MySQLi stand for?",
 ["improved","internal","interactive","index"],"improved","MySQLi is MySQL improved.")
setq(137,"When you create a new database with MySQLi, how many arguments do you pass to the mysqli object?",
 ["Three: servername, username and password","Four, including dbname","Five","Only one"],
 "Three: servername, username and password",
 "Creating a database has no dbname yet; the four arguments are used once the database exists.")
setq(138,"What does AUTO_INCREMENT do?",
 ["It raises the column value by 1 automatically for every new record","It blocks empty values",
  "It keeps the value positive only","It makes a backup"],
 "It raises the column value by 1 automatically for every new record",
 "MySQL automatically increases the value by 1 each time a new record is added.")
setq(139,"What does PRIMARY KEY do?",
 ["It identifies the records in the table uniquely","It stores long text","It indexes images","It locks the table"],
 "It identifies the records in the table uniquely",
 "Every table needs a primary key column that is unique per record, usually an id with AUTO_INCREMENT.")
setq(140,"What does NOT NULL mean in a column definition?",
 ["Every row must have a value for the column and it cannot be null","The value must be a number",
  "The value must be positive","The value increases automatically"],
 "Every row must have a value for the column and it cannot be null",
 "NOT NULL blocks empty values in the column.")
setq(141,"What does UNSIGNED mean?",
 ["It allows positive numbers and zero only","It allows negative numbers","It makes the value text",
  "It prevents duplicates"],
 "It allows positive numbers and zero only",
 "UNSIGNED applies to numeric types and limits the values to positive numbers and zero.")
setq(142,"The MySQL connection closes automatically when the script ends.",
 TF,"True","If you want to close it before the script ends you call $conn->close().")
setq(143,"After new mysqli you check that the connection worked with $conn->connect_error and stop with die when there is an error.",
 TF,"True","That is the pattern the lecture uses: if ($conn->connect_error) { die(\"Connection failed: \" . $conn->connect_error); }")
setq(144,"To run a SQL statement from PHP you use $conn->query($sql).",
 TF,"True","query() runs the statement and returns a result; it is compared with TRUE for commands such as CREATE DATABASE.")
setq(145,"This code should connect to the myDB database and check the connection, but it never detects a failed connection. Fix it.",
 None,
 '$conn = new mysqli($servername, $username, $password, $dbname);\nif ($conn->connect_error) {\n  die("Connection failed: " . $conn->connect_error);\n}',
 "connect_error is a property holding the error text (empty when the connection worked), and you test it with if, not with an assignment.",
 [R(r"new\s+mysqli\s*\(",25,"new mysqli"),
  R(r"->\s*connect_error",40,"checks connect_error"),
  R(r"die\s*\(|exit\s*\(",20,"stops execution on error"),
  R(r"connect_errno\s*=\s*0",15,"no assignment instead of a comparison",True)])
setq(146,"Write PHP that connects to a MySQL server (servername/username/password/dbname), checks the connection, runs a CREATE TABLE statement for a table called MyGuests, and closes the connection.",
 None,
 '$conn = new mysqli($servername, $username, $password, $dbname);\nif ($conn->connect_error) {\n  die("Connection failed: " . $conn->connect_error);\n}\n$sql = "CREATE TABLE MyGuests (id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY, name VARCHAR(30) NOT NULL)";\nif ($conn->query($sql) === TRUE) {\n  echo "Table created";\n}\n$conn->close();',
 "The order is: connect, check, run the statement, handle the result, close.",
 [R(r"new\s+mysqli\s*\(",20,"creates the connection"),
  R(r"connect_error",15,"checks the connection"),
  R(r"CREATE\s+TABLE",20,"a CREATE TABLE statement"),
  R(r"->\s*query\s*\(",20,"runs the statement"),
  R(r"->\s*close\s*\(",15,"closes the connection"),
  R(r"(AUTO_INCREMENT|PRIMARY KEY)",10,"primary key column attributes")])
setq(147,"Describe step by step how to reach a MySQL database from PHP with MySQLi and fetch one row from a table, naming the functions you use.",
 None,
 "1) Open a connection with new mysqli($servername, $username, $password, $dbname). 2) Check $conn->connect_error and stop with die if it is set. 3) Build the SELECT statement and run it with $conn->query($sql). 4) Fetch one row with $result->fetch_assoc(). 5) Close the connection with $conn->close().",
 "Graded by keywords; an answer that does not reach the threshold goes to manual review.",
 [R(r"new\s+mysqli\s*\(",25,"creates the connection"),
  R(r"connect_error",15,"checks the error"),
  R(r"->\s*query\s*\(",25,"runs the statement"),
  R(r"fetch_assoc",25,"fetches the row"),
  R(r"close\s*\(",10,"closes the connection")])
json.dump(rows,open(P,"w",encoding="utf-8"),ensure_ascii=False,indent=1)
print("patched 112..147")
