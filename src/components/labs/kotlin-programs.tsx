"use client";

import { useEffect, useRef, useState } from "react";
import { cn } from "@/lib/utils";
import { KOTLIN_PROGRAMS } from "@/lib/kotlin-programs";

export function KotlinPrograms() {
  const [program, setProgram] = useState(KOTLIN_PROGRAMS[0]);
  const [stepIndex, setStepIndex] = useState(0);
  const [printed, setPrinted] = useState<string[]>([]);
  const [running, setRunning] = useState(false);
  const timer = useRef<ReturnType<typeof setInterval> | null>(null);

  const step = program.steps[stepIndex];

  const stop = () => {
    if (timer.current) clearInterval(timer.current);
    timer.current = null;
    setRunning(false);
  };

  useEffect(() => stop, []);

  const run = () => {
    stop();
    setPrinted([]);
    setRunning(true);
    const lines = step.output;
    let i = 0;
    timer.current = setInterval(() => {
      i += 1;
      setPrinted(lines.slice(0, i));
      if (i >= lines.length) stop();
    }, 260);
  };

  const pick = (id: string) => {
    const p = KOTLIN_PROGRAMS.find((x) => x.id === id);
    if (!p) return;
    stop();
    setProgram(p);
    setStepIndex(0);
    setPrinted([]);
  };

  const pickStep = (i: number) => {
    stop();
    setStepIndex(i);
    setPrinted([]);
  };

  return (
    <div className="space-y-4">
      <div className="flex flex-wrap gap-2">
        {KOTLIN_PROGRAMS.map((p) => (
          <button
            key={p.id}
            onClick={() => pick(p.id)}
            className={cn(
              "rounded-xl border px-3 py-2 text-xs font-medium",
              program.id === p.id
                ? "border-amber-500/50 bg-amber-500/15 text-amber-200"
                : "border-zinc-800 bg-zinc-950/40 text-zinc-400"
            )}
          >
            {p.title}
          </button>
        ))}
      </div>

      <p className="text-xs leading-6 text-zinc-400">{program.summary}</p>

      <div className="flex flex-wrap gap-1.5">
        {program.steps.map((s, i) => (
          <button
            key={s.title}
            onClick={() => pickStep(i)}
            className={cn(
              "rounded-lg px-2.5 py-1 text-[11px] font-semibold",
              i === stepIndex ? "bg-zinc-700/70 text-white" : "text-zinc-500 hover:text-zinc-300"
            )}
          >
            {s.title.split(":")[0]}
          </button>
        ))}
      </div>

      <p className="text-xs leading-6 text-zinc-300">{step.goal}</p>

      <div className="overflow-hidden rounded-2xl border border-zinc-800 bg-zinc-950">
        <div className="flex items-center justify-between border-b border-zinc-800 px-3 py-2">
          <span className="font-mono text-[11px] text-zinc-500">Main.kt</span>
          <div className="flex items-center gap-2">
            <button
              onClick={run}
              className="whitespace-nowrap rounded-lg border border-amber-500/40 bg-amber-500/15 px-3 py-1.5 text-[11px] font-medium text-amber-200"
            >
              ▶ شغّل
            </button>
            <button
              onClick={() => {
                stop();
                setPrinted([]);
              }}
              className="rounded-lg border border-zinc-800 px-2.5 py-1.5 text-[11px] text-zinc-400"
            >
              امسح
            </button>
          </div>
        </div>
        <pre className="overflow-x-auto p-3 font-mono text-[11.5px] leading-5 text-zinc-200" dir="ltr">
{step.code}
        </pre>
        <div className="border-t border-zinc-800 bg-black/50 p-3" dir="ltr">
          <div className="mb-1 font-mono text-[10px] uppercase tracking-wide text-zinc-600">
            Console {running ? "· running" : printed.length ? "· finished" : ""}
          </div>
          <div className="min-h-[64px] font-mono text-[11.5px] leading-5 text-emerald-300">
            {printed.length === 0 ? (
              <span className="text-zinc-600">اضغط ▶ شغّل عشان تشوف مخرجات البرنامج</span>
            ) : (
              printed.map((l, i) => <div key={i}>{l}</div>)
            )}
          </div>
        </div>
      </div>

      <p className="text-xs leading-6 text-zinc-500">
        دي محاكاة بشكل online compiler: الكود للقراءة والمخرجات هي مخرجات البرنامج المتوقعة بالحرف — مفيش
        كومبايلر Kotlin بيشتغل في المتصفح. عشان تجرّب تعديل بنفسك، استخدم تاب التمارين.
      </p>
    </div>
  );
}
