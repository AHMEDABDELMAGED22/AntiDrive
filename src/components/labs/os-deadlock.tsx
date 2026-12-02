"use client";

import { useMemo, useState } from "react";
import { bankers, type BankerProcess } from "@/lib/banker";

const RESOURCES = ["A", "B", "C"];

const DEFAULT_PROCESSES: BankerProcess[] = [
  { name: "P0", allocation: [0, 1, 0], max: [7, 5, 3] },
  { name: "P1", allocation: [2, 0, 0], max: [3, 2, 2] },
  { name: "P2", allocation: [3, 0, 2], max: [9, 0, 2] },
  { name: "P3", allocation: [2, 1, 1], max: [2, 2, 2] },
  { name: "P4", allocation: [0, 0, 2], max: [4, 3, 3] },
];

export function OsDeadlock() {
  const [processes, setProcesses] = useState<BankerProcess[]>(DEFAULT_PROCESSES);
  const [available, setAvailable] = useState<number[]>([3, 3, 2]);
  const [checked, setChecked] = useState(false);

  const result = useMemo(() => bankers(processes, available), [processes, available]);

  const setCell = (i: number, kind: "allocation" | "max", r: number, value: number) => {
    setProcesses((prev) =>
      prev.map((p, idx) =>
        idx === i
          ? { ...p, [kind]: p[kind].map((v, ri) => (ri === r ? Math.max(0, Math.min(20, value || 0)) : v)) }
          : p
      )
    );
    setChecked(false);
  };

  return (
    <div className="space-y-5">
      <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-4">
        <h3 className="text-sm font-semibold text-white">Available resources</h3>
        <div className="mt-3 flex gap-3" dir="ltr">
          {RESOURCES.map((r, i) => (
            <label key={r} className="flex items-center gap-2 text-xs text-zinc-400">
              {r}
              <input
                type="number"
                min={0}
                max={20}
                value={available[i]}
                onChange={(e) => {
                  const v = Number(e.target.value) || 0;
                  setAvailable((prev) => prev.map((x, xi) => (xi === i ? Math.max(0, Math.min(20, v)) : x)));
                  setChecked(false);
                }}
                className="w-14 rounded-lg border border-zinc-800 bg-zinc-950 px-2 py-1 text-center text-white outline-none focus:border-violet-500"
              />
            </label>
          ))}
        </div>
      </div>

      <div className="overflow-x-auto rounded-2xl border border-zinc-800 bg-zinc-900/40 p-3">
        <table className="w-full min-w-[380px] text-sm" dir="ltr">
          <thead>
            <tr className="text-[11px] text-zinc-500">
              <th className="p-1.5 text-left font-medium">Process</th>
              <th className="p-1.5 text-left font-medium" colSpan={3}>Allocation</th>
              <th className="p-1.5 text-left font-medium" colSpan={3}>Max</th>
              <th className="p-1.5 text-left font-medium" colSpan={3}>Need</th>
            </tr>
            <tr className="text-[10px] text-zinc-600">
              <th />
              {RESOURCES.map((r) => <th key={`a${r}`} className="px-1">{r}</th>)}
              {RESOURCES.map((r) => <th key={`m${r}`} className="px-1">{r}</th>)}
              {RESOURCES.map((r) => <th key={`n${r}`} className="px-1">{r}</th>)}
            </tr>
          </thead>
          <tbody>
            {processes.map((p, i) => (
              <tr key={p.name} className="border-t border-zinc-800/70">
                <td className="p-1.5 font-semibold text-white">{p.name}</td>
                {p.allocation.map((v, r) => (
                  <td key={`a-${r}`} className="p-1">
                    <input
                      type="number"
                      min={0}
                      max={20}
                      value={v}
                      onChange={(e) => setCell(i, "allocation", r, Number(e.target.value))}
                      className="w-12 rounded-lg border border-zinc-800 bg-zinc-950 px-1.5 py-1 text-center text-zinc-200 outline-none focus:border-violet-500"
                    />
                  </td>
                ))}
                {p.max.map((v, r) => (
                  <td key={`m-${r}`} className="p-1">
                    <input
                      type="number"
                      min={0}
                      max={20}
                      value={v}
                      onChange={(e) => setCell(i, "max", r, Number(e.target.value))}
                      className="w-12 rounded-lg border border-zinc-800 bg-zinc-950 px-1.5 py-1 text-center text-zinc-200 outline-none focus:border-violet-500"
                    />
                  </td>
                ))}
                {result.need[i].map((v, r) => (
                  <td key={`n-${r}`} className="px-1.5 py-1 text-center text-zinc-400">{v}</td>
                ))}
              </tr>
            ))}
          </tbody>
        </table>
      </div>

      <button
        onClick={() => setChecked(true)}
        className="rounded-xl border border-violet-500/40 bg-violet-500/15 px-4 py-2 text-sm font-medium text-violet-200 hover:bg-violet-500/25"
      >
        Check the safe state
      </button>

      {checked && (
        <div
          className={
            result.safe
              ? "rounded-2xl border border-emerald-500/30 bg-emerald-500/10 p-4"
              : "rounded-2xl border border-rose-500/30 bg-rose-500/10 p-4"
          }
        >
          <div className={result.safe ? "text-sm font-semibold text-emerald-300" : "text-sm font-semibold text-rose-300"}>
            {result.safe ? "Safe state ✅" : "Unsafe state ❌ — a deadlock is possible"}
          </div>
          {result.safe ? (
            <>
              <div className="mt-2 text-xs text-zinc-300" dir="ltr">
                Safe sequence: {result.sequence.join(" → ")}
              </div>
              <ul className="mt-3 space-y-1 text-[11px] text-zinc-400" dir="ltr">
                {result.steps.map((s) => (
                  <li key={s.process}>
                    {s.process}: Work {s.workBefore.join(",")} → {s.workAfter.join(",")}
                  </li>
                ))}
              </ul>
            </>
          ) : (
            <div className="mt-2 text-xs text-zinc-300" dir="ltr">
              Cannot finish: {result.stuck.join(", ")} — their Need is bigger than the current Work.
            </div>
          )}
        </div>
      )}

      <p className="text-xs leading-6 text-zinc-500">
        Need = Max − Allocation. If you can find an order in which every process needs no more than the work
        currently available, and each finished process returns what it holds to the available work, the state is
        safe. If no such order exists, the state is unsafe.
      </p>
    </div>
  );
}
