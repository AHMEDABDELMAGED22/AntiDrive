"use client";

import { useState } from "react";
import { cn } from "@/lib/utils";
import type { LabExercise } from "@/lib/lab-exercises";
import { LAB_SEED_SQL } from "@/lib/sql-exam";

export function CodeLab({ exercises, note }: { exercises: LabExercise[]; note: string }) {
  const [ex, setEx] = useState(exercises[0]);
  const [code, setCode] = useState(exercises[0].starter);
  const [checked, setChecked] = useState<Record<string, boolean> | null>(null);
  const [sqlError, setSqlError] = useState<{ text: string; kind: "run" | "result" } | null>(null);
  const [showModel, setShowModel] = useState(false);

  const pick = (e: LabExercise) => {
    setEx(e);
    setCode(e.starter);
    setChecked(null);
    setShowModel(false);
    setSqlError(null);
  };

  const run = async () => {
    setSqlError(null);

    // For SQL exercises the statement has to actually run: keyword matching alone accepts
    // misspelled or broken SQL. A syntax error means no credit, whatever the keywords say.
    if (ex.language === "sql") {
      try {
        const mod = await import("sql.js");
        const init = (mod.default ?? mod) as unknown as (cfg: {
          locateFile: (f: string) => string;
        }) => Promise<{
          Database: new () => {
            run: (sql: string) => void;
            exec: (sql: string) => { values: unknown[][] }[];
            close: () => void;
          };
        }>;
        const SQL = await init({ locateFile: (f: string) => `/${f}` });

        const runSql = (sql: string) => {
          const db = new SQL.Database();
          db.run(LAB_SEED_SQL);
          const cleaned = sql.replace(/\bCOMMIT\b/gi, " ").trim();
          if (cleaned === "") {
            db.close();
            throw new Error("اكتب استعلام الأول.");
          }
          const out = db.exec(cleaned);
          db.close();
          const rows = out.length ? out[out.length - 1].values : [];
          return rows
            .map((row) => row.map((cell) => (cell === null ? "null" : String(cell))).join("|"))
            .sort();
        };

        const mine = runSql(code);
        // The model answer defines what a correct result looks like. When both queries return
        // rows they must match, so a query that runs but answers a different question fails.
        let model: string[] | null = null;
        try {
          model = runSql(ex.model);
        } catch {
          model = null;
        }
        if (model && model.length > 0 && mine.join("\n") !== model.join("\n")) {
          setChecked({});
          setSqlError({
            kind: "result",
            text: `النتيجة مختلفة عن المطلوب — نتيجتك ${mine.length} صف، والمطلوب ${model.length} صف.`,
          });
          return;
        }
      } catch (err) {
        setChecked({});
        setSqlError({ kind: "run", text: (err as Error).message });
        return;
      }
    }

    const result: Record<string, boolean> = {};
    for (const c of ex.checks) {
      result[c.label] = new RegExp(c.check, "m").test(code);
    }
    setChecked(result);
  };

  const passed = checked ? Object.values(checked).filter(Boolean).length : 0;

  return (
    <div className="space-y-4">
      <div className="flex flex-wrap gap-2">
        {exercises.map((e) => (
          <button
            key={e.id}
            onClick={() => pick(e)}
            className={cn(
              "rounded-xl border px-3 py-2 text-xs font-medium transition-colors",
              ex.id === e.id
                ? "border-violet-500/50 bg-violet-500/15 text-violet-200"
                : "border-zinc-800 bg-zinc-950/40 text-zinc-400 hover:text-zinc-200"
            )}
          >
            {e.title}
          </button>
        ))}
      </div>

      <p className="text-xs leading-6 text-zinc-400">{ex.task}</p>

      <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-3">
        <div className="mb-2 flex items-center justify-between">
          <span className="text-[11px] font-semibold uppercase tracking-wide text-zinc-500">{ex.language}</span>
          <button onClick={() => setCode(ex.starter)} className="text-[11px] text-zinc-500 hover:text-zinc-300">
            رجّع البداية
          </button>
        </div>
        <textarea
          value={code}
          onChange={(e) => {
            setCode(e.target.value);
            setChecked(null);
            setSqlError(null);
          }}
          spellCheck={false}
          dir="ltr"
          className="h-56 w-full resize-y rounded-xl border border-zinc-800 bg-zinc-950 p-3 font-mono text-[12px] leading-5 text-zinc-200 outline-none focus:border-violet-500"
        />
      </div>

      <div className="flex flex-wrap gap-2">
        <button
          onClick={run}
          className="rounded-xl border border-violet-500/40 bg-violet-500/15 px-4 py-2 text-sm font-medium text-violet-200 hover:bg-violet-500/25"
        >
          اتشيك على الحل
        </button>
        <button
          onClick={() => setShowModel((v) => !v)}
          className="rounded-xl border border-zinc-800 bg-zinc-950/40 px-4 py-2 text-sm text-zinc-300 hover:text-white"
        >
          {showModel ? "اخفي الإجابة النموذجية" : "شوف الإجابة النموذجية"}
        </button>
      </div>

      {sqlError && (
        <div className="rounded-2xl border border-rose-500/30 bg-rose-500/5 p-3 text-xs leading-6 text-rose-200">
          {sqlError.kind === "run" ? "الاستعلام مش بيتنفّذ: " : "الاستعلام شغال بس "}
          <span className="font-mono" dir="ltr">{sqlError.text}</span>
          <div className="mt-1 text-rose-300/80">
            {sqlError.kind === "run"
              ? "مفيش أي بند بيتحسب لحد ما الـSQL يبقى صالح — التصحيح بيشتغل الاستعلام فعلًا مش بس بيدوّر على كلمات."
              : "الاستعلام بيتنفّذ عادي، بس بيرجّع نتيجة غير اللي المطلوب. راجع الشرط والترتيب والأعمدة."}
          </div>
        </div>
      )}

      {checked && (
        <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-4">
          <div className="mb-2 text-xs text-zinc-400">
            {passed} من {ex.checks.length} مطلوب متحقق
          </div>
          <ul className="space-y-1.5">
            {ex.checks.map((c) => (
              <li key={c.label} className="flex items-center gap-2 text-xs">
                <span className={checked[c.label] ? "text-emerald-400" : "text-rose-400"}>
                  {checked[c.label] ? "✓" : "✕"}
                </span>
                <span className={checked[c.label] ? "text-zinc-300" : "text-zinc-500"}>{c.label}</span>
              </li>
            ))}
          </ul>
        </div>
      )}

      {showModel && (
        <pre
          dir="ltr"
          className="overflow-x-auto rounded-2xl border border-zinc-800 bg-zinc-950 p-4 text-[12px] leading-5 text-zinc-200"
        >
          {ex.model}
        </pre>
      )}

      <p className="text-xs leading-6 text-zinc-500">{note}</p>
    </div>
  );
}
