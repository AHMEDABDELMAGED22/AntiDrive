-- 045: Web final exams 2023-24 and 2024-25 (frames, iframe, PHP, MySQL, forms).
-- Additive only: inserts into written_* tables from migration 037.
begin;
insert into public.written_papers (id, subject_id, label, kind, academic_year, exam_date, marks_total, duration, source_url, source_note, sort_order) values ('fd4b5651-1ca1-5d7a-bbd9-527b59413acf'::uuid, 'ac0996d3-069e-43b3-a0a5-2be4315a0980'::uuid, $q$Final 2023-2024$q$, $q$final$q$, $q$2023-2024$q$, $q$January 2, 2024$q$, null, $q$2 hours$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 11) on conflict (id) do nothing;
insert into public.written_papers (id, subject_id, label, kind, academic_year, exam_date, marks_total, duration, source_url, source_note, sort_order) values ('69f97550-5ec7-5c03-a3cd-85853404ec51'::uuid, 'ac0996d3-069e-43b3-a0a5-2be4315a0980'::uuid, $q$Final 2024-2025$q$, $q$final$q$, $q$2024-2025$q$, $q$January 20, 2025$q$, 50, $q$2 hours$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 12) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('aa2078e3-f255-5d42-8e07-8d8bba4e51e5'::uuid, 'fd4b5651-1ca1-5d7a-bbd9-527b59413acf'::uuid, 'ef2c50cf-c9b5-4512-81ee-c3fa40e02bc3'::uuid, $q$I.1.a$q$, $q$For any element with the class "message", make its text italic and bold, set its color to red, and font size to 20px.$q$, null, null, $q$.message {
  font-style: italic;
  font-weight: bold;
  color: red;
  font-size: 20px;
}$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('995e1519-47a1-588b-b445-666206b44316'::uuid, 'aa2078e3-f255-5d42-8e07-8d8bba4e51e5'::uuid, $q$Class selector .message$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('47bb412e-6d95-52fa-8bf8-bc46a9a8d142'::uuid, 'aa2078e3-f255-5d42-8e07-8d8bba4e51e5'::uuid, $q$font-style: italic and font-weight: bold$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('b201a43a-23e8-5b6d-9cc2-4e0aca420859'::uuid, 'aa2078e3-f255-5d42-8e07-8d8bba4e51e5'::uuid, $q$color: red$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('b064435f-2857-564f-a168-c5a1f8ceb4ad'::uuid, 'aa2078e3-f255-5d42-8e07-8d8bba4e51e5'::uuid, $q$font-size: 20px$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('2f103a19-99bc-570c-a6fc-7f0ac216f6a6'::uuid, 'fd4b5651-1ca1-5d7a-bbd9-527b59413acf'::uuid, 'ef2c50cf-c9b5-4512-81ee-c3fa40e02bc3'::uuid, $q$I.1.b$q$, $q$Set the border of the <div> element to "5px", "dotted", and "navy", its width to "200px", its padding to "25px", and its margin to "25px".$q$, null, null, $q$div {
  border: 5px dotted navy;
  width: 200px;
  padding: 25px;
  margin: 25px;
}$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('5d969ff5-5c93-531e-b3e4-788aaa77698c'::uuid, '2f103a19-99bc-570c-a6fc-7f0ac216f6a6'::uuid, $q$border: 5px dotted navy$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('42f65efb-f44f-51b9-82a3-88a018436278'::uuid, '2f103a19-99bc-570c-a6fc-7f0ac216f6a6'::uuid, $q$width: 200px$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('1a11bb0d-bf93-5054-aff7-9e6e90db027c'::uuid, '2f103a19-99bc-570c-a6fc-7f0ac216f6a6'::uuid, $q$padding: 25px$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('8e6f19ce-85c9-5f44-bcc5-92ad3eed566b'::uuid, '2f103a19-99bc-570c-a6fc-7f0ac216f6a6'::uuid, $q$margin: 25px$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('72b85073-5113-5056-a8b3-7cb4beaf27b1'::uuid, 'fd4b5651-1ca1-5d7a-bbd9-527b59413acf'::uuid, '530363be-7720-409f-979a-2bb88b2bf7fa'::uuid, $q$I.1.c$q$, $q$Set the background color of all odd rows of a table to #f2f2f2.$q$, null, null, $q$tr:nth-child(odd) {
  background-color: #f2f2f2;
}$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة. الإجابة مكتوبة من عندنا. ممكن تتكتب كمان tr:nth-of-type(odd). راجعها مع المحاضرة.$q$, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('e8dd0cec-968c-5e04-9a44-718e1fc90eb3'::uuid, '72b85073-5113-5056-a8b3-7cb4beaf27b1'::uuid, $q$Selects table rows (tr)$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('be5ebb25-4967-5ab8-8d43-b3ab062e1d89'::uuid, '72b85073-5113-5056-a8b3-7cb4beaf27b1'::uuid, $q$Uses :nth-child(odd)$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('6597f5cf-3d02-5a11-bc3f-fae065af0c48'::uuid, '72b85073-5113-5056-a8b3-7cb4beaf27b1'::uuid, $q$background-color: #f2f2f2$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('8ea17160-61e4-5202-adfe-791f0afca178'::uuid, 'fd4b5651-1ca1-5d7a-bbd9-527b59413acf'::uuid, 'ef2c50cf-c9b5-4512-81ee-c3fa40e02bc3'::uuid, $q$I.1.d$q$, $q$Set a border 1px, solid, and black around the table only, set the background color of <th> elements to "green", and highlight the table rows with blue color on mouse over.$q$, null, null, $q$table { border: 1px solid black; }
th { background-color: green; }
tr:hover { background-color: blue; }$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('771c711c-c9b6-5be9-9e58-a90f1678fcba'::uuid, '8ea17160-61e4-5202-adfe-791f0afca178'::uuid, $q$table { border: 1px solid black }$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('2cb39128-d055-5703-b09c-c13726856871'::uuid, '8ea17160-61e4-5202-adfe-791f0afca178'::uuid, $q$th { background-color: green }$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('802ffcfe-2ef8-59a2-852b-216e736d6f7f'::uuid, '8ea17160-61e4-5202-adfe-791f0afca178'::uuid, $q$tr:hover with a blue background$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('fb1f2a70-052e-5a9a-9ce3-ac02c2429493'::uuid, 'fd4b5651-1ca1-5d7a-bbd9-527b59413acf'::uuid, '530363be-7720-409f-979a-2bb88b2bf7fa'::uuid, $q$I.1.e$q$, $q$Position the element with id="para" relative to the browser window, 50px from the top, and 50px from the left, and set its background color to yellow.$q$, null, null, $q$#para {
  position: absolute;
  top: 50px;
  left: 50px;
  background-color: yellow;
}$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة. ملحوظة: "relative to the browser window" معناها absolute أو fixed، مش position: relative. راجعها مع المحاضرة.$q$, 5) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('0e2aef78-078b-5a8d-bb75-97ec9c7f5534'::uuid, 'fb1f2a70-052e-5a9a-9ce3-ac02c2429493'::uuid, $q$ID selector #para$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('3f005ed1-86f6-5ab9-b6c9-f9498d597926'::uuid, 'fb1f2a70-052e-5a9a-9ce3-ac02c2429493'::uuid, $q$position: absolute (or fixed), because it is relative to the browser window$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('e0c4583f-6a38-5d89-84a7-4c3135e52392'::uuid, 'fb1f2a70-052e-5a9a-9ce3-ac02c2429493'::uuid, $q$top: 50px and left: 50px$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('70a94723-3d2c-5713-827b-d9134e191c0a'::uuid, 'fb1f2a70-052e-5a9a-9ce3-ac02c2429493'::uuid, $q$background-color: yellow$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('c149662c-84c6-5ef6-85a8-7ff31fe19bdf'::uuid, 'fd4b5651-1ca1-5d7a-bbd9-527b59413acf'::uuid, '39b13a89-7bcf-4249-83f8-4343219f0578'::uuid, $q$I.2.a$q$, $q$Write a function that replaces the current window with a new window, then displays, in the new window, the text "Hi, I replaced the current window" with blue color.$q$, null, null, $q$function replaceWindow() {
  var w = window.open("", "_self");
  w.document.write("<p style='color:blue'>Hi, I replaced the current window</p>");
}$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة. window.open("", "_self") بيفتح في نفس النافذة. راجعها مع المحاضرة.$q$, 6) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('b8d5a5bc-60d8-5e2a-8c6b-434ff060a5fc'::uuid, 'c149662c-84c6-5ef6-85a8-7ff31fe19bdf'::uuid, $q$Defines a function$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('abbfd455-5b0f-544e-885e-d0307e2b2110'::uuid, 'c149662c-84c6-5ef6-85a8-7ff31fe19bdf'::uuid, $q$Uses window.open with the target _self (replaces the current window)$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('8f25c53a-fd51-5ba0-a4c8-7af5f0a0fbf7'::uuid, 'c149662c-84c6-5ef6-85a8-7ff31fe19bdf'::uuid, $q$Writes the text into the new window with document.write$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('a53180b6-ce0e-59eb-8fd1-92dd976a28cd'::uuid, 'c149662c-84c6-5ef6-85a8-7ff31fe19bdf'::uuid, $q$The text is blue$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('cd3e7988-5d0d-535b-894f-53668fc67630'::uuid, 'fd4b5651-1ca1-5d7a-bbd9-527b59413acf'::uuid, '23ad145a-8a47-4a94-a174-ff18f2f92e20'::uuid, $q$I.2.b$q$, $q$Define an array named nums which contains the numbers 5, 8, 12, and 15. Then write JavaScript code that uses the forEach() method to get the sum of squares of the elements of nums and store the result in a <p> element with id = "sum".$q$, null, null, $q$<script>
var sum = 0;
var nums = [5, 8, 12, 15];
nums.forEach(function (value) {
  sum += value * value;
});
document.getElementById("sum").innerHTML = sum;
</script>$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 7) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('2e32a37d-fb77-5b9c-a7d9-bdc39465bb98'::uuid, 'cd3e7988-5d0d-535b-894f-53668fc67630'::uuid, $q$Array nums = [5, 8, 12, 15]$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('af6078fe-8c92-5568-8eda-027c162f6776'::uuid, 'cd3e7988-5d0d-535b-894f-53668fc67630'::uuid, $q$Uses nums.forEach(...) with a callback$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('0b7981d9-5aaf-5d3b-873d-ed849f8e3c97'::uuid, 'cd3e7988-5d0d-535b-894f-53668fc67630'::uuid, $q$The callback adds value * value to sum$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('5a7094a9-b999-52bc-8e0d-1a70464d5b38'::uuid, 'cd3e7988-5d0d-535b-894f-53668fc67630'::uuid, $q$Writes the sum into <p id="sum">$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('ec193530-1aa9-529e-aea7-5b7e63b23708'::uuid, 'fd4b5651-1ca1-5d7a-bbd9-527b59413acf'::uuid, '59f66723-4500-4289-af08-c8f7c24f4e90'::uuid, $q$I.2.c$q$, $q$Set the text color, font, and size of all <p> elements in the page to blue, Arial, and larger, respectively.$q$, null, null, $q$var ps = document.getElementsByTagName("p");
for (var i = 0; i < ps.length; i++) {
  ps[i].style.color = "blue";
  ps[i].style.fontFamily = "Arial";
  ps[i].style.fontSize = "larger";
}$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 8) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('04139638-1c54-58cd-97b7-e495ebc632c4'::uuid, 'ec193530-1aa9-529e-aea7-5b7e63b23708'::uuid, $q$Gets all <p> elements with getElementsByTagName("p")$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('25e53f30-3040-5757-808f-02a3bf3807fd'::uuid, 'ec193530-1aa9-529e-aea7-5b7e63b23708'::uuid, $q$Loops over all of them$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('408016fe-2dc6-5d1b-95d0-dca288cb8c05'::uuid, 'ec193530-1aa9-529e-aea7-5b7e63b23708'::uuid, $q$color = blue and fontFamily = Arial$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('b7e2783b-f219-58e2-8ff2-52ca4fa68b42'::uuid, 'ec193530-1aa9-529e-aea7-5b7e63b23708'::uuid, $q$fontSize = larger$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('7819383a-b0fb-577b-807c-820077ed4e84'::uuid, 'fd4b5651-1ca1-5d7a-bbd9-527b59413acf'::uuid, '39b13a89-7bcf-4249-83f8-4343219f0578'::uuid, $q$I.2.d$q$, $q$Create a switch statement that gets the current day number, then alerts the corresponding day name. For example, if day number is 0, it will alert "Today is Sun", and if it is 1, it will alert "Today is Mon", and so on.$q$, null, null, $q$var d = new Date().getDay();
switch (d) {
  case 0: alert("Today is Sun"); break;
  case 1: alert("Today is Mon"); break;
  case 2: alert("Today is Tue"); break;
  case 3: alert("Today is Wed"); break;
  case 4: alert("Today is Thu"); break;
  case 5: alert("Today is Fri"); break;
  case 6: alert("Today is Sat"); break;
}$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 9) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('7cd662ec-a7e9-576a-aba2-a3a0da8f83c9'::uuid, '7819383a-b0fb-577b-807c-820077ed4e84'::uuid, $q$Gets the day number with new Date().getDay()$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('ef4b8401-9dad-52f1-9591-adc8460166e0'::uuid, '7819383a-b0fb-577b-807c-820077ed4e84'::uuid, $q$Uses switch (day) with cases 0 to 6$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('3624bbb8-fa7c-5125-831f-048746dc1169'::uuid, '7819383a-b0fb-577b-807c-820077ed4e84'::uuid, $q$Correct alert text for each day$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('af4c4b80-e675-52cf-9450-e6d6e586948f'::uuid, '7819383a-b0fb-577b-807c-820077ed4e84'::uuid, $q$break after each case$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('6b4780e1-589e-5541-af1f-dad1057927bc'::uuid, 'fd4b5651-1ca1-5d7a-bbd9-527b59413acf'::uuid, 'fbb339cc-7b64-4ecf-a758-d2733165a478'::uuid, $q$II.1$q$, $q$HTML with <div id="myDIV"><b>Guests List</b></div> and <button onclick="addGuest()">getGuest</button>. Write the function addGuest(): each time the button is clicked, it prompts the user to enter a guest name, creates a <p> element and adds the guest name in it, then appends the created <p> element to the <div> element with id "myDIV".$q$, null, null, $q$function addGuest() {
  var name = prompt("Enter a guest name:");
  var p = document.createElement("p");
  var text = document.createTextNode(name);
  p.appendChild(text);
  document.getElementById("myDIV").appendChild(p);
}$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 10) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('989126d2-22c3-51f0-a002-ec5ff470918c'::uuid, '6b4780e1-589e-5541-af1f-dad1057927bc'::uuid, $q$Uses prompt() to get the guest name$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('3cb42961-095f-537a-836d-71b8a0746c1d'::uuid, '6b4780e1-589e-5541-af1f-dad1057927bc'::uuid, $q$Creates a <p> with document.createElement$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('12d3d0c6-487a-5167-bc01-58e1c4e1ba4a'::uuid, '6b4780e1-589e-5541-af1f-dad1057927bc'::uuid, $q$Puts the guest name inside it (createTextNode or innerHTML)$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('6356de9b-8aa3-5891-b948-1e7f9f90f141'::uuid, '6b4780e1-589e-5541-af1f-dad1057927bc'::uuid, $q$Appends it to the div with id myDIV$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('7cbc6630-97b5-592e-be92-0fbdee3e70e4'::uuid, 'fd4b5651-1ca1-5d7a-bbd9-527b59413acf'::uuid, '961923f9-f325-4d2f-8d10-f76c6fe5a9bd'::uuid, $q$II.2$q$, $q$Write a complete HTML document that creates a set of frames. The top portion takes 25% of the browser window and is divided into 3 parts taking 25%, 50%, and 25% of the window. These three frames should display the files logo.jpg, navigate.htm, and help.htm, respectively, and should be named logo, nav, and help. The bottom portion takes 75% of the browser window and contains a single frame named cont showing the file content.htm.$q$, null, null, $q$<html>
<frameset rows="25%,75%">
  <frameset cols="25%,50%,25%">
    <frame src="logo.jpg" name="logo">
    <frame src="navigate.htm" name="nav">
    <frame src="help.htm" name="help">
  </frameset>
  <frame src="content.htm" name="cont">
</frameset>
</html>$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة. الـframeset اتشال في HTML5، بس الورقة بتطلبه. راجعها مع المحاضرة.$q$, 11) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('9563b58d-b1eb-5cf4-866b-c5efec80aee5'::uuid, '7cbc6630-97b5-592e-be92-0fbdee3e70e4'::uuid, $q$<frameset rows="25%,75%"> for the top and bottom portions$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('8ab82ed4-ea64-5c10-9ffe-f903c98f5ecb'::uuid, '7cbc6630-97b5-592e-be92-0fbdee3e70e4'::uuid, $q$A nested <frameset cols="25%,50%,25%"> in the top portion$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('6645ae74-c834-5324-8a76-281d75759c8e'::uuid, '7cbc6630-97b5-592e-be92-0fbdee3e70e4'::uuid, $q$Three frames with the right src (logo.jpg, navigate.htm, help.htm) and names (logo, nav, help)$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('6e3ef2d1-b43e-5e8d-81b7-abbd1402e0d3'::uuid, '7cbc6630-97b5-592e-be92-0fbdee3e70e4'::uuid, $q$Bottom frame src content.htm, name cont$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('c9933bfb-413f-5348-b60d-4313d3f12e91'::uuid, '7cbc6630-97b5-592e-be92-0fbdee3e70e4'::uuid, $q$No <body> tag in a frameset page$q$, 1, 5) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('1384c661-8577-5bba-b8c9-57b03b84c64d'::uuid, 'fd4b5651-1ca1-5d7a-bbd9-527b59413acf'::uuid, 'bea0d81e-3618-4932-a770-ae99cbf52c1a'::uuid, $q$III.1.a$q$, $q$Write a PHP script that defines an array $nums to hold the integers: 24, 15, 60, 5, and 32, then finds and displays the average of the elements in $nums.$q$, null, null, $q$<?php
$nums = array(24, 15, 60, 5, 32);
$avg = array_sum($nums) / count($nums);
echo "Average = " . $avg;
?>$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 12) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('c8a08166-2a6d-5070-961f-ced57923c519'::uuid, '1384c661-8577-5bba-b8c9-57b03b84c64d'::uuid, $q$Defines the array $nums with the five numbers$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('ed787592-eb35-5661-82db-d78f76a1ee68'::uuid, '1384c661-8577-5bba-b8c9-57b03b84c64d'::uuid, $q$Computes the sum (array_sum or a loop)$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('65d45142-f1e6-5138-986e-c2ce0d5e9487'::uuid, '1384c661-8577-5bba-b8c9-57b03b84c64d'::uuid, $q$Divides by the count (count($nums))$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('0ecf50ab-da30-5c90-b221-7d2aeae96260'::uuid, '1384c661-8577-5bba-b8c9-57b03b84c64d'::uuid, $q$Displays the result with echo$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('432907da-dbc2-5310-bdd0-83c6ef807b61'::uuid, 'fd4b5651-1ca1-5d7a-bbd9-527b59413acf'::uuid, '8fe93df2-d73d-4047-8e4a-62deb82b580b'::uuid, $q$III.1.b$q$, $q$Assume you have been given access to a database named College, which contains a table called Students. Each record in the Students table consists of 3 fields: ID, Name, and Age. Write PHP-MySQL code to display all the records in the Students table.$q$, null, null, $q$<?php
$conn = mysqli_connect("localhost", "root", "", "College");
if (!$conn) { die("Connection failed: " . mysqli_connect_error()); }
$result = mysqli_query($conn, "SELECT ID, Name, Age FROM Students");
while ($row = mysqli_fetch_assoc($result)) {
  echo $row["ID"] . " " . $row["Name"] . " " . $row["Age"] . "<br>";
}
mysqli_close($conn);
?>$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة. بيانات الاتصال (localhost, root) أمثلة. راجعها مع المحاضرة.$q$, 13) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('1698b607-db6f-5333-98d1-e7ac559c36db'::uuid, '432907da-dbc2-5310-bdd0-83c6ef807b61'::uuid, $q$Connects to the database College (mysqli_connect or new mysqli)$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('75f36235-3bdf-5936-bdba-53df190db805'::uuid, '432907da-dbc2-5310-bdd0-83c6ef807b61'::uuid, $q$Runs SELECT ... FROM Students$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('23fc440b-45cb-504d-816f-e19bb5e6021c'::uuid, '432907da-dbc2-5310-bdd0-83c6ef807b61'::uuid, $q$Loops over the result rows (fetch_assoc / fetch_array)$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('27eea6ac-0c24-5092-9e15-4976a0e54332'::uuid, '432907da-dbc2-5310-bdd0-83c6ef807b61'::uuid, $q$Prints ID, Name and Age of each record$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('5e60e074-5a2a-5e65-9c14-3e2ecdf13844'::uuid, '432907da-dbc2-5310-bdd0-83c6ef807b61'::uuid, $q$Closes the connection$q$, 1, 5) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('b22d9db1-8b2e-55db-ad26-8431611d9ad1'::uuid, 'fd4b5651-1ca1-5d7a-bbd9-527b59413acf'::uuid, '6e8f5516-26a2-44a0-b35e-035f1b07e5ee'::uuid, $q$III.2$q$, $q$Create an HTML form that allows the user to enter his/her name and select the appropriate gender, and write a PHP code that gets the given input from the form, then displays the entered information under the Submit button. Note the name and gender are required, i.e. an error message will appear next to any missing field.$q$, null, null, $q$<?php
$nameErr = $genderErr = "";
$name = $gender = "";
if ($_SERVER["REQUEST_METHOD"] == "POST") {
  if (empty($_POST["name"])) { $nameErr = "Name is required"; }
  else { $name = $_POST["name"]; }
  if (empty($_POST["gender"])) { $genderErr = "Gender is required"; }
  else { $gender = $_POST["gender"]; }
}
?>
<p><span style="color:red">* required field</span></p>
<form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
  Name: <input type="text" name="name">
  <span style="color:red">* <?php echo $nameErr; ?></span><br>
  Gender:
  <input type="radio" name="gender" value="Female">Female
  <input type="radio" name="gender" value="Male">Male
  <span style="color:red">* <?php echo $genderErr; ?></span><br>
  <input type="submit" name="submit" value="Submit">
</form>
<h3>Your Input:</h3>
<?php
echo $name . "<br>" . $gender;
?>$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 14) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('6aeaa7c6-cf46-596c-abd4-8044c9434a10'::uuid, 'b22d9db1-8b2e-55db-ad26-8431611d9ad1'::uuid, $q$HTML form with method post and a text input for the name$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('f34ab867-8e53-5c88-80eb-2e5ae585d3e1'::uuid, 'b22d9db1-8b2e-55db-ad26-8431611d9ad1'::uuid, $q$Radio buttons for the gender (same name attribute)$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('a8f02dc4-c27f-5a8b-a7c4-71cbc4e371c2'::uuid, 'b22d9db1-8b2e-55db-ad26-8431611d9ad1'::uuid, $q$Submit button$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('0c15c815-26e9-5273-9663-be90b44fca05'::uuid, 'b22d9db1-8b2e-55db-ad26-8431611d9ad1'::uuid, $q$PHP reads $_POST and checks each required field with empty()$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('c7f30ec0-d1e4-5a93-bee5-5962264f1c2a'::uuid, 'b22d9db1-8b2e-55db-ad26-8431611d9ad1'::uuid, $q$Error message printed next to the missing field$q$, 1, 5) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('ec28c65e-1e71-543e-8c89-c78058434ac2'::uuid, 'b22d9db1-8b2e-55db-ad26-8431611d9ad1'::uuid, $q$Entered name and gender displayed under the form$q$, 1, 6) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('ccfb70a1-2efa-5b71-b28d-1daac791d2f9'::uuid, 'fd4b5651-1ca1-5d7a-bbd9-527b59413acf'::uuid, 'fbb339cc-7b64-4ecf-a758-d2733165a478'::uuid, $q$IV$q$, $q$Write HTML/JavaScript code to create a form with a text box, three check boxes (Color, Italic, and Bold), a Click button, and a drop-down list next to the Color check box with 3 items (Red, Green, and Blue). When a text is entered in the input box, and a one or more check boxes are checked, then Click is clicked, a JavaScript function named textFormat() is called, which applies the selected style(s) on the input text. Note that if the Color check box is checked, a color should be selected from the colors list next to it. If no text is entered in the input box, the message "Enter a text to be formatted" is displayed in an alert box. If text is entered in the input box but no check box is checked, the message "No checkbox is checked" is displayed in an alert box.$q$, null, null, $q$<form>
  Enter a text: <input type="text" id="txt"><br>
  <input type="checkbox" id="color"> Color
  <select id="colors">
    <option value="red">Red</option>
    <option value="green">Green</option>
    <option value="blue">Blue</option>
  </select><br>
  <input type="checkbox" id="italic"> Italic<br>
  <input type="checkbox" id="bold"> Bold<br>
  <input type="button" value="Click" onclick="textFormat()">
</form>
<script>
function textFormat() {
  var t = document.getElementById("txt");
  if (t.value == "") { alert("Enter a text to be formatted"); return; }
  var c = document.getElementById("color").checked;
  var i = document.getElementById("italic").checked;
  var b = document.getElementById("bold").checked;
  if (!c && !i && !b) { alert("No checkbox is checked"); return; }
  if (c) t.style.color = document.getElementById("colors").value;
  if (i) t.style.fontStyle = "italic";
  if (b) t.style.fontWeight = "bold";
}
</script>$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 15) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('a48cc0da-8ad0-5105-bf31-95dca37698ce'::uuid, 'ccfb70a1-2efa-5b71-b28d-1daac791d2f9'::uuid, $q$Form with a text box, three check boxes (Color, Italic, Bold), a select with Red/Green/Blue, and a Click button$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('1472c18d-f798-51e1-a80a-4972bc3674df'::uuid, 'ccfb70a1-2efa-5b71-b28d-1daac791d2f9'::uuid, $q$Button calls textFormat() with onclick$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('63ee9b75-c91b-5586-aed9-df7f9edb3944'::uuid, 'ccfb70a1-2efa-5b71-b28d-1daac791d2f9'::uuid, $q$Empty text: alert "Enter a text to be formatted"$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('e5b2e8cb-69ab-501c-973a-6dcd7f302715'::uuid, 'ccfb70a1-2efa-5b71-b28d-1daac791d2f9'::uuid, $q$Text but no check box: alert "No checkbox is checked"$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('e664a18c-a7e5-5665-975a-b32d8f4e2207'::uuid, 'ccfb70a1-2efa-5b71-b28d-1daac791d2f9'::uuid, $q$Italic and Bold apply fontStyle / fontWeight to the input text$q$, 1, 5) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('6ff812ea-ef29-5832-888d-1618474dca7d'::uuid, 'ccfb70a1-2efa-5b71-b28d-1daac791d2f9'::uuid, $q$Color applies the value chosen in the select list$q$, 1, 6) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('37bb3b40-2515-53a4-8dbd-299a0fb45e28'::uuid, '69f97550-5ec7-5c03-a3cd-85853404ec51'::uuid, '530363be-7720-409f-979a-2bb88b2bf7fa'::uuid, $q$I.1.a$q$, $q$For <h1> and <h2> elements, set height to 100px, width to 50%, margins to 25px, and border to 10px, solid and green.$q$, null, null, $q$h1, h2 {
  height: 100px;
  width: 50%;
  margin: 25px;
  border: 10px solid green;
}$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('f3af844c-9102-5a84-aff5-2710397e50ed'::uuid, '37bb3b40-2515-53a4-8dbd-299a0fb45e28'::uuid, $q$Selector h1, h2 (grouped)$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('9b48b6f5-c479-5e63-b63b-f15ab85244d0'::uuid, '37bb3b40-2515-53a4-8dbd-299a0fb45e28'::uuid, $q$height: 100px and width: 50%$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('9b0872a2-c905-5c00-aada-20765e505b5f'::uuid, '37bb3b40-2515-53a4-8dbd-299a0fb45e28'::uuid, $q$margin: 25px$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('34ffcfe8-c8c2-55b0-b33e-ebd8a465df29'::uuid, '37bb3b40-2515-53a4-8dbd-299a0fb45e28'::uuid, $q$border: 10px solid green$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('f008cf55-ecdb-5f2b-bc7f-01026ed1d4b6'::uuid, '69f97550-5ec7-5c03-a3cd-85853404ec51'::uuid, '530363be-7720-409f-979a-2bb88b2bf7fa'::uuid, $q$I.1.b$q$, $q$Hide the <p> element with id="para" such that it should still take up the same space as before.$q$, null, null, $q$#para {
  visibility: hidden;
}$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('c5b0135c-9901-53c7-a542-0811f771d5d8'::uuid, 'f008cf55-ecdb-5f2b-bc7f-01026ed1d4b6'::uuid, $q$ID selector #para$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('19a1518b-4d4e-5aee-b539-f05724015468'::uuid, 'f008cf55-ecdb-5f2b-bc7f-01026ed1d4b6'::uuid, $q$visibility: hidden (not display: none, because the space must stay)$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('48f8361a-aba6-52f7-9dfe-8b56552f4000'::uuid, '69f97550-5ec7-5c03-a3cd-85853404ec51'::uuid, '530363be-7720-409f-979a-2bb88b2bf7fa'::uuid, $q$I.1.c$q$, $q$Position the element with the class "topleft" 30px from the left, and 25px from the top, relative to its container.$q$, null, null, $q$.topleft {
  position: absolute;
  left: 30px;
  top: 25px;
}$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة. المقصود position: absolute جوه container عنده position: relative. لو كتبت position: relative وطلعت بيها لنفس الأرقام ممكن تتقبل، راجعها مع المحاضرة.$q$, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('af8f9ec9-d0c0-5717-8d07-318e158a1ded'::uuid, '48f8361a-aba6-52f7-9dfe-8b56552f4000'::uuid, $q$Class selector .topleft$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('115f4831-702d-52b2-8b64-d4d6a8bb12fc'::uuid, '48f8361a-aba6-52f7-9dfe-8b56552f4000'::uuid, $q$position: absolute (relative to the positioned container)$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('f7b3f0b2-6ae9-5b63-81ac-979cc2b80e9b'::uuid, '48f8361a-aba6-52f7-9dfe-8b56552f4000'::uuid, $q$left: 30px$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('3b2086b4-396f-544b-a538-f51517af8780'::uuid, '48f8361a-aba6-52f7-9dfe-8b56552f4000'::uuid, $q$top: 25px$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('7347ca3b-4f7a-52b4-a13c-c52e1ecca742'::uuid, '69f97550-5ec7-5c03-a3cd-85853404ec51'::uuid, 'ef2c50cf-c9b5-4512-81ee-c3fa40e02bc3'::uuid, $q$I.1.d$q$, $q$Change the background color, when a user hovers over p elements, with the class "highlight", to "lightblue".$q$, null, null, $q$p.highlight:hover {
  background-color: lightblue;
}$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('af55c31d-06ed-5795-8e06-113ea3a8cfeb'::uuid, '7347ca3b-4f7a-52b4-a13c-c52e1ecca742'::uuid, $q$Selects p elements with the class highlight (p.highlight)$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('62afbb28-b7e5-5616-ab5a-9af9a21dcdfd'::uuid, '7347ca3b-4f7a-52b4-a13c-c52e1ecca742'::uuid, $q$Uses the :hover pseudo-class$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('f3ad439b-1f10-5cf2-8478-6ac11178e047'::uuid, '7347ca3b-4f7a-52b4-a13c-c52e1ecca742'::uuid, $q$background-color: lightblue$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('7e9e51cc-29d2-58f7-ba15-2f3856c170c5'::uuid, '69f97550-5ec7-5c03-a3cd-85853404ec51'::uuid, '651b312c-4cbe-4fdc-8c2b-24ee7114355b'::uuid, $q$I.1.e$q$, $q$Divide the text in the <div> element with class "newspaper" into 3 columns, specify a 50px gap between the columns, and make the <h2> element, which is inside this <div> element, span across all the columns.$q$, null, null, $q$.newspaper {
  column-count: 3;
  column-gap: 50px;
}
.newspaper h2 {
  column-span: all;
}$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 5) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('df7667c3-891a-5298-8397-6b87b0bb460c'::uuid, '7e9e51cc-29d2-58f7-ba15-2f3856c170c5'::uuid, $q$column-count: 3 on .newspaper$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('eed61363-d8a4-53cc-89fe-cd854d5ac61c'::uuid, '7e9e51cc-29d2-58f7-ba15-2f3856c170c5'::uuid, $q$column-gap: 50px$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('98b08854-a2ac-5666-acce-103f4d648fa7'::uuid, '7e9e51cc-29d2-58f7-ba15-2f3856c170c5'::uuid, $q$h2 inside the div with column-span: all$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('069323ad-38b2-53d4-bd8e-4ec227d4111b'::uuid, '69f97550-5ec7-5c03-a3cd-85853404ec51'::uuid, '39b13a89-7bcf-4249-83f8-4343219f0578'::uuid, $q$I.2.a$q$, $q$Write a JavaScript for loop that will iterate from 1 to 10. For each iteration, it will check if the current number is odd or even, and display the result in <p> element with id="para" (1 is odd, 2 is even, 3 is odd, ...).$q$, null, null, $q$var out = "";
for (var i = 1; i <= 10; i++) {
  if (i % 2 == 0) {
    out += i + " is even<br>";
  } else {
    out += i + " is odd<br>";
  }
}
document.getElementById("para").innerHTML = out;$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 6) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('d1f1d260-80fe-599a-9bbb-55707c526108'::uuid, '069323ad-38b2-53d4-bd8e-4ec227d4111b'::uuid, $q$for loop from 1 to 10$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('dec5c35f-5125-5f88-ab2d-f90c5497fd72'::uuid, '069323ad-38b2-53d4-bd8e-4ec227d4111b'::uuid, $q$Odd or even check with i % 2$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('f18b6392-c24b-58c4-9a6f-7c9cb57b9547'::uuid, '069323ad-38b2-53d4-bd8e-4ec227d4111b'::uuid, $q$Builds the text for each number$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('8a3f922d-1e3d-59d1-92f2-5f85478062b4'::uuid, '069323ad-38b2-53d4-bd8e-4ec227d4111b'::uuid, $q$Displays everything in <p id="para"> (innerHTML), accumulating and not overwriting$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('8484bc43-5822-5a85-b517-d5ed4fee405e'::uuid, '69f97550-5ec7-5c03-a3cd-85853404ec51'::uuid, 'fbb339cc-7b64-4ecf-a758-d2733165a478'::uuid, $q$I.2.b$q$, $q$Write a JavaScript function, named getOptions(), that displays items of a dropdown list with id="mySelect", in an alert box.$q$, null, null, $q$function getOptions() {
  var x = document.getElementById("mySelect");
  var txt = "";
  for (var i = 0; i < x.length; i++) {
    txt += x.options[i].text + "\n";
  }
  alert(txt);
}$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 7) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('68cefb12-045c-54c3-a203-c5fa9f5cc101'::uuid, '8484bc43-5822-5a85-b517-d5ed4fee405e'::uuid, $q$Function named getOptions()$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('32b1870f-cd00-55bc-8854-0b232d18ec2e'::uuid, '8484bc43-5822-5a85-b517-d5ed4fee405e'::uuid, $q$Gets the select element by id mySelect$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('18f6f55f-f302-57f5-86f6-aa1e3a7b2556'::uuid, '8484bc43-5822-5a85-b517-d5ed4fee405e'::uuid, $q$Loops over its options (x.options / x.length)$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('9343272f-217f-5fc3-821b-8fc3d817650e'::uuid, '8484bc43-5822-5a85-b517-d5ed4fee405e'::uuid, $q$Collects each item text and shows them in alert()$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('07b32014-c2d6-50e6-a0b4-9d36985b2edf'::uuid, '69f97550-5ec7-5c03-a3cd-85853404ec51'::uuid, '59f66723-4500-4289-af08-c8f7c24f4e90'::uuid, $q$I.2.c$q$, $q$Write a JavaScript function, named Js_Style(), that changes the font, font size, and color of the <p> element with id="text" to "Times New Roman", 14px, and red, respectively, then write a code to call this function when a button is clicked.$q$, null, null, $q$<p id="text">Some text</p>
<button onclick="Js_Style()">Change style</button>
<script>
function Js_Style() {
  var p = document.getElementById("text");
  p.style.fontFamily = "Times New Roman";
  p.style.fontSize = "14px";
  p.style.color = "red";
}
</script>$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 8) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('9c3978ea-34d4-5cc1-8c07-3563a06951f6'::uuid, '07b32014-c2d6-50e6-a0b4-9d36985b2edf'::uuid, $q$Function Js_Style() gets <p id="text">$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('e7a84fcd-9aef-5af7-9b61-d99cd3cbec2e'::uuid, '07b32014-c2d6-50e6-a0b4-9d36985b2edf'::uuid, $q$fontFamily = Times New Roman$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('c2ff1042-d0da-592e-a9d7-4bada36c1283'::uuid, '07b32014-c2d6-50e6-a0b4-9d36985b2edf'::uuid, $q$fontSize = 14px$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('94b7fb91-3376-57a6-b217-960f049b1d1a'::uuid, '07b32014-c2d6-50e6-a0b4-9d36985b2edf'::uuid, $q$color = red$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('8684b975-023b-584c-be37-4374b0a2a3fb'::uuid, '07b32014-c2d6-50e6-a0b4-9d36985b2edf'::uuid, $q$Button with onclick="Js_Style()"$q$, 1, 5) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('7a6e3283-4a22-502a-8ea3-7262c4b448a7'::uuid, '69f97550-5ec7-5c03-a3cd-85853404ec51'::uuid, '961923f9-f325-4d2f-8d10-f76c6fe5a9bd'::uuid, $q$II.1$q$, $q$Create an empty iframe with height 400px and width 100%, and create an <a> element that refers to the web site "www.W3Schools.com", so that when the link is clicked, this site is opened in the iframe.$q$, null, null, $q$<iframe name="myframe" height="400px" width="100%"></iframe>
<a href="https://www.w3schools.com" target="myframe">Open W3Schools</a>$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 9) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('8c39a9bd-4693-55c4-a451-0072fc6221c0'::uuid, '7a6e3283-4a22-502a-8ea3-7262c4b448a7'::uuid, $q$<iframe> with height 400px and width 100%$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('77c6302d-6b3a-5f02-94d2-460535f860ba'::uuid, '7a6e3283-4a22-502a-8ea3-7262c4b448a7'::uuid, $q$The iframe has a name attribute$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('4447a19d-8d68-5328-b38f-2101a448cf34'::uuid, '7a6e3283-4a22-502a-8ea3-7262c4b448a7'::uuid, $q$<a href> pointing to www.W3Schools.com$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('f857814a-96fb-55c0-b957-84435a7a92cf'::uuid, '7a6e3283-4a22-502a-8ea3-7262c4b448a7'::uuid, $q$target of the link equals the iframe name$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('aaa03b74-2291-558c-a840-ca219c41ceb1'::uuid, '69f97550-5ec7-5c03-a3cd-85853404ec51'::uuid, 'fbb339cc-7b64-4ecf-a758-d2733165a478'::uuid, $q$II.2$q$, $q$Write HTML/JavaScript code to create a form, which contains a text box, a dropdown list with 3 items (Red, Green, and Blue), and a button. When text is entered in the input box, and a color is selected from the colors list, then the button is clicked, a JavaScript function named colorText() is called, which applies the selected color on the input text. Note that if no text is entered in the input box, the message "Enter a text" is displayed in an alert box.$q$, null, null, $q$<form>
  <input type="text" id="txt">
  <select id="colors">
    <option value="red">Red</option>
    <option value="green">Green</option>
    <option value="blue">Blue</option>
  </select>
  <input type="button" value="Apply" onclick="colorText()">
</form>
<script>
function colorText() {
  var t = document.getElementById("txt");
  if (t.value == "") {
    alert("Enter a text");
    return;
  }
  t.style.color = document.getElementById("colors").value;
}
</script>$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 10) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('ce09a58e-43de-51e8-b55b-c38602bbafc8'::uuid, 'aaa03b74-2291-558c-a840-ca219c41ceb1'::uuid, $q$Form with a text box, a select with Red/Green/Blue and a button$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('3d6acb1e-4650-5203-81a3-10169cf25dc7'::uuid, 'aaa03b74-2291-558c-a840-ca219c41ceb1'::uuid, $q$Button calls colorText()$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('19766a92-d526-580c-9149-eda053ac3d6b'::uuid, 'aaa03b74-2291-558c-a840-ca219c41ceb1'::uuid, $q$Empty text shows alert "Enter a text"$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('a533ab49-c15d-57ee-8e65-c06a26d667d5'::uuid, 'aaa03b74-2291-558c-a840-ca219c41ceb1'::uuid, $q$Applies the selected color to the input text$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('678cab87-049f-5e87-925f-25ea2eb75c2a'::uuid, '69f97550-5ec7-5c03-a3cd-85853404ec51'::uuid, 'fbb339cc-7b64-4ecf-a758-d2733165a478'::uuid, $q$III$q$, $q$Write HTML/JavaScript code to create a web page for courses registration. When one or more courses are selected and the button Register is clicked, a function named register() is called that creates a <p> element with id = "result" under the button, then displays the student name and the text "registered:" followed by the selected courses in the created <p> element; otherwise displays the student name and the text "registered no courses" in the created <p> element.$q$, null, null, $q$<h2>Registration Form</h2>
Student Name: <input type="text" id="sname"><br>
<input type="checkbox" name="course" value="CS101">CS101<br>
<input type="checkbox" name="course" value="CS102">CS102<br>
<input type="checkbox" name="course" value="CS103">CS103<br>
<button onclick="register()">Register</button>
<script>
function register() {
  var name = document.getElementById("sname").value;
  var boxes = document.getElementsByName("course");
  var chosen = [];
  for (var i = 0; i < boxes.length; i++) {
    if (boxes[i].checked) chosen.push(boxes[i].value);
  }
  var p = document.createElement("p");
  p.id = "result";
  if (chosen.length > 0) {
    p.innerHTML = name + " registered:<br>" + chosen.join("<br>");
  } else {
    p.innerHTML = name + " registered no courses";
  }
  document.body.appendChild(p);
}
</script>$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 11) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('810d1bb3-6370-59aa-9f86-b4f53a7606bf'::uuid, '678cab87-049f-5e87-925f-25ea2eb75c2a'::uuid, $q$Page with a name input, three course check boxes and a Register button$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('850cd5f9-be2a-59a6-8104-75b174a0cdef'::uuid, '678cab87-049f-5e87-925f-25ea2eb75c2a'::uuid, $q$Button calls register()$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('836b657b-d9aa-5660-83f9-eba142630cc8'::uuid, '678cab87-049f-5e87-925f-25ea2eb75c2a'::uuid, $q$Reads the name and the checked courses$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('9a98b7b7-35f8-5bd0-b3c5-0dc09f357fe0'::uuid, '678cab87-049f-5e87-925f-25ea2eb75c2a'::uuid, $q$Creates <p id="result"> and adds it to the page$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('0a3ba9b8-b32b-53aa-90b0-5e6fe49196e3'::uuid, '678cab87-049f-5e87-925f-25ea2eb75c2a'::uuid, $q$Courses selected: "name registered:" followed by the courses$q$, 1, 5) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('7b6c5837-3efe-5474-9155-475acb1ded82'::uuid, '678cab87-049f-5e87-925f-25ea2eb75c2a'::uuid, $q$No courses: "name registered no courses"$q$, 1, 6) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('f8db6852-bc61-5e5f-aa0b-2a21fc029f58'::uuid, '69f97550-5ec7-5c03-a3cd-85853404ec51'::uuid, 'bea0d81e-3618-4932-a770-ae99cbf52c1a'::uuid, $q$IV.1.a$q$, $q$Write a PHP script that defines an associative array $country to hold the key-value pairs: ("Egypt"-"Cairo", "Italy"-"Rome", "France"-"Paris"), then displays the country name and capital from the associative array $country as a Country / Capital table.$q$, null, null, $q$<?php
$country = array("Egypt" => "Cairo", "Italy" => "Rome", "France" => "Paris");
echo "<table><tr><th>Country</th><th>Capital</th></tr>";
foreach ($country as $name => $capital) {
  echo "<tr><td>$name</td><td>$capital</td></tr>";
}
echo "</table>";
?>$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 12) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('792ee6d2-e545-587a-8170-e1814f484fea'::uuid, 'f8db6852-bc61-5e5f-aa0b-2a21fc029f58'::uuid, $q$Associative array with the three key => value pairs$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('1e5d1b33-1003-5ec8-a3e4-2b0354316596'::uuid, 'f8db6852-bc61-5e5f-aa0b-2a21fc029f58'::uuid, $q$foreach ($country as $name => $capital)$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('bd4c8c82-61af-5155-b1f4-11f9e77250c8'::uuid, 'f8db6852-bc61-5e5f-aa0b-2a21fc029f58'::uuid, $q$Prints the country and the capital in two columns with headings Country and Capital$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('86e83db7-50d4-5124-91e9-3b7d6f34fafd'::uuid, '69f97550-5ec7-5c03-a3cd-85853404ec51'::uuid, '8fe93df2-d73d-4047-8e4a-62deb82b580b'::uuid, $q$IV.1.b$q$, $q$Assume you have already connected, with a connection $conn, to a database named Company, which contains a table called Emp. Each record in the Emp table consists of 3 fields: Name, Job, and Salary. Write PHP-MySQL code, using prepared statements, to add the following new record to the Emp table: Jim, Accountant, 1000.$q$, null, null, $q$<?php
$stmt = $conn->prepare("INSERT INTO Emp (Name, Job, Salary) VALUES (?, ?, ?)");
$stmt->bind_param("ssi", $name, $job, $salary);
$name = "Jim";
$job = "Accountant";
$salary = 1000;
$stmt->execute();
$stmt->close();
?>$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 13) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('c716fea9-17c6-5fc7-b39c-c4092b9b1372'::uuid, '86e83db7-50d4-5124-91e9-3b7d6f34fafd'::uuid, $q$prepare() with an INSERT INTO Emp (Name, Job, Salary) VALUES (?, ?, ?)$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('cb4dd499-2aba-50e4-b950-679e8b647243'::uuid, '86e83db7-50d4-5124-91e9-3b7d6f34fafd'::uuid, $q$bind_param with the right types (s, s, i)$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('e6af8dd1-0f2a-55be-b566-e36b6532d9ad'::uuid, '86e83db7-50d4-5124-91e9-3b7d6f34fafd'::uuid, $q$Sets the values Jim, Accountant, 1000$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('992e111e-cbc0-5432-aeea-eb14536727b6'::uuid, '86e83db7-50d4-5124-91e9-3b7d6f34fafd'::uuid, $q$execute()$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_questions (id, paper_id, lesson_id, number, prompt, prompt_extra, marks, model_answer, model_answer_extra, model_answer_note, sort_order) values ('450f8923-bbdd-5b91-bb84-9657493ff716'::uuid, '69f97550-5ec7-5c03-a3cd-85853404ec51'::uuid, '6e8f5516-26a2-44a0-b35e-035f1b07e5ee'::uuid, $q$IV.2$q$, $q$Write HTML/PHP code that creates a form which allows the user to enter his/her pet name and select its type (Cat, Dog, or Bird), and gets the given input from the form, then displays the entered information under the Submit button. Note that the pet name and type are required, i.e. an error message will appear next to any missing field.$q$, null, null, $q$<?php
$nameErr = $typeErr = "";
$name = $type = "";
if ($_SERVER["REQUEST_METHOD"] == "POST") {
  if (empty($_POST["pname"])) { $nameErr = "Pet name is required"; }
  else { $name = $_POST["pname"]; }
  if (empty($_POST["ptype"])) { $typeErr = "Pet type is required"; }
  else { $type = $_POST["ptype"]; }
}
?>
<p><span style="color:red">* required field</span></p>
<form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
  Pet Name: <input type="text" name="pname">
  <span style="color:red">* <?php echo $nameErr; ?></span><br>
  Pet Type:
  <input type="radio" name="ptype" value="cat">Cat
  <input type="radio" name="ptype" value="dog">Dog
  <input type="radio" name="ptype" value="bird">Bird
  <span style="color:red">* <?php echo $typeErr; ?></span><br>
  <input type="submit" value="Submit">
</form>
<h3>Pet Information:</h3>
<?php
echo "Pet Name: " . $name . "<br>Pet Type: " . $type;
?>$q$, null, $q$الورقة رسمية لكن مفيش مفتاح إجابة من الدكتور في الملف. الإجابة النموذجية مكتوبة من عندنا، راجعها مع المحاضرة.$q$, 14) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('b010b7bc-2cd9-57b9-a549-01d57239c233'::uuid, '450f8923-bbdd-5b91-bb84-9657493ff716'::uuid, $q$Form with method post, a text input for the pet name and radio buttons for Cat, Dog, Bird$q$, 1, 1) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('52ca0fc2-85af-5b32-84a3-95b1020da74e'::uuid, '450f8923-bbdd-5b91-bb84-9657493ff716'::uuid, $q$Submit button$q$, 1, 2) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('4fbd123f-a007-5474-b5d8-ed5d51e9a46e'::uuid, '450f8923-bbdd-5b91-bb84-9657493ff716'::uuid, $q$PHP reads $_POST and checks each required field with empty()$q$, 1, 3) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('99c82ef9-a8ce-572f-9bc9-aef1aef12aa7'::uuid, '450f8923-bbdd-5b91-bb84-9657493ff716'::uuid, $q$Error message printed next to the missing field$q$, 1, 4) on conflict (id) do nothing;
insert into public.written_checkpoints (id, question_id, label, weight, sort_order) values ('bd138569-54ff-5c79-bf3a-6da6b48530c7'::uuid, '450f8923-bbdd-5b91-bb84-9657493ff716'::uuid, $q$Pet name and type displayed under the form$q$, 1, 5) on conflict (id) do nothing;
commit;
