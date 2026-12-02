"use client";

import { useState } from "react";
import { cn } from "@/lib/utils";
import { WebEditor } from "@/components/labs/web-editor";
import { WebProject } from "@/components/labs/web-project";
import { WebExamExamples } from "@/components/labs/web-exam-examples";

const TABS = [
  { id: "examples", label: "أمثلة العملي" },
  { id: "project", label: "المشروع المتكامل" },
  { id: "exercises", label: "تمارين قصيرة" },
];

export function WebLabTabs() {
  const [tab, setTab] = useState("examples");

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

      {tab === "examples" && <WebExamExamples />}
      {tab === "project" && <WebProject />}
      {tab === "exercises" && <WebEditor />}
    </div>
  );
}
