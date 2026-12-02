"use client";

import { useMemo, useState } from "react";
import { cn } from "@/lib/utils";

interface Step {
  id: string;
  title: string;
  goal: string;
  html: string;
  css: string;
  js: string;
  php?: string;
  server?: { request: string; status: string; body: string };
}

const S1_HTML = `<div class="app">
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

const S2_CSS = `body {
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
  min-width: 120px;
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
  justify-content: space-between;
  padding: 8px 10px;
  border-bottom: 1px solid #e2e8f0;
  font-size: 14px;
}
#stats { margin: 12px 0 0; font-size: 13px; color: #475569; }`;

const S3_JS = `var students = [];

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
    li.textContent = s.name + " — " + s.grade;
    list.appendChild(li);
  });
}

render();`;

const S4_JS = `var students = [];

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

  students.forEach(function (s, i) {
    var li = document.createElement("li");

    var label = document.createElement("span");
    label.textContent = s.name + " — " + s.grade;
    li.appendChild(label);

    var badge = document.createElement("span");
    badge.className = s.grade >= 50 ? "pass" : "fail";
    badge.textContent = s.grade >= 50 ? "Pass" : "Fail";
    li.appendChild(badge);

    var del = document.createElement("button");
    del.textContent = "×";
    del.className = "del";
    del.addEventListener("click", function () {
      students.splice(i, 1);
      render();
    });
    li.appendChild(del);

    list.appendChild(li);
  });

  var total = 0;
  for (var i = 0; i < students.length; i++) total += students[i].grade;
  var avg = students.length ? (total / students.length).toFixed(1) : "0.0";

  document.getElementById("stats").textContent =
    students.length + " students · average " + avg;
}

render();`;

const S4_CSS = S2_CSS + `
.pass {
  background: #dcfce7;
  color: #166534;
  border-radius: 999px;
  padding: 2px 8px;
  font-size: 12px;
  margin-left: auto;
  margin-right: 8px;
}
.fail {
  background: #fee2e2;
  color: #991b1b;
  border-radius: 999px;
  padding: 2px 8px;
  font-size: 12px;
  margin-left: auto;
  margin-right: 8px;
}
.del {
  background: transparent;
  color: #94a3b8;
  padding: 0 6px;
  font-size: 16px;
}`;

const PHP = `<?php
// save.php — بيستقبل بيانات الطالب ويحفظها في ملف grades.json

$data = json_decode(file_get_contents("php://input"), true);

$name  = trim($data["name"] ?? "");
$grade = (int) ($data["grade"] ?? -1);

if ($name === "" || $grade < 0 || $grade > 100) {
    http_response_code(400);
    echo json_encode(["ok" => false, "error" => "Invalid data"]);
    exit;
}

$file   = "grades.json";
$grades = file_exists($file) ? json_decode(file_get_contents($file), true) : [];
$grades[] = ["name" => $name, "grade" => $grade];

file_put_contents($file, json_encode($grades));

echo json_encode(["ok" => true, "count" => count($grades)]);`;

const S5_JS = `// في السيرفر الحقيقي: بدل ما تحفظ في مصفوفة جوه الصفحة، ابعت البيانات لـsave.php
form.addEventListener("submit", function (e) {
  e.preventDefault();

  fetch("save.php", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ name: name, grade: grade })
  })
    .then(function (res) { return res.json(); })
    .then(function (data) {
      if (!data.ok) {
        msg.textContent = data.error;
        return;
      }
      students.push({ name: name, grade: grade });
      render();
      form.reset();
    });
});`;

const STEPS: Step[] = [
  {
    id: "s1",
    title: "١) الهيكل HTML",
    goal:
      "المشروع كله: سجل درجات الطلاب. في الخطوة دي اكتب الهيكل بس: عنوان، فورم فيه اسم ودرجة وزر Add، مكان للرسايل، قائمة، وسطر للإحصائيات. لسه مفيش تنسيق ولا وظائف.",
    html: S1_HTML,
    css: "",
    js: "",
  },
  {
    id: "s2",
    title: "٢) التنسيق CSS",
    goal:
      "ظبّط الشكل: كارت أبيض على خلفية غامقة، الفورم في سطر واحد، والقائمة من غير نقط. المعاينة بتتحدث فورًا — جرّب تغيّر لون الزر.",
    html: S1_HTML,
    css: S2_CSS,
    js: "",
  },
  {
    id: "s3",
    title: "٣) الإضافة والتحقق JS",
    goal:
      "خُد قيم الفورم، اتحقق منها (الاسم مش فاضي، الدرجة من 0 لـ100)، ضيفها في مصفوفة، واعرضها في القائمة. لاحظ e.preventDefault عشان الصفحة ما تعملش reload.",
    html: S1_HTML,
    css: S2_CSS,
    js: S3_JS,
  },
  {
    id: "s4",
    title: "٤) التكامل: شارات + متوسط + حذف",
    goal:
      "كمّل المشروع: شارة Pass/Fail لكل طالب حسب الدرجة، المتوسط في آخر الصفحة، وزر × يمسح الطالب ويعيد الرسم. جرّب ضيف 3 طلاب وشوف المتوسط بيتغير.",
    html: S1_HTML,
    css: S4_CSS,
    js: S4_JS,
  },
  {
    id: "s5",
    title: "٥) الجزء اللي محتاج سيرفر",
    goal:
      "نفس المشروع على سيرفر حقيقي: الصفحة بتبعت البيانات بـfetch لـsave.php، والـPHP بيتحقق منها ويحفظها في grades.json ويرجّع JSON. الكود تحت هو اللي بيتنفذ على السيرفر — مش بيشتغل جوه المتصفح.",
    html: S1_HTML,
    css: S4_CSS,
    js: S5_JS,
    php: PHP,
    server: {
      request: `POST /save.php\n{ "name": "Mona", "grade": 88 }`,
      status: "200 OK · application/json",
      body: `{ "ok": true, "count": 3 }`,
    },
  },
];

type FileTab = "html" | "css" | "js" | "php";

export function WebProject() {
  const [step, setStep] = useState(STEPS[0]);
  const [tab, setTab] = useState<FileTab>("html");
  const [html, setHtml] = useState(STEPS[0].html);
  const [css, setCss] = useState(STEPS[0].css);
  const [js, setJs] = useState(STEPS[0].js);

  const pick = (s: Step) => {
    setStep(s);
    setHtml(s.html);
    setCss(s.css);
    setJs(s.js);
    setTab("html");
  };

  const doc = useMemo(
    () =>
      `<!DOCTYPE html><html><head><meta charset="utf-8"><style>${css}</style></head><body>${html}<script>${js}<\/script></body></html>`,
    [html, css, js]
  );

  const files: FileTab[] = step.php ? ["html", "css", "js", "php"] : ["html", "css", "js"];
  const value = tab === "html" ? html : tab === "css" ? css : tab === "js" ? js : step.php ?? "";
  const setValue =
    tab === "html" ? setHtml : tab === "css" ? setCss : tab === "js" ? setJs : () => undefined;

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

      <p className="text-xs leading-6 text-zinc-400">{step.goal}</p>

      <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-3">
        <div className="mb-2 flex items-center justify-between">
          <div className="flex gap-1.5">
            {files.map((f) => (
              <button
                key={f}
                onClick={() => setTab(f)}
                className={cn(
                  "rounded-lg px-2.5 py-1 text-[11px] font-semibold uppercase tracking-wide",
                  tab === f ? "bg-zinc-700/70 text-white" : "text-zinc-500 hover:text-zinc-300"
                )}
              >
                {f}
              </button>
            ))}
          </div>
          <button onClick={() => pick(step)} className="text-[11px] text-zinc-500 hover:text-zinc-300">
            رجّع البداية
          </button>
        </div>
        <textarea
          value={value}
          onChange={(e) => setValue(e.target.value)}
          readOnly={tab === "php"}
          spellCheck={false}
          dir="ltr"
          className={cn(
            "h-52 w-full resize-y rounded-xl border border-zinc-800 bg-zinc-950 p-3 font-mono text-[12px] leading-5 outline-none",
            tab === "php" ? "text-zinc-400" : "text-zinc-200 focus:border-sky-500"
          )}
        />
      </div>

      <div className="overflow-hidden rounded-2xl border border-zinc-800">
        <div className="flex items-center justify-between bg-zinc-900 px-3 py-2">
          <span className="text-[11px] text-zinc-400">Live preview</span>
          <span className="text-[11px] text-zinc-500">{step.title}</span>
        </div>
        <iframe title="web project preview" srcDoc={doc} sandbox="allow-scripts" className="h-64 w-full bg-white" />
      </div>

      {step.server && (
        <div className="space-y-2 rounded-2xl border border-amber-500/30 bg-amber-500/5 p-3">
          <div className="text-xs font-semibold text-amber-300">
            رد السيرفر المتوقع — الكود اللي فوق بيشتغل على PHP، والسيرفر مش موجود في المتصفح
          </div>
          <pre className="overflow-x-auto rounded-xl bg-black/50 p-3 font-mono text-[11px] leading-5 text-zinc-300" dir="ltr">
{step.server.request}
{"\n\n"}
{step.server.status}
{"\n"}
{step.server.body}
          </pre>
          <p className="text-[11px] leading-5 text-zinc-400">
            عشان تشغّله بجد: نزّل PHP، حط الملفين في فولدر واحد، وشغّل <span dir="ltr" className="font-mono">php -S localhost:8000</span> وبعدها افتح الصفحة من نفس العنوان.
          </p>
        </div>
      )}

      <p className="text-xs leading-6 text-zinc-500">
        المعاينة بتشغّل كودك فعليًا جوه إطار معزول: الإضافة والحذف والمتوسط كله بيحصل حقيقي. اللي مش بيتنفذ هو PHP بس،
        وده لأن المتصفح ما بيعرفش يشغّل PHP من غير سيرفر.
      </p>
    </div>
  );
}
