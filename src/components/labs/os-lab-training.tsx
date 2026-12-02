"use client";

import { useState } from "react";
import { cn } from "@/lib/utils";
import { OS_LABS } from "@/lib/os-labs";

function ArabicExplain({ text }: { text: string }) {
  const parts = text.split(/(\[\[[^\]]+\]\])/g);
  return (
    <p className="text-[13.5px] leading-7 text-zinc-300" dir="rtl">
      {parts.map((part, i) => {
        const m = part.match(/^\[\[(.+)\]\]$/);
        if (m) {
          return (
            <code
              key={i}
              dir="ltr"
              className="mx-1 inline-block rounded bg-zinc-800/80 px-1.5 py-0.5 align-middle font-mono text-[12px] text-violet-200"
            >
              {m[1]}
            </code>
          );
        }
        return <span key={i}>{part}</span>;
      })}
    </p>
  );
}

export function OsLabTraining() {
  const [labId, setLabId] = useState(OS_LABS[0].id);
  const lab = OS_LABS.find((l) => l.id === labId) ?? OS_LABS[0];
  const [partId, setPartId] = useState(lab.parts[0].id);
  const part = lab.parts.find((p) => p.id === partId) ?? lab.parts[0];
  const [hidden, setHidden] = useState<Record<string, boolean>>({});
  const [typed, setTyped] = useState<Record<string, string>>({});
  const [examAnswer, setExamAnswer] = useState("");
  const [examFeedback, setExamFeedback] = useState<
    { ok: boolean; label: string; why: string; line?: number }[] | null
  >(null);

  const pickLab = (id: string) => {
    const l = OS_LABS.find((x) => x.id === id);
    if (!l) return;
    setLabId(id);
    setPartId(l.parts[0].id);
    setHidden({});
    setTyped({});
  };

  return (
    <div className="space-y-4 text-left" dir="ltr">
      <div className="flex flex-wrap gap-2">
        {OS_LABS.map((l) => (
          <button
            key={l.id}
            onClick={() => pickLab(l.id)}
            className={cn(
              "rounded-xl border px-3 py-2 text-xs font-medium",
              l.id === labId
                ? "border-violet-500/50 bg-violet-500/15 text-violet-200"
                : "border-zinc-800 bg-zinc-950/40 text-zinc-400"
            )}
          >
            {l.title}
          </button>
        ))}
      </div>

      <p className="text-[13px] leading-6 text-zinc-400">{lab.subtitle}</p>

      <div className="flex flex-wrap gap-1.5">
        {lab.parts.map((p) => (
          <button
            key={p.id}
            onClick={() => setPartId(p.id)}
            className={cn(
              "rounded-lg px-2.5 py-1 text-[11px] font-semibold",
              p.id === part.id ? "bg-zinc-700/70 text-white" : "text-zinc-500 hover:text-zinc-300"
            )}
          >
            {p.title}
          </button>
        ))}
      </div>

      <p className="text-[13.5px] leading-7 text-zinc-300">{part.intro}</p>

      {part.steps.map((s) => {
        const isHidden = hidden[s.title];
        const value = typed[s.title] ?? "";
        const ok = s.drill ? new RegExp(s.drill).test(value) : false;
        return (
          <div key={s.title} className="space-y-2 rounded-2xl border border-zinc-800 bg-zinc-900/40 p-3">
            <div className="text-[15px] font-semibold text-white" dir="ltr">
              {s.title}
            </div>
            <p className="text-[13px] leading-6 text-zinc-400" dir="ltr">
              {s.what}
            </p>
            <p className="text-[13.5px] leading-7 text-zinc-300" dir="ltr">{s.explain}</p>
            {s.ar && (
              <div className="rounded-xl border border-zinc-800/80 bg-zinc-950/50 p-3" dir="rtl">
                <div className="mb-1 text-[11px] font-semibold text-zinc-500">الشرح بالعربي</div>
                <ArabicExplain text={s.ar} />
              </div>
            )}

            <div className="overflow-hidden rounded-xl border border-zinc-800 bg-zinc-950">
              <div className="flex items-center justify-between border-b border-zinc-800 px-2.5 py-1.5">
                <span className="font-mono text-[10px] uppercase tracking-wide text-zinc-600">C# / PowerShell</span>
                <button
                  onClick={() => setHidden((h) => ({ ...h, [s.title]: !isHidden }))}
                  className="rounded-md border border-zinc-800 px-2 py-1 text-[11px] text-zinc-400"
                >
                  {isHidden ? "Show code" : "Hide code and type it"}
                </button>
              </div>
              <pre className={cn("overflow-x-auto whitespace-pre-wrap break-words p-3 font-mono text-[13px] leading-6", isHidden ? "text-zinc-700" : "text-zinc-200")} dir="ltr">
{isHidden ? "// Code hidden — type it below, then reveal and compare" : s.code}
              </pre>
            </div>

            {s.drill && (
              <div className="space-y-1">
                <input
                  value={value}
                  onChange={(e) => setTyped((t) => ({ ...t, [s.title]: e.target.value }))}
                  placeholder="Type the command or line here from memory"
                  spellCheck={false}
                  dir="ltr"
                  className="w-full rounded-lg border border-zinc-800 bg-zinc-950 px-3 py-2 font-mono text-[13px] text-zinc-200 outline-none focus:border-violet-500"
                />
                {value.trim() !== "" && (
                  <div className={cn("text-[12.5px]", ok ? "text-emerald-400" : "text-zinc-500")}>
                    {ok ? "✓ Correct — that is the command" : "Not yet — try again, or reveal the code and compare"}
                  </div>
                )}
              </div>
            )}

            {s.output && (
              <div className="rounded-xl bg-black/50 p-3" dir="ltr">
                <div className="mb-1.5 font-mono text-[11px] uppercase tracking-wide text-zinc-500">Expected output</div>
                <div className="font-mono text-[12.5px] leading-6 text-emerald-300">
                  {s.output.map((l, i) => <div key={i}>{l}</div>)}
                </div>
              </div>
            )}
          </div>
        );
      })}

      <div className="rounded-2xl border border-amber-500/30 bg-amber-500/5 p-3">
        <div className="text-[13px] font-semibold text-amber-300">Linking exercise — {lab.title}</div>
        <p className="mt-1 text-[13.5px] leading-7 text-zinc-300">{lab.linking.scenario}</p>
        <ol className="mt-2 space-y-1">
          {lab.linking.tasks.map((t, i) => (
            <li key={i} className="rounded-lg border border-zinc-800 bg-zinc-950/40 px-3 py-2 font-mono text-[12.5px] text-zinc-300" dir="ltr">
              {i + 1}. {t}
            </li>
          ))}
        </ol>
        <p className="mt-2 text-[12.5px] leading-6 text-zinc-500">
          Write the whole program yourself without looking, then compare it with the steps above.
        </p>
      </div>

      <div className="rounded-2xl border border-violet-500/30 bg-violet-500/5 p-3">
        <div className="text-[13px] font-semibold text-violet-200">Practical exam example — {lab.title}</div>
        <p className="mt-1 text-[13.5px] leading-7 text-zinc-200" dir="ltr">{lab.exam.question}</p>
        <div className="mt-2">
          <div className="text-[11px] font-semibold text-zinc-500">Hints</div>
          <ul className="mt-1 space-y-1">
            {lab.exam.hints.map((h, i) => (
              <li key={i} className="text-[12.5px] leading-6 text-zinc-400" dir="ltr">
                {i + 1}. {h}
              </li>
            ))}
          </ul>
        </div>
        <textarea
          value={examAnswer}
          onChange={(e) => setExamAnswer(e.target.value)}
          rows={12}
          spellCheck={false}
          dir="ltr"
          placeholder="Write your program here, then submit it for feedback."
          className="mt-3 w-full rounded-xl border border-zinc-800 bg-zinc-950 p-3 font-mono text-[13px] leading-6 text-zinc-200 outline-none focus:border-violet-500/60"
        />
        <div className="mt-2 flex flex-wrap items-center gap-2">
          <button
            onClick={() => {
              const lines = examAnswer.split("\n");
              const feedback = lab.exam.checks.map((c) => {
                let re: RegExp;
                try {
                  re = new RegExp(c.re, "m");
                } catch {
                  return { ok: false, label: c.label, why: c.why };
                }
                const lineIndex = lines.findIndex((l) => re.test(l));
                return {
                  ok: lineIndex >= 0,
                  label: c.label,
                  why: c.why,
                  line: lineIndex >= 0 ? lineIndex + 1 : undefined,
                };
              });
              setExamFeedback(feedback);
            }}
            disabled={examAnswer.trim() === ""}
            className="rounded-lg bg-violet-500 px-3.5 py-2 text-[12px] font-semibold text-white disabled:opacity-40"
          >
            Submit my answer
          </button>
          <button
            onClick={() => setHidden((h) => ({ ...h, __exam: !h.__exam }))}
            className="rounded-lg border border-violet-500/40 bg-violet-500/10 px-3 py-2 text-[12px] font-semibold text-violet-200"
          >
            {hidden.__exam ? "Hide the model answer" : "Show the model answer"}
          </button>
        </div>

        {examFeedback && (
          <div className="mt-3 rounded-xl border border-zinc-800 bg-zinc-950/60 p-3">
            <div className="mb-2 text-[12px] font-semibold text-zinc-300">
              {examFeedback.filter((f) => f.ok).length} of {examFeedback.length} requirements found
            </div>
            <ul className="space-y-2">
              {examFeedback.map((f, i) => (
                <li key={i} className="flex gap-2 text-[12.5px] leading-6">
                  <span className={f.ok ? "text-emerald-400" : "text-rose-400"}>{f.ok ? "✓" : "✗"}</span>
                  <span className="min-w-0">
                    <span className={f.ok ? "text-zinc-300" : "text-zinc-200"}>{f.label}</span>
                    {f.ok && f.line ? (
                      <span className="text-zinc-500"> — line {f.line}</span>
                    ) : (
                      <span className="block text-zinc-500">{f.why}</span>
                    )}
                  </span>
                </li>
              ))}
            </ul>
          </div>
        )}
        {hidden.__exam && (
          <pre className="mt-2 overflow-x-auto whitespace-pre-wrap break-words rounded-xl border border-zinc-800 bg-zinc-950 p-3 font-mono text-[13px] leading-6 text-zinc-200" dir="ltr">
{lab.exam.answer}
          </pre>
        )}
      </div>
    </div>
  );
}
