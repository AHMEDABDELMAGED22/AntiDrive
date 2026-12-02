"use client";

import { useMemo, useState } from "react";
import { cn } from "@/lib/utils";

interface Check {
  re: string;
  label: string;
  min?: number;
}

interface Step {
  id: string;
  title: string;
  goal: string;
  starter: { html: string; css: string; js: string };
  solution: { html: string; css: string; js: string };
  checks: Check[];
}

const HTML_1 = `<div class="app">
  <h1>Student Grades</h1>

  <form id="form">
    <input id="name" placeholder="Student name" autocomplete="off">
    <input id="grade" type="number" placeholder="Grade" min="0" max="100">
    <button type="submit">Add</button>
  </form>

  <p id="msg"></p>
  <ul id="list"></ul>
  <p id="stats"></p>
</div>`;

const HTML_SEARCH = `<div class="app">
  <h1>Student Grades</h1>

  <form id="form">
    <input id="name" placeholder="Student name" autocomplete="off">
    <input id="grade" type="number" placeholder="Grade" min="0" max="100">
    <button type="submit">Add</button>
  </form>

  <input id="search" placeholder="Search by name...">

  <p id="msg"></p>
  <ul id="list"></ul>
  <p id="stats"></p>
</div>`;

const CSS_2 = `body {
  margin: 0;
  padding: 24px;
  background: #0f172a;
  font-family: sans-serif;
}
.app {
  max-width: 420px;
  background: #fff;
  border-radius: 14px;
  padding: 20px;
}
h1 { margin: 0 0 16px; font-size: 20px; color: #0f172a; }
form { display: flex; gap: 8px; flex-wrap: wrap; }
input {
  flex: 1;
  min-width: 110px;
  padding: 8px 10px;
  border: 1px solid #cbd5e1;
  border-radius: 8px;
  font-size: 14px;
}
button {
  padding: 8px 14px;
  border: 0;
  border-radius: 8px;
  background: #3347c9;
  color: #fff;
  font-size: 14px;
  cursor: pointer;
}
#msg { color: #c9304b; font-size: 13px; min-height: 18px; margin: 8px 0 0; }
ul { list-style: none; padding: 0; margin: 12px 0 0; }
li {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 8px 10px;
  border-bottom: 1px solid #e2e8f0;
  font-size: 14px;
}
#stats { margin: 12px 0 0; font-size: 13px; color: #475569; }`;

const CSS_5 = CSS_2 + `
li.hover { background: #eef2f9; }
.pass {
  background: #dcfce7;
  color: #166534;
  border-radius: 999px;
  padding: 2px 8px;
  font-size: 12px;
}
.fail {
  background: #fee2e2;
  color: #991b1b;
  border-radius: 999px;
  padding: 2px 8px;
  font-size: 12px;
}
li span.name { flex: 1; }
.del {
  background: transparent;
  color: #94a3b8;
  padding: 0 6px;
  font-size: 16px;
}`;

const JS_3 = `var students = [];

var form = document.getElementById("form");

form.addEventListener("submit", function (e) {
  e.preventDefault();

  var name = document.getElementById("name").value.trim();
  var grade = Number(document.getElementById("grade").value);
  var msg = document.getElementById("msg");

  if (name === "") {
    msg.textContent = "Name is required";
    return;
  }
  if (isNaN(grade) || grade < 0 || grade > 100) {
    msg.textContent = "Grade must be between 0 and 100";
    return;
  }

  msg.textContent = "";
  students.push({ name: name, grade: grade });
  render();
  form.reset();
});

function render() {
  var list = document.getElementById("list");
  list.innerHTML = "";

  for (var i = 0; i < students.length; i++) {
    var li = document.createElement("li");
    li.textContent = students[i].name + " - " + students[i].grade;
    list.appendChild(li);
  }
}

render();`;

const JS_4 = `var students = [];

var form = document.getElementById("form");

form.addEventListener("submit", function (e) {
  e.preventDefault();

  var name = document.getElementById("name").value.trim();
  var grade = Number(document.getElementById("grade").value);
  var msg = document.getElementById("msg");

  if (name === "") {
    msg.textContent = "Name is required";
    return;
  }
  if (isNaN(grade) || grade < 0 || grade > 100) {
    msg.textContent = "Grade must be between 0 and 100";
    return;
  }

  msg.textContent = "";
  students.push({ name: name, grade: grade });
  render();
  form.reset();
});

function render() {
  var list = document.getElementById("list");
  list.innerHTML = "";

  students.forEach(function (s) {
    var li = document.createElement("li");

    var label = document.createElement("span");
    label.className = "name";
    label.textContent = s.name + " - " + s.grade;
    li.appendChild(label);

    var badge = document.createElement("span");
    badge.textContent = s.grade >= 50 ? "Pass" : "Fail";
    badge.classList.add(s.grade >= 50 ? "pass" : "fail");
    li.appendChild(badge);

    list.appendChild(li);
  });

  var total = 0;
  students.forEach(function (s) { total += s.grade; });
  var avg = students.length ? (total / students.length).toFixed(1) : "0.0";

  var stats = document.getElementById("stats");
  stats.textContent = students.length + " students - average " + avg;
  stats.style.color = avg >= 50 ? "#166534" : "#991b1b";
}

render();`;

const JS_5 = `var students = [];

var form = document.getElementById("form");
var search = document.getElementById("search");

form.addEventListener("submit", function (e) {
  e.preventDefault();

  var name = document.getElementById("name").value.trim();
  var grade = Number(document.getElementById("grade").value);
  var msg = document.getElementById("msg");

  if (name === "") {
    msg.textContent = "Name is required";
    return;
  }
  if (isNaN(grade) || grade < 0 || grade > 100) {
    msg.textContent = "Grade must be between 0 and 100";
    return;
  }

  msg.textContent = "";
  students.push({ name: name, grade: grade });
  render();
  form.reset();
});

search.addEventListener("input", function () {
  render();
});

function render() {
  var list = document.getElementById("list");
  list.innerHTML = "";

  var word = search.value.toLowerCase();

  students.forEach(function (s) {
    if (s.name.toLowerCase().indexOf(word) === -1) return;

    var li = document.createElement("li");

    var label = document.createElement("span");
    label.className = "name";
    label.textContent = s.name + " - " + s.grade;
    li.appendChild(label);

    var badge = document.createElement("span");
    badge.textContent = s.grade >= 50 ? "Pass" : "Fail";
    badge.classList.add(s.grade >= 50 ? "pass" : "fail");
    li.appendChild(badge);

    var del = document.createElement("button");
    del.className = "del";
    del.textContent = "x";
    del.addEventListener("click", function () {
      var pos = students.indexOf(s);
      if (pos > -1) students.splice(pos, 1);
      render();
    });
    li.appendChild(del);

    li.addEventListener("mouseover", function () {
      li.classList.add("hover");
    });
    li.addEventListener("mouseout", function () {
      li.classList.remove("hover");
    });

    list.appendChild(li);
  });

  var total = 0;
  students.forEach(function (s) { total += s.grade; });
  var avg = students.length ? (total / students.length).toFixed(1) : "0.0";

  var stats = document.getElementById("stats");
  stats.textContent = students.length + " students - average " + avg;
  stats.style.color = avg >= 50 ? "#166534" : "#991b1b";
}

render();`;

const STEPS: Step[] = [
  {
    id: "s1",
    title: "الخطوة ١ · الهيكل HTML",
    goal:
      "المشروع: سجل درجات الطلاب. اكتب الهيكل بس: عنوان، فورم فيه input للاسم وinput للدرجة وزر Add، مكان للرسالة، قائمة ul، وسطر للإحصائيات. لازم تحط id لكل عنصر لأن الـJS هيستخدمها.",
    starter: {
      html: `<!-- اكتب الهيكل هنا -->
<div class="app">
  <h1>Student Grades</h1>
</div>`,
      css: "",
      js: "",
    },
    solution: { html: HTML_1, css: "", js: "" },
    checks: [
      { re: "<form", label: "form" },
      { re: "id=[\"']name[\"']", label: "input#name" },
      { re: "id=[\"']grade[\"']", label: "input#grade" },
      { re: "type=[\"']submit[\"']|<button", label: "زر الإضافة" },
      { re: "id=[\"']list[\"']", label: "ul#list" },
      { re: "id=[\"']stats[\"']", label: "سطر الإحصائيات" },
    ],
  },
  {
    id: "s2",
    title: "الخطوة ٢ · التنسيق CSS",
    goal:
      "ظبّط الشكل: كارت أبيض على خلفية غامقة (border-radius + padding)، الفورم في سطر واحد، والقائمة من غير نقط مع خط فاصل بين الصفوف. المعاينة بتتحدث فورًا.",
    starter: {
      html: HTML_1,
      css: `body {
  /* اكتب الخلفية والخط */
}

.app {
  /* كارت أبيض بحواف دائرية */
}

li {
  /* صف مرن مع خط فاصل */
}`,
      js: "",
    },
    solution: { html: HTML_1, css: CSS_2, js: "" },
    checks: [
      { re: "border-radius", label: "border-radius" },
      { re: "padding", label: "padding" },
      { re: "display:\\s*flex", label: "display:flex" },
      { re: "list-style:\\s*none", label: "list-style: none" },
      { re: "border-bottom", label: "خط فاصل" },
    ],
  },
  {
    id: "s3",
    title: "الخطوة ٣ · DOM: إنشاء وإضافة",
    goal:
      "دي قلب العملي. امسك الفورم بـgetElementById، امنع الـsubmit الافتراضي بـpreventDefault، اتحقق من المدخلات، وبعدين اعمل عنصر جديد بـcreateElement وضيفه للصفحة بـappendChild. لاحظ إننا بنعيد رسم القائمة من المصفوفة كل مرة.",
    starter: {
      html: HTML_1,
      css: CSS_2,
      js: `var students = [];

var form = document.getElementById("form");

form.addEventListener("submit", function (e) {
  // 1) امنع الـsubmit الافتراضي
  // 2) هات الاسم والدرجة واتحقق منهم
  // 3) ضيف الطالب في المصفوفة ونادي render()
});

function render() {
  var list = document.getElementById("list");
  // 4) امسح القائمة القديمة
  // 5) لكل طالب: createElement("li") وحط النص بـtextContent
  // 6) appendChild على القائمة
}

render();`,
    },
    solution: { html: HTML_1, css: CSS_2, js: JS_3 },
    checks: [
      { re: "addEventListener\\([\"']submit", label: "حدث submit" },
      { re: "preventDefault", label: "preventDefault" },
      { re: "createElement", label: "createElement" },
      { re: "appendChild", label: "appendChild" },
      { re: "textContent", label: "textContent" },
      { re: "innerHTML\\s*=\\s*[\"']{2}", label: "تفريغ القائمة" },
    ],
  },
  {
    id: "s4",
    title: "الخطوة ٤ · الكلاسات والستايل",
    goal:
      "ضيف لكل صف شارة Pass/Fail، وغيّر لونها بالكلاس (classList.add) مش بالستايل المباشر. وفي الآخر احسب المتوسط واكتبه في #stats وغيّر لونه بـstyle.color.",
    starter: {
      html: HTML_1,
      css: CSS_5,
      js: JS_3,
    },
    solution: { html: HTML_1, css: CSS_5, js: JS_4 },
    checks: [
      { re: "classList\\.add|className", label: "classList.add" },
      { re: "classList\\.add\\([^)]*pass|[\"']pass[\"']", label: "كلاس pass" },
      { re: "style\\.color|style\\[", label: "style من الـJS" },
      { re: "toFixed", label: "المتوسط" },
      { re: "createElement", label: "createElement" },
    ],
  },
  {
    id: "s5",
    title: "الخطوة ٥ · الأحداث",
    goal:
      "كمّل المشروع بثلاث أحداث: زر حذف لكل صف (click → splice + remove)، مربع بحث بيفلتر القائمة وهو بتكتب (input)، وتظليل الصف لما الماوس يقف عليه (mouseover وmouseout بالكلاس hover).",
    starter: {
      html: HTML_SEARCH,
      css: CSS_5,
      js: JS_4,
    },
    solution: { html: HTML_SEARCH, css: CSS_5, js: JS_5 },
    checks: [
      { re: "[\"']click[\"']", label: "حدث click" },
      { re: "[\"']input[\"']", label: "حدث input" },
      { re: "[\"']mouseover[\"']", label: "حدث mouseover" },
      { re: "[\"']mouseout[\"']", label: "حدث mouseout" },
      { re: "splice|remove\\(\\)|removeChild", label: "حذف العنصر" },
      { re: "classList\\.(add|remove)", label: "تغيير الكلاس" },
    ],
  },
];

type FileTab = "html" | "css" | "js";

export function WebProject() {
  const [step, setStep] = useState(STEPS[0]);
  const [tab, setTab] = useState<FileTab>("html");
  const [html, setHtml] = useState(STEPS[0].starter.html);
  const [css, setCss] = useState(STEPS[0].starter.css);
  const [js, setJs] = useState(STEPS[0].starter.js);

  const pick = (s: Step) => {
    setStep(s);
    setHtml(s.starter.html);
    setCss(s.starter.css);
    setJs(s.starter.js);
    setTab("html");
  };

  const doc = useMemo(
    () =>
      `<!DOCTYPE html><html><head><meta charset="utf-8"><style>${css}</style></head><body>${html}<script>${js}<\/script></body></html>`,
    [html, css, js]
  );

  const combined = `${html}\n${css}\n${js}`;
  const results = step.checks.map((c) => {
    const m = combined.match(new RegExp(c.re, "gi"));
    return { label: c.label, ok: (m ? m.length : 0) >= (c.min ?? 1) };
  });
  const done = results.filter((r) => r.ok).length;

  const value = tab === "html" ? html : tab === "css" ? css : js;
  const setValue = tab === "html" ? setHtml : tab === "css" ? setCss : setJs;

  return (
    <div className="space-y-4">
      <div className="flex flex-wrap gap-2">
        {STEPS.map((s) => (
          <button
            key={s.id}
            onClick={() => pick(s)}
            className={cn(
              "rounded-xl border px-3 py-2 text-xs font-medium",
              step.id === s.id
                ? "border-sky-500/50 bg-sky-500/15 text-sky-200"
                : "border-zinc-800 bg-zinc-950/40 text-zinc-400"
            )}
          >
            {s.title}
          </button>
        ))}
      </div>

      <div className="rounded-2xl border border-sky-500/25 bg-sky-500/5 p-3">
        <div className="text-[11px] font-semibold uppercase tracking-wide text-sky-300">المطلوب في الخطوة</div>
        <p className="mt-1 text-xs leading-6 text-zinc-200">{step.goal}</p>
      </div>

      <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-3">
        <div className="mb-2 flex items-center justify-between">
          <div className="flex gap-1.5">
            {(["html", "css", "js"] as FileTab[]).map((t) => (
              <button
                key={t}
                onClick={() => setTab(t)}
                className={cn(
                  "rounded-lg px-2.5 py-1 text-[11px] font-semibold uppercase tracking-wide",
                  tab === t ? "bg-zinc-700/70 text-white" : "text-zinc-500 hover:text-zinc-300"
                )}
              >
                {t}
              </button>
            ))}
          </div>
          <div className="flex items-center gap-2">
            <button
              onClick={() => {
                setHtml(step.solution.html);
                setCss(step.solution.css);
                setJs(step.solution.js);
              }}
              className="whitespace-nowrap rounded-lg border border-sky-500/40 bg-sky-500/10 px-2.5 py-1 text-[11px] text-sky-200"
            >
              شوف الحل
            </button>
            <button onClick={() => pick(step)} className="text-[11px] text-zinc-500 hover:text-zinc-300">
              رجّع البداية
            </button>
          </div>
        </div>
        <textarea
          value={value}
          onChange={(e) => setValue(e.target.value)}
          spellCheck={false}
          dir="ltr"
          className="h-52 w-full resize-y rounded-xl border border-zinc-800 bg-zinc-950 p-3 font-mono text-[12px] leading-5 text-zinc-200 outline-none focus:border-sky-500"
        />
      </div>

      <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-3">
        <div className="mb-2 flex items-center justify-between">
          <h3 className="text-xs font-semibold text-white">بنود المطلوب</h3>
          <span className="text-[11px] text-zinc-400">{done} / {results.length}</span>
        </div>
        <ul className="grid grid-cols-2 gap-1.5">
          {results.map((r) => (
            <li
              key={r.label}
              className={cn(
                "flex items-center gap-1.5 rounded-lg border px-2 py-1 text-[11px]",
                r.ok ? "border-emerald-500/30 bg-emerald-500/10 text-emerald-300" : "border-zinc-800 bg-zinc-950/40 text-zinc-500"
              )}
            >
              <span>{r.ok ? "✓" : "○"}</span>
              <span dir="auto">{r.label}</span>
            </li>
          ))}
        </ul>
      </div>

      <div className="overflow-hidden rounded-2xl border border-zinc-800">
        <div className="flex items-center justify-between bg-zinc-900 px-3 py-2">
          <span className="text-[11px] text-zinc-400">Live preview</span>
          <span className="text-[11px] text-zinc-500">{step.title}</span>
        </div>
        <iframe title="web project preview" srcDoc={doc} sandbox="allow-scripts" className="h-64 w-full bg-white" />
      </div>

      <p className="text-xs leading-6 text-zinc-500">
        اكتب الكود بنفسك في المحرر — المعاينة بتشغّل كودك فعليًا جوه إطار معزول، فالإضافة والحذف والفلترة والكلاسات
        كله بيحصل حقيقي. لو وقفت، اضغط "شوف الحل" وقارن.
      </p>
    </div>
  );
}
