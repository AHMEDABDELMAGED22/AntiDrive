"use client";

import { useState } from "react";
import { cn } from "@/lib/utils";

interface Case {
  args: string;
  expected: string;
}

interface AlgoTask {
  id: string;
  title: string;
  prompt: string;
  signature: string;
  starter: string;
  cases: Case[];
}

const TASKS: AlgoTask[] = [
  {
    id: "sjf",
    title: "1) SJF — shortest job first",
    prompt:
      "Write a function sjf(processes) that returns the execution order: an array of process names in the order they ran. It is non-preemptive: whenever a process finishes, pick the shortest ready process.",
    signature: "sjf([{name:'P1',arrival:0,burst:5}, ...]) → ['P1','P4','P2','P3']",
    starter: "function sjf(processes) {\n  // write the algorithm here\n  return [];\n}",
    cases: [
      {
        args: `[{name:'P1',arrival:0,burst:5},{name:'P2',arrival:1,burst:3},{name:'P3',arrival:2,burst:8},{name:'P4',arrival:3,burst:2}]`,
        expected: `["P1","P4","P2","P3"]`,
      },
      {
        args: `[{name:'A',arrival:0,burst:4},{name:'B',arrival:1,burst:2},{name:'C',arrival:2,burst:1}]`,
        expected: `["A","C","B"]`,
      },
    ],
  },
  {
    id: "rr",
    title: "2) Round Robin",
    prompt:
      "Write a function rr(processes, q) that returns the timeline: an array of [process name, start time, end time] for every time slice.",
    signature: "rr(processes, 3) → [['P1',0,3],['P2',3,6], ...]",
    starter: "function rr(processes, q) {\n  // write the algorithm here\n  return [];\n}",
    cases: [
      {
        args: `[{name:'P1',arrival:0,burst:5},{name:'P2',arrival:1,burst:3},{name:'P3',arrival:2,burst:8},{name:'P4',arrival:3,burst:2}], 3`,
        expected: `[["P1",0,3],["P2",3,6],["P3",6,9],["P4",9,11],["P1",11,13],["P3",13,16],["P3",16,18]]`,
      },
    ],
  },
];

export function OsAlgo() {
  const [task, setTask] = useState(TASKS[0]);
  const [code, setCode] = useState(TASKS[0].starter);
  const [results, setResults] = useState<{ pass: boolean; got: string; want: string }[] | null>(null);
  const [error, setError] = useState<string | null>(null);

  const run = () => {
    setError(null);
    setResults(null);
    const fnName = task.id;
    let fn: (...args: unknown[]) => unknown;
    try {
      // eslint-disable-next-line no-new-func
      const factory = new Function(`${code}\nreturn typeof ${fnName} === 'function' ? ${fnName} : null;`);
      const candidate = factory();
      if (typeof candidate !== "function") {
        setError(`You must define a function named ${fnName}.`);
        return;
      }
      fn = candidate as (...args: unknown[]) => unknown;
    } catch (err) {
      setError(`Code error: ${(err as Error).message}`);
      return;
    }

    const out = task.cases.map((c) => {
      try {
        // eslint-disable-next-line no-new-func
        const args = new Function(`return [${c.args}];`)();
        const got = JSON.stringify(fn(...(args as unknown[])));
        return { pass: got === c.expected, got, want: c.expected };
      } catch (err) {
        return { pass: false, got: `error: ${(err as Error).message}`, want: c.expected };
      }
    });
    setResults(out);
  };

  return (
    <div className="space-y-4">
      <div className="flex flex-wrap gap-2">
        {TASKS.map((t) => (
          <button
            key={t.id}
            onClick={() => {
              setTask(t);
              setCode(t.starter);
              setResults(null);
              setError(null);
            }}
            className={cn(
              "rounded-xl border px-3 py-2 text-xs font-medium",
              task.id === t.id
                ? "border-violet-500/50 bg-violet-500/15 text-violet-200"
                : "border-zinc-800 bg-zinc-950/40 text-zinc-400"
            )}
          >
            {t.title}
          </button>
        ))}
      </div>

      <p className="text-xs leading-6 text-zinc-400">{task.prompt}</p>
      <div className="rounded-xl border border-zinc-800 bg-zinc-950/60 px-3 py-2 font-mono text-[11px] text-zinc-500" dir="ltr">
        {task.signature}
      </div>

      <textarea
        value={code}
        onChange={(e) => {
          setCode(e.target.value);
          setResults(null);
          setError(null);
        }}
        spellCheck={false}
        dir="ltr"
        className="h-56 w-full resize-y rounded-xl border border-zinc-800 bg-zinc-950 p-3 font-mono text-[12px] leading-5 text-zinc-200 outline-none focus:border-violet-500"
      />

      <div className="flex gap-2">
        <button
          onClick={run}
          className="whitespace-nowrap rounded-xl border border-violet-500/40 bg-violet-500/15 px-4 py-2 text-xs font-medium text-violet-200 hover:bg-violet-500/25"
        >
          Run against the test cases
        </button>
        <button
          onClick={() => {
            setCode(task.starter);
            setResults(null);
            setError(null);
          }}
          className="rounded-xl border border-zinc-800 bg-zinc-950/40 px-3 py-2 text-xs text-zinc-400 hover:text-white"
        >
          Reset
        </button>
      </div>

      {error && <div className="rounded-xl border border-rose-500/30 bg-rose-500/10 p-3 text-xs text-rose-300">{error}</div>}

      {results && (
        <div className="space-y-2">
          {results.map((r, i) => (
            <div
              key={i}
              className={cn(
                "rounded-xl border p-3 text-[11px]",
                r.pass ? "border-emerald-500/30 bg-emerald-500/10" : "border-rose-500/30 bg-rose-500/10"
              )}
            >
              <div className={r.pass ? "font-semibold text-emerald-300" : "font-semibold text-rose-300"}>
                case {i + 1}: {r.pass ? "passed ✅" : "failed ❌"}
              </div>
              {!r.pass && (
                <div className="mt-1 space-y-0.5 font-mono text-zinc-400" dir="ltr">
                  <div>got: {r.got}</div>
                  <div>want: {r.want}</div>
                </div>
              )}
            </div>
          ))}
        </div>
      )}

      <p className="text-xs leading-6 text-zinc-500">
        Your code really runs in the browser against real test cases. When the result does not match, it shows
        what your function returned next to what it should return.
      </p>
    </div>
  );
}
