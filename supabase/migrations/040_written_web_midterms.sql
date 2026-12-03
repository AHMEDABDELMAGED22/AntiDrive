-- 040: two more Advanced Web midterm papers (2023-24, 2024-25) with the official model answers.
-- Additive only: inserts into written_* tables from migration 037.
begin;
insert into public.written_papers (id, subject_id, label, kind, academic_year, exam_date, marks_total, duration, source_url, source_note, sort_order) values ('fcd7e39e-3562-5795-834a-e2962dfc0187'::uuid, 'ac0996d3-069e-43b3-a0a5-2be4315a0980'::uuid, $q$Midterm 2023-2024$q$, $q$midterm$q$, $q$2023-2024$q$, $q$21 November 2023$q$, 10, $q$1 hour$q$, null, $q$ورقة الامتحان الرسمية بإجابتها النموذجية (ملف IT351 Midterm Nov 2023.pdf).$q$, 8) on conflict (id) do nothing;
insert into public.written_papers (id, subject_id, label, kind, academic_year, exam_date, marks_total, duration, source_url, source_note, sort_order) values ('caf74c19-5808-523f-a456-4b4e97277ea1'::uuid, 'ac0996d3-069e-43b3-a0a5-2be4315a0980'::uuid, $q$Midterm 2024-2025$q$, $q$midterm$q$, $q$2024-2025$q$, $q$12 November 2024$q$, 10, $q$1 hour$q$, null, $q$ورقة الامتحان الرسمية بإجابتها النموذجية (ملف IT35 24-Midterm Exam Ans..pdf).$q$, 9) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('8a3e2bd7-1989-5af4-8149-c13b59b0a66f'::uuid, 'fcd7e39e-3562-5795-834a-e2962dfc0187'::uuid, '530363be-7720-409f-979a-2bb88b2bf7fa'::uuid, $q$I.1.a$q$, $q$Add CSS style rules that: position the <div> element with class "div1" 50px from the left, relative to its normal position, and position the <div> with class "div2" 80px from the top and 0px from the right, relative to the first <div> element which encloses it.$q$, $q$<div class="div1">This div element has position: relative;
  <div class="div2">This div element has position: absolute;</div>
</div>$q$, 0.5, $q$div.div1 {
  position: relative;
  left: 50px;
}
div.div2 {
  position: absolute;
  top: 80px;
  right: 0;
}$q$, null, null, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('1707c0b6-8b8d-5fae-8ea6-9506a60c09c1'::uuid, '8a3e2bd7-1989-5af4-8149-c13b59b0a66f'::uuid, $q$div1 gets position: relative with left: 50px$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('cb583a02-4a88-56f0-a6d9-b79bec2ab166'::uuid, '8a3e2bd7-1989-5af4-8149-c13b59b0a66f'::uuid, $q$div2 gets position: absolute (so it is placed relative to the positioned parent div1)$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('757df372-eefb-55c3-bf14-01ded7dd4a44'::uuid, '8a3e2bd7-1989-5af4-8149-c13b59b0a66f'::uuid, $q$div2 gets top: 80px and right: 0$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('9d0724e3-1c68-531d-86ae-70c23cd374e4'::uuid, 'fcd7e39e-3562-5795-834a-e2962dfc0187'::uuid, '530363be-7720-409f-979a-2bb88b2bf7fa'::uuid, $q$I.1.b$q$, $q$Set the background color for the <p> element that comes immediately after a <div> element to yellow.$q$, null, 0.5, $q$div + p {
  background-color: yellow;
}$q$, null, null, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('6013041d-be53-553e-9b10-238d4c537539'::uuid, '9d0724e3-1c68-531d-86ae-70c23cd374e4'::uuid, $q$Uses the adjacent sibling selector (div + p)$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('8cb074a6-f02e-594a-8443-2beb96e4cca1'::uuid, '9d0724e3-1c68-531d-86ae-70c23cd374e4'::uuid, $q$background-color: yellow$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('00dbd53f-e0a9-5634-99b2-43792a7b61cd'::uuid, 'fcd7e39e-3562-5795-834a-e2962dfc0187'::uuid, '530363be-7720-409f-979a-2bb88b2bf7fa'::uuid, $q$I.1.c$q$, $q$Change the text color of the <a> element with the class "highlight" to "lightblue" when a user hovers over it.$q$, null, 0.5, $q$a.highlight:hover {
  color: lightblue;
}$q$, null, null, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('8452c7a4-14f1-5952-b8ac-511a97dc7c70'::uuid, '00dbd53f-e0a9-5634-99b2-43792a7b61cd'::uuid, $q$Selector a.highlight with the :hover pseudo-class$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('7471a5b6-d571-5174-a60c-9196708740f9'::uuid, '00dbd53f-e0a9-5634-99b2-43792a7b61cd'::uuid, $q$color: lightblue$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('43ce65e6-a23b-5fa1-89e0-b6361a975e5f'::uuid, 'fcd7e39e-3562-5795-834a-e2962dfc0187'::uuid, 'ef2c50cf-c9b5-4512-81ee-c3fa40e02bc3'::uuid, $q$I.1.d$q$, $q$Import the CSS style sheet myStyle.css into an HTML document.$q$, null, 0.5, $q$<head>
  ...
  <style type="text/css">
    @import url("myStyle.css");
    ...
  </style>
</head>$q$, null, null, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('5127825c-82f9-5f39-8dce-4f3d6482128a'::uuid, '43ce65e6-a23b-5fa1-89e0-b6361a975e5f'::uuid, $q$Uses @import url("myStyle.css")$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('f0e69661-fc6d-5aa6-8dbd-4054c7e34418'::uuid, '43ce65e6-a23b-5fa1-89e0-b6361a975e5f'::uuid, $q$Placed inside a <style> element in <head>$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('6572dfe3-ab39-5fb0-829b-88491ceacc92'::uuid, 'fcd7e39e-3562-5795-834a-e2962dfc0187'::uuid, '530363be-7720-409f-979a-2bb88b2bf7fa'::uuid, $q$I.1.e$q$, $q$Divide the text in the <div> element with class "newspaper" into 3 columns with a 50 pixels gap between the columns, and make the h2 element inside this <div> span across all the columns.$q$, null, 0.5, $q$.newspaper {
  column-count: 3;
  column-gap: 50px;
}
h2 {
  column-span: all;
}$q$, null, null, 5) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('d6ca5a78-c323-50e0-961c-71af3ada53e8'::uuid, '6572dfe3-ab39-5fb0-829b-88491ceacc92'::uuid, $q$column-count: 3$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('a55f44f7-6a85-5364-b7d3-904f089decb2'::uuid, '6572dfe3-ab39-5fb0-829b-88491ceacc92'::uuid, $q$column-gap: 50px$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('3ce60cce-dcfb-5519-82d3-2bd378872dde'::uuid, '6572dfe3-ab39-5fb0-829b-88491ceacc92'::uuid, $q$column-span: all on the h2$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('3b09bfc6-c382-5696-8526-701785627977'::uuid, 'fcd7e39e-3562-5795-834a-e2962dfc0187'::uuid, '39b13a89-7bcf-4249-83f8-4343219f0578'::uuid, $q$I.2.a$q$, $q$Using JavaScript: add code to the definition of the button below so that it changes its content to the date of the day when it is clicked.$q$, $q$<button>The time is?</button>$q$, 0.5, $q$<button onclick="this.innerHTML = Date()">The time is?</button>$q$, null, null, 6) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('683473e3-0838-5113-92e4-2cb3caa1cfdf'::uuid, '3b09bfc6-c382-5696-8526-701785627977'::uuid, $q$Uses the onclick event attribute on the button$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('3a832012-fdbf-59e9-ab4a-39383062c4c1'::uuid, '3b09bfc6-c382-5696-8526-701785627977'::uuid, $q$Sets this.innerHTML to Date()$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('46ad8000-1261-5c74-8720-8656d492d3ce'::uuid, 'fcd7e39e-3562-5795-834a-e2962dfc0187'::uuid, '23ad145a-8a47-4a94-a174-ff18f2f92e20'::uuid, $q$I.2.b$q$, $q$Write a constructor function for Employee objects that have 3 properties: name, id and salary, and a method getInfo() that returns a string containing "Name: <name>, Id: <id>, Salary: <salary>". Then create an Employee object with the values Jim, 123, 500 and display his information using getInfo() in a <p> element with id "info".$q$, null, 0.75, $q$function Employee(name, id, salary) {
  this.name = name;
  this.id = id;
  this.salary = salary;
  this.getInfo = function() {
    return "Name: " + this.name + ", Id: " + this.id + ", Salary: " + this.salary;
  };
}
var emp1 = new Employee("Jim", 123, 500);
document.getElementById("info").innerHTML = emp1.getInfo();$q$, null, null, 7) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('e0ebf287-7498-537c-b81c-9927f58b3406'::uuid, '46ad8000-1261-5c74-8720-8656d492d3ce'::uuid, $q$Constructor function with the 3 properties assigned using this$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('2a467229-e2a1-5ee7-8757-6623b80aed96'::uuid, '46ad8000-1261-5c74-8720-8656d492d3ce'::uuid, $q$getInfo() method returns the required string$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('2a499b60-386d-5298-8a78-0d9a4d6df5e8'::uuid, '46ad8000-1261-5c74-8720-8656d492d3ce'::uuid, $q$Creates the object with new Employee("Jim", 123, 500)$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('23e1cd69-a240-56a1-8641-0aadd476597f'::uuid, '46ad8000-1261-5c74-8720-8656d492d3ce'::uuid, $q$Displays the result in the <p id="info"> using innerHTML$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('ac93ed94-81b6-5c18-a8d2-8197325ba5ea'::uuid, 'fcd7e39e-3562-5795-834a-e2962dfc0187'::uuid, '23ad145a-8a47-4a94-a174-ff18f2f92e20'::uuid, $q$I.2.c$q$, $q$Write a function called myFun() which changes the text in the input box with id = "input" to upper case, and write code to execute this function when a button is clicked.$q$, null, 0.5, $q$function myFun() {
  var x = document.getElementById("input");
  x.value = x.value.toUpperCase();
}$q$, $q$<input type="text" id="input">
<button onclick="myFun()">Click</button>$q$, null, 8) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('70d83732-844d-59fb-b797-aa20c1d3d914'::uuid, 'ac93ed94-81b6-5c18-a8d2-8197325ba5ea'::uuid, $q$Gets the input element by id$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('50740f4b-2acd-58cd-ba1c-42c18223f8d8'::uuid, 'ac93ed94-81b6-5c18-a8d2-8197325ba5ea'::uuid, $q$Sets x.value to x.value.toUpperCase()$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('9a9ffe1f-866d-5ea7-a8a1-0f793330130b'::uuid, 'ac93ed94-81b6-5c18-a8d2-8197325ba5ea'::uuid, $q$Calls myFun() from the button's onclick$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('24cfbb55-91d2-5552-8eda-9706fbeac032'::uuid, 'fcd7e39e-3562-5795-834a-e2962dfc0187'::uuid, '23ad145a-8a47-4a94-a174-ff18f2f92e20'::uuid, $q$I.2.d$q$, $q$Create an array called students that contains the elements "Tom", "Fred", "Jim", and "Sam", then sort it and display its elements as an ordered list in the <p> element with id = "para".$q$, null, 0.75, $q$<p id="para"></p>
<script>
var students, text, i, len;
students = ["Tom", "Fred", "Jim", "Sam"];
len = students.length;
students.sort();
text = "<ol>";
for (i = 0; i < len; i++) {
  text += "<li>" + students[i] + "</li>";
}
text += "</ol>";
document.getElementById("para").innerHTML = text;
</script>$q$, null, null, 9) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('3eefa2af-d331-57ce-8ad7-b6186778b9d6'::uuid, '24cfbb55-91d2-5552-8eda-9706fbeac032'::uuid, $q$Array of the 4 names$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('2e6f3f23-2f98-51ae-a31b-30ea71f9c08d'::uuid, '24cfbb55-91d2-5552-8eda-9706fbeac032'::uuid, $q$students.sort()$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('5e7a91de-3a9c-5a1c-86d9-3230b565a74a'::uuid, '24cfbb55-91d2-5552-8eda-9706fbeac032'::uuid, $q$Builds <ol> with an <li> for each element in a loop$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('a6d5125e-cc95-5c72-872d-eaf7fe186121'::uuid, '24cfbb55-91d2-5552-8eda-9706fbeac032'::uuid, $q$Writes the list into <p id="para"> with innerHTML$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('c4d04d43-f0ff-57a3-b0f2-623b6f988280'::uuid, 'fcd7e39e-3562-5795-834a-e2962dfc0187'::uuid, '59f66723-4500-4289-af08-c8f7c24f4e90'::uuid, $q$II.1$q$, $q$Make a simple web page that contains a <p> element with id = "para" containing the word "Hello", an input text box, and a button. Add a JavaScript function so that when the user types a word or phrase into the input box and presses the button, the old word in <p> is replaced with the word or phrase entered.$q$, null, 2.5, $q$<html>
<head>
<title>change Text</title>
<script>
function changeText() {
  document.getElementById("para").innerHTML =
    document.getElementById("input").value;
}
</script>
</head>
<body>
<p id="para">Hello</p>
<input type="text" id="input"><p>
<button onClick="changeText()">Click</button>
</body>
</html>$q$, null, null, 10) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('b223a9e1-4c6d-542f-99b8-6d1f015d5a5c'::uuid, 'c4d04d43-f0ff-57a3-b0f2-623b6f988280'::uuid, $q$Page has <p id="para">Hello</p>, a text input with an id, and a button$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('32fb6d15-f5c6-585e-bae9-747d48727d3c'::uuid, 'c4d04d43-f0ff-57a3-b0f2-623b6f988280'::uuid, $q$JavaScript function reads the input's value$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('8a7bbb42-a7b9-5aa2-ab98-3d26e4f80047'::uuid, 'c4d04d43-f0ff-57a3-b0f2-623b6f988280'::uuid, $q$Function writes that value into the <p> (innerHTML)$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('6ec9600c-afc8-58ce-89c1-7991d78f8e17'::uuid, 'c4d04d43-f0ff-57a3-b0f2-623b6f988280'::uuid, $q$Button calls the function with onClick$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('0e0d0f8e-3577-5c3d-a109-a7065416891a'::uuid, 'fcd7e39e-3562-5795-834a-e2962dfc0187'::uuid, '59f66723-4500-4289-af08-c8f7c24f4e90'::uuid, $q$II.2$q$, $q$Consider the HTML code below that defines three check boxes and a button. Write a JavaScript function named register which, when one or more courses are selected and the button is clicked, displays "You Registered:" in the paragraph para followed by the selected courses; otherwise it displays "You registered no courses". Then show how to call this function with the onClick event.$q$, $q$<body>
<form name="testform">
<input type="checkbox" name="check" value="IT301">IT301<br>
<input type="checkbox" name="check" value="IT302">IT302<br>
<input type="checkbox" name="check" value="IT303">IT303<br>
<input type="button" name="button" Value="Click" onClick="…">
<p id="para"></p>
</form>
</body>$q$, 2.5, $q$function register(form) {
  var selectedCourses = "";
  for (Count = 0; Count < form.check.length; Count++) {
    if (form.check[Count].checked) {
      selectedCourses += form.check[Count].value + "<br>";
    }
  }
  if (selectedCourses != "")
    document.getElementById("para").innerHTML = "You Registered:<br>" + selectedCourses;
  else
    document.getElementById("para").innerHTML = "You registered no courses";
}$q$, $q$<input type="button" name="button" Value="Click" onClick="register(this.form)">$q$, null, 11) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('1eacbb33-92c1-53b5-91e2-f81a494dd066'::uuid, '0e0d0f8e-3577-5c3d-a109-a7065416891a'::uuid, $q$Loops over the check boxes (form.check)$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('cc06be41-6352-5add-b7e6-4e156aa004c9'::uuid, '0e0d0f8e-3577-5c3d-a109-a7065416891a'::uuid, $q$Tests .checked and collects each selected value$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('67f74ea9-d6f9-5de2-8ad0-32783e23c1f0'::uuid, '0e0d0f8e-3577-5c3d-a109-a7065416891a'::uuid, $q$If any selected: prints "You Registered:" followed by the courses$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('60abb814-c17e-5103-961d-aea9454ee332'::uuid, '0e0d0f8e-3577-5c3d-a109-a7065416891a'::uuid, $q$Otherwise prints "You registered no courses"$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('39fc63fb-f6de-578d-8eb8-b6fc86aaad46'::uuid, '0e0d0f8e-3577-5c3d-a109-a7065416891a'::uuid, $q$Calls it with onClick="register(this.form)"$q$, 1, 5) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('9e94f05b-4801-5bc0-9940-93509cf47ae6'::uuid, 'caf74c19-5808-523f-a456-4b4e97277ea1'::uuid, 'ef2c50cf-c9b5-4512-81ee-c3fa40e02bc3'::uuid, $q$I.1.a$q$, $q$For any element with the class "message", make its text italic and bold, and set its color to red, and font size to 20px.$q$, null, 0.5, $q$.message {
  font-style: italic;
  font-weight: bold;
  font-size: 20px;
  color: red;
}$q$, null, $q$الورقة الرسمية كتبت 20pt في الحل والسؤال بيقول 20px. الأدق 20px زي السؤال.$q$, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('1f856662-9ff7-5821-9ad5-3411d0446862'::uuid, '9e94f05b-4801-5bc0-9940-93509cf47ae6'::uuid, $q$Class selector .message$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('497811f1-4070-5233-8dd3-95ab5b31d709'::uuid, '9e94f05b-4801-5bc0-9940-93509cf47ae6'::uuid, $q$font-style: italic and font-weight: bold$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('44a24bdc-1caa-5355-91c5-45b555843245'::uuid, '9e94f05b-4801-5bc0-9940-93509cf47ae6'::uuid, $q$color: red$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('2ee0d26f-9a5d-59e8-816d-5a6b67d823d5'::uuid, '9e94f05b-4801-5bc0-9940-93509cf47ae6'::uuid, $q$font-size: 20px$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('40ef9e00-e4d0-5b33-a024-1bf4f533e3f6'::uuid, 'caf74c19-5808-523f-a456-4b4e97277ea1'::uuid, 'ef2c50cf-c9b5-4512-81ee-c3fa40e02bc3'::uuid, $q$I.1.b$q$, $q$Link an HTML document with the CSS style sheet myStyle.css.$q$, null, 0.5, $q$<head>
  <link rel="stylesheet" type="text/css" href="myStyle.css">
</head>$q$, null, null, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('5e6b300f-2211-5596-8599-81a701c988e0'::uuid, '40ef9e00-e4d0-5b33-a024-1bf4f533e3f6'::uuid, $q$Uses <link> in the <head>$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('430fd5e9-053c-589b-bd7b-ae5ef543b2df'::uuid, '40ef9e00-e4d0-5b33-a024-1bf4f533e3f6'::uuid, $q$rel="stylesheet" and href pointing to the css file$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('ce0dae0c-89ed-5cbb-8e7d-4b560639e287'::uuid, 'caf74c19-5808-523f-a456-4b4e97277ea1'::uuid, '530363be-7720-409f-979a-2bb88b2bf7fa'::uuid, $q$I.1.c$q$, $q$Set a border 1px, solid, and black around the table only, set the background color of <th> elements to "green", and highlight the table rows with blue color on mouse over.$q$, null, 0.5, $q$table { border: 1px solid black; }
th { background-color: green; }
tr:hover { background-color: blue; }$q$, null, null, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('242193c0-dde3-5513-a90e-496851e61c71'::uuid, 'ce0dae0c-89ed-5cbb-8e7d-4b560639e287'::uuid, $q$table { border: 1px solid black }$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('95ea2631-0293-55eb-bc3c-a284ef85f2a8'::uuid, 'ce0dae0c-89ed-5cbb-8e7d-4b560639e287'::uuid, $q$th { background-color: green }$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('60772747-91d3-5b2d-abc4-6ea992ba7db9'::uuid, 'ce0dae0c-89ed-5cbb-8e7d-4b560639e287'::uuid, $q$tr:hover { background-color: blue }$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('191a7f8b-25c8-5919-817c-27bee1b9d396'::uuid, 'caf74c19-5808-523f-a456-4b4e97277ea1'::uuid, '530363be-7720-409f-979a-2bb88b2bf7fa'::uuid, $q$I.1.d$q$, $q$Position the element with id="para" relative to the browser window, 50px from the top, and 50px from the left, and set its background color to yellow.$q$, null, 0.5, $q$#para {
  position: fixed;
  top: 50px;
  left: 50px;
  background-color: yellow;
}$q$, null, null, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('82a09c25-810e-5897-92c7-0618a9a4958e'::uuid, '191a7f8b-25c8-5919-817c-27bee1b9d396'::uuid, $q$Uses the id selector #para$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('36c678b2-0361-579b-b9d5-b81f8da92534'::uuid, '191a7f8b-25c8-5919-817c-27bee1b9d396'::uuid, $q$position: fixed (relative to the browser window)$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('deb9e05a-f21d-558b-86b1-8f5792ad1946'::uuid, '191a7f8b-25c8-5919-817c-27bee1b9d396'::uuid, $q$top: 50px and left: 50px$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('2d94ebba-6f2f-58d5-9710-b4c4fa3be050'::uuid, '191a7f8b-25c8-5919-817c-27bee1b9d396'::uuid, $q$background-color: yellow$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('b5123279-78be-51ab-996b-06bdaf95b0bb'::uuid, 'caf74c19-5808-523f-a456-4b4e97277ea1'::uuid, '59f66723-4500-4289-af08-c8f7c24f4e90'::uuid, $q$I.2.a$q$, $q$The <div> element should turn red when someone moves the mouse over it.$q$, null, null, $q$<div onmouseover="this.style.backgroundColor='red'">some text</div>$q$, null, $q$الأسئلة الأربعة I.2 (أ-د) درجتهم ٣ مع بعض في الورقة.$q$, 5) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('b04572dd-1050-5777-83a6-8450759567ba'::uuid, 'b5123279-78be-51ab-996b-06bdaf95b0bb'::uuid, $q$Uses the onmouseover event$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('16cc3c4a-408f-5f92-9bf4-9d1a3b782cad'::uuid, 'b5123279-78be-51ab-996b-06bdaf95b0bb'::uuid, $q$Sets this.style.backgroundColor to red$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('da257495-e975-5ff2-98fc-ec027a8ac573'::uuid, 'caf74c19-5808-523f-a456-4b4e97277ea1'::uuid, '23ad145a-8a47-4a94-a174-ff18f2f92e20'::uuid, $q$I.2.b$q$, $q$Using the keyword new, create an object called employee that has the properties fname = Tom, lname = Fred, and salary = 500, and a method getEmployee() that returns a string containing the full name followed by "has salary" and the salary (i.e. "Tom Fred has salary 500").$q$, null, null, $q$var employee = new Object();
employee.fname = "Tom";
employee.lname = "Fred";
employee.salary = 500;
employee.getEmployee = function() {
  return this.fname + " " + this.lname + " has salary " + this.salary;
};$q$, null, null, 6) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('54287857-43e4-519c-868b-db7cccb12bed'::uuid, 'da257495-e975-5ff2-98fc-ec027a8ac573'::uuid, $q$Creates the object with new Object()$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('05f2bf19-3001-54c9-ab29-5caf985f6c47'::uuid, 'da257495-e975-5ff2-98fc-ec027a8ac573'::uuid, $q$Three properties with the given values$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('26402df3-f678-580a-a7db-4a2b3264f6ef'::uuid, 'da257495-e975-5ff2-98fc-ec027a8ac573'::uuid, $q$getEmployee() method returns "Tom Fred has salary 500" built with this.$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('b62126fc-07c5-57d7-877d-e04f9f9ca450'::uuid, 'caf74c19-5808-523f-a456-4b4e97277ea1'::uuid, '39b13a89-7bcf-4249-83f8-4343219f0578'::uuid, $q$I.2.c$q$, $q$Create a switch statement that gets the current day number; if the day number is 0 or 6, it alerts "Today is Weekend"; for other day numbers (1 to 5) it alerts the corresponding day name, e.g. "Today is Mon" for 1, "Today is Tue" for 2, and so on.$q$, null, null, $q$var day;
switch (new Date().getDay()) {
  case 0:
  case 6:
    day = "Weekend";
    break;
  case 1:
    day = "Mon";
    break;
  case 2:
    day = "Tue";
    break;
  case 3:
    day = "Wed";
    break;
  case 4:
    day = "Thur";
    break;
  case 5:
    day = "Fri";
    break;
}
alert("Today is: " + day);$q$, null, null, 7) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('91dd9198-4b9d-5982-bef4-8ba7c0619639'::uuid, 'b62126fc-07c5-57d7-877d-e04f9f9ca450'::uuid, $q$Gets the day number with new Date().getDay()$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('9c1da94d-eb59-52e1-8192-c9d1f5569684'::uuid, 'b62126fc-07c5-57d7-877d-e04f9f9ca450'::uuid, $q$Cases 0 and 6 share the Weekend result$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('e1633b0e-f982-5c83-9ba9-c1f6b213c33c'::uuid, 'b62126fc-07c5-57d7-877d-e04f9f9ca450'::uuid, $q$Cases 1 to 5 give the day names$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('7e589278-1c19-5f4b-bc9a-03a21f33474d'::uuid, 'b62126fc-07c5-57d7-877d-e04f9f9ca450'::uuid, $q$break after each case, and an alert at the end$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('65617c3d-7bf1-5e7f-a352-7c5068f0d3b1'::uuid, 'caf74c19-5808-523f-a456-4b4e97277ea1'::uuid, '59f66723-4500-4289-af08-c8f7c24f4e90'::uuid, $q$I.2.d$q$, $q$Create a function named greetings() that displays the message "Hello World!" in a <p> element with id = "para", then write code to execute this function when a button is clicked.$q$, null, null, $q$<p id="para"></p>
<script>
function greetings() {
  document.getElementById("para").innerHTML = "Hello World!";
}
</script>
<button onClick="greetings()">Click</button>$q$, null, null, 8) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('cf5d9003-5671-5a36-88f8-66961606d4ac'::uuid, '65617c3d-7bf1-5e7f-a352-7c5068f0d3b1'::uuid, $q$Function writes "Hello World!" into <p id="para"> using innerHTML$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('7e58ddad-53f0-5625-9a18-3957f35e9e8c'::uuid, '65617c3d-7bf1-5e7f-a352-7c5068f0d3b1'::uuid, $q$Button calls greetings() with onClick$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('02baa0ae-ed16-51c9-8712-044bf76325bb'::uuid, 'caf74c19-5808-523f-a456-4b4e97277ea1'::uuid, '23ad145a-8a47-4a94-a174-ff18f2f92e20'::uuid, $q$II.1$q$, $q$Define an array named nums which contains the numbers 5, 8, 12, and 15. Then write JavaScript code that uses the forEach() method to get the sum of squares of the elements of nums and store the result in a <p> element with id = "sum".$q$, null, 1.5, $q$<script>
var sum = 0;
var nums = [5, 8, 12, 15];
nums.forEach(myFunction);
document.getElementById("sum").innerHTML = "Sum is " + sum;
function myFunction(value, index, array) {
  sum = sum + value * value;
}
</script>$q$, null, $q$حل تاني مقبول: نفس الكود بس بـ function expression جوه forEach.$q$, 9) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('b7d5934d-1bd6-5863-ad30-f0bc2243456c'::uuid, '02baa0ae-ed16-51c9-8712-044bf76325bb'::uuid, $q$Array nums = [5, 8, 12, 15]$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('a722d853-671d-5e32-aadb-40a34a031188'::uuid, '02baa0ae-ed16-51c9-8712-044bf76325bb'::uuid, $q$Uses nums.forEach(...) with a callback$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('5b7f04d6-139c-5919-a1cc-b4f1ffc3796b'::uuid, '02baa0ae-ed16-51c9-8712-044bf76325bb'::uuid, $q$The callback adds value * value (or Math.pow) to sum$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('668e27c1-48e3-5707-900b-41f024168a24'::uuid, '02baa0ae-ed16-51c9-8712-044bf76325bb'::uuid, $q$Writes the sum into <p id="sum">$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('b1223d6b-4664-5a34-88a8-46a439605eee'::uuid, 'caf74c19-5808-523f-a456-4b4e97277ea1'::uuid, '59f66723-4500-4289-af08-c8f7c24f4e90'::uuid, $q$II.2$q$, $q$Make a simple web page that contains a text input box, a button, and a <p> element with id = "result". Add a JavaScript function named get_grade() that determines the letter grade of a student given his/her test score. When the user types a score into the input box and presses the button, get_grade() is invoked and the message "Letter grade is:" appears in the <p> followed by the letter grade. Rule: >= 90 A, >= 80 B, >= 70 C, >= 60 D, < 60 F.$q$, null, 3.5, $q$<html>
<head>
<title>Get Grade</title>
<script>
function getGrade() {
  var letter_grade;
  var test_score = parseInt(document.getElementById("input").value);
  if (test_score >= 90) letter_grade = "A";
  else if (test_score >= 80) letter_grade = "B";
  else if (test_score >= 70) letter_grade = "C";
  else if (test_score >= 60) letter_grade = "D";
  else if (test_score < 60) letter_grade = "F";
  document.getElementById("result").innerHTML = "Letter grade is: " + letter_grade;
}
</script>
</head>
<body>
<input type="text" id="input"><p>
<button onClick="getGrade()">Click</button>
<p id="result"></p>
</body>
</html>$q$, null, $q$السؤال بيقول get_grade() والحل الرسمي سمّاها getGrade(). الاتنين مقبولين لو الاستدعاء مطابق.$q$, 10) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('b6683e1e-a653-5b5d-968a-006ce2a4eb5c'::uuid, 'b1223d6b-4664-5a34-88a8-46a439605eee'::uuid, $q$Page has an input box with an id, a button, and <p id="result">$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('5ca1dd80-ca55-535e-a860-b9a93ec45919'::uuid, 'b1223d6b-4664-5a34-88a8-46a439605eee'::uuid, $q$Reads the score from the input and converts it to a number (parseInt)$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('f7a7086f-11f7-5037-b195-7653daa1281a'::uuid, 'b1223d6b-4664-5a34-88a8-46a439605eee'::uuid, $q$Correct if / else if chain for A, B, C, D, F$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('ce7dccc5-83a8-556b-9587-a3b3dd3761ba'::uuid, 'b1223d6b-4664-5a34-88a8-46a439605eee'::uuid, $q$Writes "Letter grade is: " + grade into the <p>$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('495d8849-0da7-53ee-a661-c43c2370184b'::uuid, 'b1223d6b-4664-5a34-88a8-46a439605eee'::uuid, $q$Button calls the function with onClick$q$, 1, 5) on conflict (id) do nothing;
commit;
