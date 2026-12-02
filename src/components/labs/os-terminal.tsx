"use client";

import { useRef, useState } from "react";
import { initialState, runCommand, TERMINAL_TASKS, type TermState } from "@/lib/os-terminal";

export function OsTerminal() {
  const [state, setState] = useState<TermState>(initialState);
  const [lines, setLines] = useState<{ kind: "in" | "out"; text: string }[]>([
    { kind: "out", text: "OS lab terminal — type help to list the commands." },
  ]);
  const [value, setValue] = useState("");
  const endRef = useRef<HTMLDivElement | null>(null);

  const submit = (raw: string) => {
    const command = raw.trim();
    if (!command) return;
    const result = runCommand(state, command);
    const prompt = `${state.cwd} $ ${command}`;
    if (result.output[0] === "__CLEAR__") {
      setLines([{ kind: "out", text: "Screen cleared." }]);
    } else {
      setLines((prev) => [
        ...prev,
        { kind: "in", text: prompt },
        ...result.output.map((text) => ({ kind: "out" as const, text })),
      ]);
    }
    setState(result.state);
    setValue("");
    requestAnimationFrame(() => endRef.current?.scrollIntoView({ block: "end" }));
  };

  const done = TERMINAL_TASKS.filter((t) => t.done(state)).length;

  return (
    <div className="space-y-4">
      <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-4">
        <div className="mb-2 flex items-center justify-between">
          <h3 className="text-sm font-semibold text-white">Lab tasks</h3>
          <span className="text-xs text-zinc-400">{done} / {TERMINAL_TASKS.length}</span>
        </div>
        <ul className="space-y-2">
          {TERMINAL_TASKS.map((t) => {
            const ok = t.done(state);
            return (
              <li key={t.id} className="rounded-xl border border-zinc-800 bg-zinc-950/40 p-3">
                <div className="flex items-start gap-2">
                  <span className={ok ? "text-emerald-400" : "text-zinc-600"}>{ok ? "✓" : "○"}</span>
                  <div className="min-w-0">
                    <div className={ok ? "text-xs font-semibold text-emerald-300" : "text-xs font-semibold text-zinc-200"}>
                      {t.title}
                    </div>
                    <div className="mt-0.5 text-[11px] leading-5 text-zinc-400">{t.prompt}</div>
                    <div className="mt-0.5 text-[11px] text-zinc-600" dir="ltr">{t.hint}</div>
                  </div>
                </div>
              </li>
            );
          })}
        </ul>
      </div>

      <div className="rounded-2xl border border-zinc-800 bg-zinc-950 p-3">
        <div className="h-72 overflow-y-auto rounded-lg bg-black/40 p-3 font-mono text-[12px] leading-5" dir="ltr">
          {lines.map((line, i) => (
            <div
              key={i}
              className={line.kind === "in" ? "text-emerald-300" : "whitespace-pre-wrap text-zinc-300"}
            >
              {line.text || " "}
            </div>
          ))}
          <div ref={endRef} />
        </div>
        <form
          onSubmit={(e) => {
            e.preventDefault();
            submit(value);
          }}
          className="mt-2 flex items-center gap-2"
          dir="ltr"
        >
          <span className="shrink-0 font-mono text-[12px] text-emerald-300">{state.cwd} $</span>
          <input
            value={value}
            onChange={(e) => setValue(e.target.value)}
            spellCheck={false}
            autoCapitalize="none"
            autoComplete="off"
            className="min-w-0 flex-1 rounded-lg border border-zinc-800 bg-zinc-900 px-2 py-1.5 font-mono text-[12px] text-zinc-100 outline-none focus:border-violet-500"
            placeholder="ls"
          />
          <button type="submit" className="shrink-0 rounded-lg border border-violet-500/40 bg-violet-500/15 px-3 py-1.5 text-xs text-violet-200">
            Run
          </button>
        </form>
      </div>

      <p className="text-xs leading-6 text-zinc-500">
        This is a simulated terminal inside the browser: a small file system and process table with the same
        Linux-style commands you use in the lab. Nothing runs on your own machine.
      </p>
    </div>
  );
}
