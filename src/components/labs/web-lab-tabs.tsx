"use client";

import { useState } from "react";
import { cn } from "@/lib/utils";
import { WebEditor } from "@/components/labs/web-editor";
import { WebProject } from "@/components/labs/web-project";

const TABS = [
  { id: "exercises", label: "تمارين قصيرة" },
  { id: "project", label: "المشروع المتكامل" },
];

export function WebLabTabs() {
  const [tab, setTab] = useState("exercises");

  return (
    <div className="space-y-4">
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

      {tab === "exercises" && <WebEditor />}
      {tab === "project" && <WebProject />}
    </div>
  );
}
