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

setq(76,"What is CGI according to the lecture?",
 ["A way to pass data safely from the client (browser) to the server","A programming language like PHP",
  "A kind of HTML tag","A way to style a form with CSS"],
 "A way to pass data safely from the client (browser) to the server",
 "CGI stands for Common Gateway Interface and is used to pass form data to the server safely.")
setq(77,"How do you read the value the user typed into a text box named inputbox?",
 ["form.inputbox.value","form.inputbox.innerHTML","form.inputbox.text","document.inputbox.value"],
 "form.inputbox.value",
 "A field's value is read from its value property, reached through the field name inside the form.")
setq(78,'In onClick="testResults(this.form)", what is passed to the function?',
 ["The form object itself, so the function can reach its elements","The value of the field",
  "The name of the field","The button itself"],
 "The form object itself, so the function can reach its elements",
 "this.form passes the whole form; this alone passes the element, and this.propertyName passes one property for reading.")
setq(79,"When should you pass this.propertyName to a function?",
 ["When the function only needs to read the property, not change it","When it needs to write into the same field",
  "When it needs to reach every element of the form","When it needs to submit the form"],
 "When the function only needs to read the property, not change it",
 "Read only: this.propertyName. Write: this (the whole element). Many elements: this.form.")
setq(80,"What are radio buttons used for in a form?",
 ["Choosing exactly one option from a group","Choosing or clearing an independent option",
  "Typing a line of text","Submitting the form"],
 "Choosing exactly one option from a group",
 "radio is one choice out of a group, checkbox is an independent choice that can be ticked or unticked, and a text box is for typing.")
setq(81,"The value property of a text field can be read and also written.",
 TF,"True","The lecture states it is both readable and writable, so you can read what was typed and write a value into it.")
setq(82,"JavaScript can validate form data before it is sent to the server.",
 TF,"True","The lecture says JavaScript covers basic requirements such as input validation before submission.")
setq(83,"You do not need to give a name to the form or to its elements to reach them from JavaScript.",
 TF,"False","The lecture stresses naming the form and every element inside it, because the names are what make them reachable.")
setq(84,'This code should read the name the user typed and print it into <p id="out">, but the output stays empty. Fix the bug.',
 None,
 'function greet() {\n  var n = document.getElementById("name").value;\n  document.getElementById("out").textContent = "Hello " + n;\n}',
 "What the user types into an input is read from value, not innerHTML; innerHTML belongs to the element's own content.",
 [R(r'getElementById\s*\(\s*["\']name["\']\s*\)\.value',50,"reads the input's value"),
  R(r'getElementById\s*\(\s*["\']out["\']\s*\)\.(textContent|innerHTML|innerText)',30,"writes the result into out"),
  R(r'getElementById\s*\(\s*["\']name["\']\s*\)\.innerHTML',20,"does not use innerHTML on an input",True)])
setq(85,"Write a JavaScript function called shout that takes the form, reads the value of the field inputbox, converts it to upper case, and writes it back into the same field. Wire it to a button with onClick that passes this.form.",
 None,
 'function shout(form) {\n  form.inputbox.value = form.inputbox.value.toUpperCase();\n}\n// <input type="button" value="Shout" onClick="shout(this.form)">',
 "value is readable and writable, so you can read it, change it and put it back in the same place.",
 [R(r"function\s+shout\s*\(\s*form\s*\)",20,"the function takes the form"),
  R(r"form\.inputbox\.value",30,"reads the value from the field"),
  R(r"toUpperCase\s*\(",25,"converts to upper case"),
  R(r"form\.inputbox\.value\s*=",15,"writes back into the same field"),
  R(r"this\.form",10,"the button passes this.form")])
setq(86,"Explain how to connect JavaScript to an HTML form: how to read a field value, how to write into it, and when to pass this, this.form and this.propertyName.",
 None,
 "The form and its elements need names so JavaScript can reach them, and the connection is made with an event handler such as onClick or onSubmit. A field value is read and written through the value property. Pass this when the function needs the element itself to change it, this.form when it needs every element of the form, and this.propertyName when it only needs to read one property.",
 "Graded by keywords; an answer that does not reach the threshold goes to manual review.",
 [R(r"name",20,"why the name matters"),
  R(r"(onClick|onSubmit|event\s+handler)",20,"connecting an event"),
  R(r"\.value",25,"reading and writing with value"),
  R(r"this\.form",20,"this.form to reach all elements"),
  R(r"this\.\w+|this\b",15,"this or this.propertyName")])
setq(87,"What is the DOM?",
 ["A representation of the page as a tree of objects, and an interface you can use to change its content, structure and style",
  "A new programming language","An external CSS file","A kind of server"],
 "A representation of the page as a tree of objects, and an interface you can use to change its content, structure and style",
 "The browser builds a DOM for the page when it loads; it is a language-independent interface that allows access and change.")
setq(88,"What is the difference between a method and a property in the DOM?",
 ["A property is a value you read or set, and a method is an action you perform",
  "A method is a value and a property is an action","There is no difference","A property is only for style"],
 "A property is a value you read or set, and a method is an action you perform",
 "For example getElementById is a method and innerHTML is a property.")
setq(89,"If the element does not exist, what does document.getElementById return?",
 ["null","undefined","An empty string","A page error"],"null",
 "If the element is found it returns the element object, and if not it returns null.")
setq(90,"Which method returns every element that shares the same class?",
 ["document.getElementsByClassName(name)","document.getElementById(name)",
  "document.getElementsByTagName(name)","document.querySelectorId(name)"],
 "document.getElementsByClassName(name)",
 "id uses getElementById, tag uses getElementsByTagName, and class uses getElementsByClassName.")
setq(91,"How do you change an element's style from JavaScript?",
 ["element.style.property = new style","element.css = new style","element.innerHTML = style","document.style(element)"],
 "element.style.property = new style",
 "Style is changed through the element's style object.")
setq(92,"What are the two steps needed to add a new element to the page?",
 ["document.createElement then appendChild","document.newElement then addChild",
  "document.write then close","getElementById then innerHTML"],
 "document.createElement then appendChild",
 "You create the element with createElement, then attach it to the tree with appendChild (or replaceChild to swap it for an existing one).")
setq(93,"The document object owns every other object on the page, and any access to an element starts from it.",
 TF,"True","The lecture states: document is the owner of all other objects.")
setq(94,"innerHTML is a method, not a property.",
 TF,"False","innerHTML is a property (you read or replace an element's content); getElementById is a method.")
setq(95,'document.getElementsByTagName("p") returns every <p> element on the page.',
 TF,"True","It returns the collection of elements with that tag name.")
setq(96,'This code should take the text of the paragraph with id intro and put it into the element demo, but it throws an error. Fix it.',
 None,
 'var myElement = document.getElementById("intro");\ndocument.getElementById("demo").innerHTML = "The text is " + myElement.innerHTML;',
 "DOM function names are case sensitive: getElementById, not getElementByID.",
 [R(r'document\.getElementById\s*\(\s*["\']intro["\']\s*\)',50,"getElementById in the right casing"),
  R(r'getElementById\s*\(\s*["\']demo["\']\s*\)',30,"writes into the demo element"),
  R(r"myElement\.(innerHTML|textContent)",20,"reads the element content")])
setq(97,'Write JavaScript that creates a new <li> element with the text "New item" and adds it to the end of the <ul> whose id is list.',
 None,
 'var li = document.createElement("li");\nli.textContent = "New item";\ndocument.getElementById("list").appendChild(li);',
 "createElement builds the element in memory, and appendChild is what attaches it to the page.",
 [R(r'createElement\s*\(\s*["\']li["\']\s*\)',35,"creates an li element"),
  R(r"(textContent|innerHTML|innerText)\s*=",30,"sets the required text"),
  R(r'getElementById\s*\(\s*["\']list["\']\s*\)',20,"reaches the ul"),
  R(r"appendChild\s*\(",15,"adds it with appendChild")])
setq(98,"Explain how to reach an element on the page from JavaScript and change its content, and name three different ways to reach elements.",
 None,
 "Access always starts from the document object. You can reach an element by id with document.getElementById, by tag name with document.getElementsByTagName, or by class with document.getElementsByClassName. Once you have the element you change its content with innerHTML or textContent, and you can create and attach new elements with createElement and appendChild.",
 "Graded by keywords; an answer that does not reach the threshold goes to manual review.",
 [R(r"document\.getElementById",25,"access by id"),
  R(r"getElementsByTagName",20,"access by tag"),
  R(r"getElementsByClassName",20,"access by class"),
  R(r"innerHTML",20,"changing content with innerHTML"),
  R(r"(createElement|appendChild|setAttribute)",15,"creating or adding elements")])
setq(99,"What is the correct form of addEventListener?",
 ["element.addEventListener(event, function);","element.addEventListener(function, event);",
  "element.on(event, function);","document.addEvent(event);"],
 "element.addEventListener(event, function);",
 "The order is: the element, then the event type without the on prefix, then the function to run.")
setq(100,"When you use addEventListener, how do you write the event name?",
 ['"click" without the on prefix','"onclick"','"on-click"','"clickEvent"'],
 '"click" without the on prefix',
 "The lecture says do not use the on prefix: write click, not onclick.")
setq(101,"How do you remove an event listener that was added with addEventListener?",
 ["With removeEventListener","With deleteEventListener","With clearEventListener","It cannot be removed"],
 "With removeEventListener","removeEventListener removes the listener that was added.")
setq(102,"What does window.setInterval(function, milliseconds) do?",
 ["It repeats the function every fixed period of time given in milliseconds",
  "It runs the function once after the period","It stops the function","It reloads the page"],
 "It repeats the function every fixed period of time given in milliseconds",
 "setInterval repeats every period; in milliseconds, 1000 ms equals one second.")
setq(103,"How many milliseconds are in one second?",
 ["1000","100","60","10"],"1000","The lecture states there are 1000 milliseconds in one second.")
setq(104,"addEventListener adds a new listener without cancelling the ones already attached.",
 TF,"True","That is the main difference from onclick, where a new assignment replaces the previous one.")
setq(105,"You can add more than one listener for the same event type on the same element (click twice, for example).",
 TF,"True","The lecture says you can add many event handlers of the same type to one element.")
setq(106,"addEventListener only works on HTML elements, not on other DOM objects such as window.",
 TF,"False","The lecture says you can add listeners to any DOM object, not just HTML elements, such as window.")
setq(107,"The button should do two things when clicked: alert Hello then alert Second, but only one alert shows. Fix the code.",
 None,
 'var btn = document.getElementById("myBtn");\nbtn.addEventListener("click", function () { alert("Hello"); });\nbtn.addEventListener("click", function () { alert("Second"); });',
 "onclick is a single property, so the second assignment replaces the first; addEventListener adds without replacing.",
 [R(r'addEventListener\s*\(\s*["\']click["\']',60,"uses addEventListener with click"),
  R(r"onclick\s*=",25,"no onclick assignment is left",True),
  R(r"alert\s*\(",15,"both alerts are there")])
setq(108,'Write code that attaches a click event to the button with id="myBtn" so that an alert shows "Hello World!".',
 None,
 'document.getElementById("myBtn").addEventListener("click", function () {\n  alert("Hello World!");\n});',
 "The event name is click without on, and the function can be anonymous inside the call.",
 [R(r'getElementById\s*\(\s*["\']myBtn["\']\s*\)',30,"reaches the button"),
  R(r'addEventListener\s*\(\s*["\']click["\']',40,"addEventListener with click"),
  R(r'alert\s*\(\s*["\']Hello World!?["\']\s*\)',30,"alerts the required text")])
setq(109,"Write code that runs a function called myTimer every second using setInterval, and stores the returned id in a variable myVar.",
 None,
 "var myVar = setInterval(myTimer, 1000);",
 "setInterval(function, milliseconds) returns an id you can later use to stop it with clearInterval.",
 [R(r"setInterval\s*\(",45,"uses setInterval"),
  R(r"myTimer",30,"the myTimer function"),
  R(r"1000",25,"every 1000 milliseconds (one second)")])
setq(110,"Explain the difference between addEventListener and onclick when attaching an event to a button, and why addEventListener is better if you want more than one handler on the same event.",
 None,
 "addEventListener(event, function) attaches a listener without cancelling the one already there, so you can attach several functions to the same event. Assigning onclick replaces whatever was attached before, so only the last handler runs. addEventListener also lets you remove a specific handler later with removeEventListener.",
 "Graded by keywords; an answer that does not reach the threshold goes to manual review.",
 [R(r"addEventListener\s*\(",30,"the addEventListener form"),
  R(r"(more than one|several|multiple|many)",30,"more than one handler on the same event"),
  R(r"(replace|overwrit|cancel)",25,"onclick replaces the previous handler"),
  R(r"removeEventListener",15,"extra point: removal or separation")])
setq(111,"What does PHP stand for?",
 ["PHP: Hypertext Preprocessor","Personal Home Page","Preprocessed HTML Pages","Public Hosting Platform"],
 "PHP: Hypertext Preprocessor","That is the official name given in the lecture.")
json.dump(rows,open(P,"w",encoding="utf-8"),ensure_ascii=False,indent=1)
print("patched 76..111")
