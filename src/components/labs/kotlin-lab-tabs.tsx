"use client";

import { useState } from "react";
import { cn } from "@/lib/utils";
import { CodeLab } from "@/components/labs/code-lab";
import { KotlinPrograms } from "@/components/labs/kotlin-programs";
import { KOTLIN_EXERCISES } from "@/lib/lab-exercises";

const TABS = [
  { id: "programs", label: "برامج خطوة بخطوة" },
  { id: "exercises", label: "تمارين" },
];

export function KotlinLabTabs() {
  const [tab, setTab] = useState("programs");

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

      {tab === "programs" && <KotlinPrograms />}
      {tab === "exercises" && (
        <CodeLab
          exercises={KOTLIN_EXERCISES}
          note="التشيك هنا على شكل الحل (العناصر المطلوبة) مش تنفيذ فعلي للكود — التشغيل الفعلي محتاج كومبايلر Kotlin على السيرفر."
        />
      )}
    </div>
  );
}
