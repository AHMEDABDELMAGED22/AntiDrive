"use client";

import { useState } from "react";
import { cn } from "@/lib/utils";
import { OsScheduler } from "@/components/labs/os-scheduler";
import { OsDeadlock } from "@/components/labs/os-deadlock";
import { OsTerminal } from "@/components/labs/os-terminal";
import { OsAlgo } from "@/components/labs/os-algo";
import { OsLabTraining } from "@/components/labs/os-lab-training";

const TABS = [
  { id: "labs", label: "Lab training" },
  { id: "terminal", label: "Command terminal" },
  { id: "algo", label: "Algorithm drills" },
  { id: "sched", label: "Scheduling simulator" },
  { id: "dead", label: "Deadlock (Banker)" },
];

export function OsLabTabs() {
  const [tab, setTab] = useState("labs");

  return (
    <div className="space-y-4 text-left" dir="ltr">
      <div className="flex flex-wrap gap-2">
        {TABS.map((t) => (
          <button
            key={t.id}
            onClick={() => setTab(t.id)}
            className={cn(
              "rounded-xl border px-3 py-2 text-xs font-medium",
              tab === t.id
                ? "border-violet-500/50 bg-violet-500/15 text-violet-200"
                : "border-zinc-800 bg-zinc-950/40 text-zinc-400"
            )}
          >
            {t.label}
          </button>
        ))}
      </div>

      {tab === "labs" && <OsLabTraining />}
      {tab === "terminal" && <OsTerminal />}
      {tab === "algo" && <OsAlgo />}
      {tab === "sched" && <OsScheduler />}
      {tab === "dead" && <OsDeadlock />}
    </div>
  );
}
