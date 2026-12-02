export interface ExampleCheck {
  re: string;
  label: string;
  min?: number;
}

export interface WebExample {
  id: string;
  title: string;
  task: string;
  html: string;
  css: string;
  js: string;
  solution: { html: string; css: string; js: string };
  checks: ExampleCheck[];
}

export const WEB_EXAMPLES: WebExample[] = [
  {
    id: "semantic",
    title: "مثال ١ · عناصر دلالية",
    task:
      "اعمل صفحة فيها: header فيه h1 بعنوان My Blog، وnav فيه 3 روابط، وmain فيه section فيه h2 وفقرة، وfooter فيه سطر Copyright. استخدم العناصر الدلالية (header/nav/main/section/footer) مش div.",
    html: "<!-- اكتب الصفحة هنا -->",
    css: "",
    js: "",
    solution: {
      html: `<header>
  <h1>My Blog</h1>
</header>

<nav>
  <a href="/">Home</a>
  <a href="/posts">Posts</a>
  <a href="/about">About</a>
</nav>

<main>
  <section>
    <h2>First post</h2>
    <p>This is the first post on my blog.</p>
  </section>
</main>

<footer>
  <p>Copyright 2026</p>
</footer>`,
      css: `body { font-family: sans-serif; margin: 16px; }
nav a { margin-right: 12px; }`,
      js: "",
    },
    checks: [
      { re: "<header", label: "header" },
      { re: "<nav", label: "nav" },
      { re: "<main", label: "main" },
      { re: "<section", label: "section" },
      { re: "<footer", label: "footer" },
      { re: "<h1", label: "h1" },
      { re: "<h2", label: "h2" },
      { re: "<a ", label: "روابط", min: 3 },
    ],
  },
  {
    id: "table",
    title: "مثال ٢ · جدول بتلوّن",
    task:
      "اعمل جدول فيه thead بأعمدة Name وGrade، وtbody فيه 3 صفوف. خلّي حدود الخلايا 1px، وخلي لون الصف يتغير لما الماوس يقف عليه باستخدام :hover.",
    html: "<!-- اكتب الجدول هنا -->",
    css: "",
    js: "",
    solution: {
      html: `<table>
  <thead>
    <tr><th>Name</th><th>Grade</th></tr>
  </thead>
  <tbody>
    <tr><td>Mona</td><td>88</td></tr>
    <tr><td>Ali</td><td>40</td></tr>
    <tr><td>Sara</td><td>95</td></tr>
  </tbody>
</table>`,
      css: `table { border-collapse: collapse; font-family: sans-serif; }
th, td { border: 1px solid #999; padding: 8px 14px; }
tbody tr:hover { background: #eef2f9; }`,
      js: "",
    },
    checks: [
      { re: "<table", label: "table" },
      { re: "<thead", label: "thead" },
      { re: "<tbody", label: "tbody" },
      { re: "<tr", label: "3 صفوف", min: 4 },
      { re: ":hover", label: ":hover" },
      { re: "border:\\s*1px", label: "border 1px" },
    ],
  },
  {
    id: "form",
    title: "مثال ٣ · فورم بتحقق",
    task:
      "اعمل فورم فيه input للاسم وinput للبريد (type=email) وزر Submit. في JS: امنع الـsubmit الافتراضي، ولو الاسم فاضي اعرض رسالة خطأ، ولو البريد مش فيه @ اعرض رسالة، ولو الاتنين تمام اعرض رسالة نجاح.",
    html: "<!-- اكتب الفورم هنا -->",
    css: "",
    js: "",
    solution: {
      html: `<form id="f">
  <input id="name" placeholder="Name">
  <input id="mail" type="email" placeholder="Email">
  <button type="submit">Submit</button>
</form>
<p id="msg"></p>`,
      css: `input, button { padding: 6px 10px; margin-right: 6px; }
#msg { font-family: sans-serif; font-size: 14px; }`,
      js: `document.getElementById("f").addEventListener("submit", function (e) {
  e.preventDefault();
  var name = document.getElementById("name").value.trim();
  var mail = document.getElementById("mail").value.trim();
  var msg = document.getElementById("msg");

  if (name === "") {
    msg.style.color = "red";
    msg.textContent = "Name is required";
    return;
  }
  if (mail.indexOf("@") === -1) {
    msg.style.color = "red";
    msg.textContent = "Email is not valid";
    return;
  }
  msg.style.color = "green";
  msg.textContent = "Welcome " + name;
});`,
    },
    checks: [
      { re: "<form", label: "form" },
      { re: "type=[\"']email[\"']", label: "input email" },
      { re: "addEventListener", label: "addEventListener" },
      { re: "preventDefault", label: "preventDefault" },
      { re: "textContent|innerHTML", label: "عرض الرسالة" },
      { re: "@", label: "التحقق من @" },
    ],
  },
  {
    id: "click",
    title: "مثال ٤ · زرار وحدث",
    task:
      "اعمل زرار مكتوب عليه Change color. لما تدوس عليه بدّل لون خلفية الصفحة بين #ffffff و#222222 (toggle) وغير لون النص حسب الخلفية.",
    html: "<!-- اكتب الزرار هنا -->",
    css: "",
    js: "",
    solution: {
      html: `<button id="btn">Change color</button>`,
      css: `body { font-family: sans-serif; padding: 20px; transition: background 0.2s; }
button { padding: 8px 14px; }`,
      js: `var dark = false;

document.getElementById("btn").addEventListener("click", function () {
  dark = !dark;
  document.body.style.backgroundColor = dark ? "#222222" : "#ffffff";
  document.body.style.color = dark ? "#ffffff" : "#000000";
});`,
    },
    checks: [
      { re: "<button", label: "button" },
      { re: "addEventListener", label: "addEventListener" },
      { re: "click", label: "حدث click" },
      { re: "backgroundColor", label: "تغيير الخلفية" },
      { re: "#222222|#222", label: "اللون الغامق" },
    ],
  },
  {
    id: "property",
    title: "مثال ٥ · خاصية وستايل",
    task:
      "حط صورة img، وتحت منها زرارين: واحد يكبّر الصورة (width = 300px) والتاني يصغّرها (width = 120px). غيّر الستايل من الـJS (مش بالـCSS)، وغيّر كمان خاصية alt.",
    html: "<!-- اكتب الصورة والأزرار هنا -->",
    css: "",
    js: "",
    solution: {
      html: `<img id="pic" src="https://picsum.photos/200" alt="sample" width="200">
<p>
  <button id="big">Bigger</button>
  <button id="small">Smaller</button>
</p>`,
      css: `body { font-family: sans-serif; padding: 16px; }
button { padding: 6px 12px; margin-right: 6px; }`,
      js: `var pic = document.getElementById("pic");

document.getElementById("big").addEventListener("click", function () {
  pic.style.width = "300px";
  pic.alt = "large image";
});

document.getElementById("small").addEventListener("click", function () {
  pic.style.width = "120px";
  pic.alt = "small image";
});`,
    },
    checks: [
      { re: "<img", label: "img" },
      { re: "style\\.width", label: "style.width من JS" },
      { re: "300", label: "300px" },
      { re: "120", label: "120px" },
      { re: "addEventListener", label: "addEventListener" },
      { re: "\\.alt", label: "تغيير alt" },
    ],
  },
  {
    id: "list",
    title: "مثال ٦ · قائمة وروابط",
    task:
      "اعمل صورة فوق، وتحتها قائمة ul فيها 3 عناصر، كل عنصر فيه رابط a بيفتح في تاب جديد (target=\"_blank\"). شيل الخط اللي تحت الروابط وغيّر لونها.",
    html: "<!-- اكتب هنا -->",
    css: "",
    js: "",
    solution: {
      html: `<img src="https://picsum.photos/240/120" alt="banner">

<ul>
  <li><a href="https://developer.mozilla.org" target="_blank">MDN</a></li>
  <li><a href="https://www.w3schools.com" target="_blank">W3Schools</a></li>
  <li><a href="https://css-tricks.com" target="_blank">CSS-Tricks</a></li>
</ul>`,
      css: `body { font-family: sans-serif; padding: 16px; }
a { color: #3347c9; text-decoration: none; }
a:hover { text-decoration: underline; }`,
      js: "",
    },
    checks: [
      { re: "<img", label: "img" },
      { re: "<ul", label: "ul" },
      { re: "<li", label: "3 عناصر", min: 3 },
      { re: "target=[\"']_blank[\"']", label: "target=_blank" },
      { re: "text-decoration:\\s*none", label: "شيل الخط" },
      { re: "color:", label: "لون الروابط" },
    ],
  },
  {
    id: "box",
    title: "مثال ٧ · Box model",
    task:
      "اعمل div بالكلاس card: padding 20px، border 1px solid، border-radius 10px، margin-bottom 12px. وجواه span بالكلاس badge محدد position: absolute في الركن العلوي اليمين (والكارت position: relative).",
    html: "<!-- اكتب الكارت هنا -->",
    css: "",
    js: "",
    solution: {
      html: `<div class="card">
  <span class="badge">New</span>
  <h3>Card title</h3>
  <p>Some text inside the card.</p>
</div>`,
      css: `body { font-family: sans-serif; padding: 16px; }
.card {
  position: relative;
  padding: 20px;
  border: 1px solid #cbd5e1;
  border-radius: 10px;
  margin-bottom: 12px;
}
.badge {
  position: absolute;
  top: 8px;
  right: 8px;
  background: #3347c9;
  color: #fff;
  border-radius: 999px;
  padding: 2px 8px;
  font-size: 12px;
}`,
      js: "",
    },
    checks: [
      { re: "class=[\"']card[\"']", label: "div.card" },
      { re: "padding:\\s*20px", label: "padding 20px" },
      { re: "border:\\s*1px", label: "border 1px" },
      { re: "border-radius:\\s*10px", label: "border-radius 10px" },
      { re: "position:\\s*relative", label: "position relative" },
      { re: "position:\\s*absolute", label: "position absolute" },
      { re: "top:", label: "top" },
      { re: "right:", label: "right" },
    ],
  },
];
