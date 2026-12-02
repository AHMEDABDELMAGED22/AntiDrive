"use client";

import { useMemo, useState } from "react";
import { cn } from "@/lib/utils";

interface Exercise {
  id: string;
  title: string;
  goal: string;
  html: string;
  css: string;
  js: string;
}

const EXERCISES: Exercise[] = [
  {
    id: "card",
    title: "1) بطاقة شخصية",
    goal: "اعمل div فيه اسمك وجملة عنك، وظبط الخلفية والحواف والخط بالـCSS.",
    html: `<div class="card">
  <h1>Ahmed Mohamed</h1>
  <p>Computer Science student</p>
</div>`,
    css: `.card {
  padding: 24px;
  border-radius: 12px;
  background: #eef2f9;
  font-family: sans-serif;
}
.card h1 { margin: 0 0 8px; font-size: 20px; }`,
    js: "",
  },
  {
    id: "form",
    title: "2) فورم بتحقق",
    goal: "فورم فيه input وزر، ولما تدوس يظهر تحذير لو الخانة فاضية.",
    html: `<form id="f">
  <input id="name" placeholder="Your name">
  <button type="submit">Send</button>
</form>
<p id="out"></p>`,
    css: `input, button { padding: 8px; font-size: 14px; }
#out { color: #c9304b; font-family: sans-serif; }`,
    js: `document.getElementById("f").addEventListener("submit", function (e) {
  e.preventDefault();
  var v = document.getElementById("name").value;
  document.getElementById("out").textContent =
    v ? "Hello " + v : "Name is required";
});`,
  },
  {
    id: "event",
    title: "3) حدث على زر",
    goal: "زر يغيّر لون الصفحة أو يزوّد عدّاد كل مرة تدوس عليه.",
    html: `<button id="btn">Click me</button>
<p id="count">0</p>`,
    css: `button { padding: 10px 18px; border-radius: 8px; border: 0; background: #3347c9; color: #fff; }
p { font-family: sans-serif; font-size: 24px; }`,
    js: `var n = 0;
document.getElementById("btn").addEventListener("click", function () {
  n = n + 1;
  document.getElementById("count").textContent = n;
});`,
  },
];

type Tab = "html" | "css" | "js";

export function WebEditor() {
  const [ex, setEx] = useState(EXERCISES[0]);
  const [html, setHtml] = useState(EXERCISES[0].html);
  const [css, setCss] = useState(EXERCISES[0].css);
  const [js, setJs] = useState(EXERCISES[0].js);
  const [tab, setTab] = useState<Tab>("html");

  const doc = useMemo(
    () => `<!DOCTYPE html><html><head><meta charset="utf-8"><style>${css}</style></head><body>${html}<script>${js}<\/script></body></html>`,
    [html, css, js]
  );

  const pick = (e: Exercise) => {
    setEx(e);
    setHtml(e.html);
    setCss(e.css);
    setJs(e.js);
  };

  const reset = () => pick(ex);

  const value = tab === "html" ? html : tab === "css" ? css : js;
  const setValue = tab === "html" ? setHtml : tab === "css" ? setCss : setJs;

  return (
    <div className="space-y-4">
      <div className="flex flex-wrap gap-2">
        {EXERCISES.map((e) => (
          <button
            key={e.id}
            onClick={() => pick(e)}
            className={cn(
              "rounded-xl border px-3 py-2 text-xs font-medium transition-colors",
              ex.id === e.id
                ? "border-violet-500/50 bg-violet-500/15 text-violet-200"
                : "border-zinc-800 bg-zinc-950/40 text-zinc-400 hover:text-zinc-200"
            )}
          >
            {e.title}
          </button>
        ))}
      </div>

      <p className="text-xs leading-6 text-zinc-400">{ex.goal}</p>

      <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-3">
        <div className="mb-2 flex items-center justify-between">
          <div className="flex gap-1.5">
            {(["html", "css", "js"] as Tab[]).map((t) => (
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
          <button onClick={reset} className="text-[11px] text-zinc-500 hover:text-zinc-300">
            رجّع البداية
          </button>
        </div>
        <textarea
          value={value}
          onChange={(e) => setValue(e.target.value)}
          spellCheck={false}
          dir="ltr"
          className="h-44 w-full resize-y rounded-xl border border-zinc-800 bg-zinc-950 p-3 font-mono text-[12px] leading-5 text-zinc-200 outline-none focus:border-violet-500"
        />
      </div>

      <div className="rounded-2xl border border-zinc-800 bg-white p-0 overflow-hidden">
        <div className="flex items-center justify-between bg-zinc-900 px-3 py-2">
          <span className="text-[11px] text-zinc-400">Preview</span>
          <span className="text-[11px] text-zinc-500">{ex.title}</span>
        </div>
        <iframe title="preview" srcDoc={doc} sandbox="allow-scripts" className="h-56 w-full bg-white" />
      </div>

      <p className="text-xs leading-6 text-zinc-500">
        المعاينة بتتحدث أول ما تكتب. جرّب تغيّر الـCSS وتشوف الفرق فورًا، وبعدها اكتب الحل من غير ما تبص على الكود
        الابتدائي.
      </p>
    </div>
  );
}
