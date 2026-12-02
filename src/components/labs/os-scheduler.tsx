"use client";

import { useMemo, useState } from "react";
import { cn } from "@/lib/utils";
import { schedule, type LabProcess } from "@/lib/scheduling";

const COLORS = [
  "bg-violet-500/80",
  "bg-sky-500/80",
  "bg-emerald-500/80",
  "bg-amber-500/80",
  "bg-rose-500/80",
  "bg-teal-500/80",
];

const ALGOS = [
  { id: "fcfs", label: "FCFS", hint: "First come, first served, with no preemption." },
  { id: "sjf", label: "SJF", hint: "The shortest ready process runs first (non-preemptive)." },
  { id: "rr", label: "Round Robin", hint: "Each process gets one time slice (quantum), then goes to the back of the queue." },
];

const DEFAULT_PROCESSES: LabProcess[] = [
  { id: "p1", name: "P1", arrival: 0, burst: 5 },
  { id: "p2", name: "P2", arrival: 1, burst: 3 },
  { id: "p3", name: "P3", arrival: 2, burst: 8 },
  { id: "p4", name: "P4", arrival: 3, burst: 2 },
];

export function OsScheduler() {
  const [processes, setProcesses] = useState<LabProcess[]>(DEFAULT_PROCESSES);
  const [algo, setAlgo] = useState("fcfs");
  const [quantum, setQuantum] = useState(3);

  const result = useMemo(() => schedule(algo, processes, quantum), [algo, processes, quantum]);
  const total = result.makespan || 1;

  const update = (id: string, field: "arrival" | "burst", value: number) => {
    setProcesses((prev) =>
      prev.map((p) => (p.id === id ? { ...p, [field]: Math.max(field === "burst" ? 1 : 0, Math.min(99, value || 0)) } : p))
    );
  };

  const addProcess = () => {
    const n = processes.length + 1;
    setProcesses((prev) => [...prev, { id: `p${Date.now()}`, name: `P${n}`, arrival: 0, burst: 4 }]);
  };

  const reset = () => setProcesses(DEFAULT_PROCESSES);

  return (
    <div className="space-y-5">
      <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-4 space-y-4">
        <div className="flex flex-wrap gap-2">
          {ALGOS.map((a) => (
            <button
              key={a.id}
              onClick={() => setAlgo(a.id)}
              className={cn(
                "rounded-xl border px-3.5 py-2 text-sm font-medium transition-colors",
                algo === a.id
                  ? "border-violet-500/50 bg-violet-500/15 text-violet-200"
                  : "border-zinc-800 bg-zinc-950/40 text-zinc-400 hover:text-zinc-200"
              )}
            >
              {a.label}
            </button>
          ))}
          {algo === "rr" && (
            <label className="flex items-center gap-2 rounded-xl border border-zinc-800 bg-zinc-950/40 px-3 py-1.5 text-sm text-zinc-300">
              Quantum
              <input
                type="number"
                min={1}
                max={20}
                value={quantum}
                onChange={(e) => setQuantum(Number(e.target.value))}
                className="w-14 rounded-lg border border-zinc-700 bg-zinc-900 px-2 py-1 text-center text-white outline-none focus:border-violet-500"
              />
            </label>
          )}
        </div>
        <p className="text-xs text-zinc-500">{ALGOS.find((a) => a.id === algo)?.hint}</p>

        <div className="overflow-x-auto">
          <table className="w-full min-w-[320px] text-sm">
            <thead>
              <tr className="text-right text-xs text-zinc-500">
                <th className="pb-2 font-medium">Process</th>
                <th className="pb-2 font-medium">Arrival</th>
                <th className="pb-2 font-medium">Burst</th>
                <th className="pb-2" />
              </tr>
            </thead>
            <tbody>
              {processes.map((p) => (
                <tr key={p.id} className="border-t border-zinc-800/70">
                  <td className="py-1.5">
                    <input
                      value={p.name}
                      onChange={(e) =>
                        setProcesses((prev) => prev.map((x) => (x.id === p.id ? { ...x, name: e.target.value } : x)))
                      }
                      className="w-16 rounded-lg border border-zinc-800 bg-zinc-950 px-2 py-1 text-white outline-none focus:border-violet-500"
                    />
                  </td>
                  <td className="py-1.5">
                    <input
                      type="number"
                      min={0}
                      max={99}
                      value={p.arrival}
                      onChange={(e) => update(p.id, "arrival", Number(e.target.value))}
                      className="w-16 rounded-lg border border-zinc-800 bg-zinc-950 px-2 py-1 text-white outline-none focus:border-violet-500"
                    />
                  </td>
                  <td className="py-1.5">
                    <input
                      type="number"
                      min={1}
                      max={99}
                      value={p.burst}
                      onChange={(e) => update(p.id, "burst", Number(e.target.value))}
                      className="w-16 rounded-lg border border-zinc-800 bg-zinc-950 px-2 py-1 text-white outline-none focus:border-violet-500"
                    />
                  </td>
                  <td className="py-1.5 text-left">
                    <button
                      onClick={() => setProcesses((prev) => prev.filter((x) => x.id !== p.id))}
                      className="rounded-lg border border-zinc-800 px-2 py-1 text-xs text-zinc-500 hover:border-rose-500/40 hover:text-rose-300"
                    >
                      Remove
                    </button>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>

        <div className="flex gap-2">
          <button
            onClick={addProcess}
            className="rounded-xl border border-zinc-800 bg-zinc-950/40 px-3 py-1.5 text-xs text-zinc-300 hover:border-violet-500/40 hover:text-white"
          >
            + Process
          </button>
          <button
            onClick={reset}
            className="rounded-xl border border-zinc-800 bg-zinc-950/40 px-3 py-1.5 text-xs text-zinc-400 hover:text-white"
          >
            Reset example
          </button>
        </div>
      </div>

      <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-4">
        <div className="mb-3 flex items-center justify-between">
          <h3 className="text-sm font-semibold text-white">Gantt chart</h3>
          <span className="text-xs text-zinc-500">{result.algorithm}</span>
        </div>
        <div className="flex h-11 w-full overflow-hidden rounded-lg border border-zinc-800 bg-zinc-950" dir="ltr">
          {result.blocks.map((b, i) => (
            <div
              key={`${b.id}-${b.start}-${i}`}
              style={{ width: `${((b.end - b.start) / total) * 100}%` }}
              className={cn(
                "flex items-center justify-center border-r border-zinc-950/60 text-[11px] font-semibold text-white/95",
                COLORS[processes.findIndex((p) => p.id === b.id) % COLORS.length]
              )}
              title={`${b.name}: ${b.start} → ${b.end}`}
            >
              {b.end - b.start >= 2 ? b.name : ""}
            </div>
          ))}
        </div>
        <div className="mt-1 flex w-full justify-between text-[10px] text-zinc-500" dir="ltr">
          <span>0</span>
          <span>{result.makespan}</span>
        </div>
        <div className="mt-2 flex flex-wrap gap-x-4 gap-y-1 text-[11px] text-zinc-400" dir="ltr">
          {result.blocks.map((b, i) => (
            <span key={`lbl-${i}`}>
              {b.name}: {b.start}–{b.end}
            </span>
          ))}
        </div>
      </div>

      <div className="grid gap-3 sm:grid-cols-2">
        <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-4">
          <div className="text-xs text-zinc-500">Average waiting time</div>
          <div className="mt-1 text-2xl font-bold text-violet-300">{result.avgWaiting}</div>
        </div>
        <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-4">
          <div className="text-xs text-zinc-500">Average turnaround time</div>
          <div className="mt-1 text-2xl font-bold text-emerald-300">{result.avgTurnaround}</div>
        </div>
      </div>

      <div className="overflow-x-auto rounded-2xl border border-zinc-800 bg-zinc-900/40">
        <table className="w-full min-w-[360px] text-sm" dir="ltr">
          <thead>
            <tr className="text-xs text-zinc-500">
              <th className="p-2.5 text-left font-medium">Process</th>
              <th className="p-2.5 text-left font-medium">Arrival</th>
              <th className="p-2.5 text-left font-medium">Burst</th>
              <th className="p-2.5 text-left font-medium">Finish</th>
              <th className="p-2.5 text-left font-medium">Waiting</th>
              <th className="p-2.5 text-left font-medium">Turnaround</th>
            </tr>
          </thead>
          <tbody>
            {result.stats.map((s) => (
              <tr key={s.id} className="border-t border-zinc-800/70 text-zinc-300">
                <td className="p-2.5 font-semibold text-white">{s.name}</td>
                <td className="p-2.5">{s.arrival}</td>
                <td className="p-2.5">{s.burst}</td>
                <td className="p-2.5">{s.finish}</td>
                <td className="p-2.5">{s.waiting}</td>
                <td className="p-2.5">{s.turnaround}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>

      <p className="text-xs leading-6 text-zinc-500">
        Waiting time = Finish − Arrival − Burst, and Turnaround = Finish − Arrival. Run the same processes
        through FCFS and SJF and compare the averages; this is exactly what the exam asks.
      </p>
    </div>
  );
}
