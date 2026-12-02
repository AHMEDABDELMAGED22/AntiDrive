"use client";

import { useMemo, useState } from "react";
import { cn } from "@/lib/utils";
import { WEB_EXAMPLES } from "@/lib/web-examples";

type FileTab = "html" | "css" | "js";

export function WebExamExamples() {
  const [ex, setEx] = useState(WEB_EXAMPLES[0]);
  const [tab, setTab] = useState<FileTab>("html");
  const [html, setHtml] = useState(WEB_EXAMPLES[0].html);
  const [css, setCss] = useState(WEB_EXAMPLES[0].css);
  const [js, setJs] = useState(WEB_EXAMPLES[0].js);

  const pick = (id: string) => {
    const e = WEB_EXAMPLES.find((x) => x.id === id);
    if (!e) return;
    setEx(e);
    setHtml(e.html);
    setCss(e.css);
    setJs(e.js);
    setTab("html");
  };

  const doc = useMemo(
    () =>
      `<!DOCTYPE html><html><head><meta charset="utf-8"><style>${css}</style></head><body>${html}<script>${js}<\/script></body></html>`,
    [html, css, js]
  );

  const combined = `${html}\n${css}\n${js}`;

  const results = ex.checks.map((c) => {
    const matches = combined.match(new RegExp(c.re, "gi"));
    return { label: c.label, ok: (matches ? matches.length : 0) >= (c.min ?? 1) };
  });
  const done = results.filter((r) => r.ok).length;

  const value = tab === "html" ? html : tab === "css" ? css : js;
  const setValue = tab === "html" ? setHtml : tab === "css" ? setCss : setJs;

  return (
    <div className="space-y-4">
      <div className="flex flex-wrap gap-2">
        {WEB_EXAMPLES.map((e) => (
          <button
            key={e.id}
            onClick={() => pick(e.id)}
            className={cn(
              "rounded-xl border px-3 py-2 text-xs font-medium",
              ex.id === e.id
                ? "border-sky-500/50 bg-sky-500/15 text-sky-200"
                : "border-zinc-800 bg-zinc-950/40 text-zinc-400"
            )}
          >
            {e.title}
          </button>
        ))}
      </div>

      <div className="rounded-2xl border border-sky-500/25 bg-sky-500/5 p-3">
        <div className="text-[11px] font-semibold uppercase tracking-wide text-sky-300">المطلوب</div>
        <p className="mt-1 text-xs leading-6 text-zinc-200">{ex.task}</p>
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
                setHtml(ex.solution.html);
                setCss(ex.solution.css);
                setJs(ex.solution.js);
              }}
              className="whitespace-nowrap rounded-lg border border-sky-500/40 bg-sky-500/10 px-2.5 py-1 text-[11px] text-sky-200"
            >
              شوف الحل
            </button>
            <button onClick={() => pick(ex.id)} className="text-[11px] text-zinc-500 hover:text-zinc-300">
              رجّع البداية
            </button>
          </div>
        </div>
        <textarea
          value={value}
          onChange={(e) => setValue(e.target.value)}
          spellCheck={false}
          dir="ltr"
          className="h-44 w-full resize-y rounded-xl border border-zinc-800 bg-zinc-950 p-3 font-mono text-[12px] leading-5 text-zinc-200 outline-none focus:border-sky-500"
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
          <span className="text-[11px] text-zinc-500">{ex.title}</span>
        </div>
        <iframe title="exam example preview" srcDoc={doc} sandbox="allow-scripts" className="h-56 w-full bg-white" />
      </div>

      <p className="text-xs leading-6 text-zinc-500">
        اكتب الكود بنفسك في المحرر وشوف النتيجة في المعاينة على طول. علامات ✓ بتتعلّم لما العنصر المطلوب يظهر في كودك.
        لو وقفت، اضغط "شوف الحل" وقارن — بس جرّب الأول.
      </p>
    </div>
  );
}
