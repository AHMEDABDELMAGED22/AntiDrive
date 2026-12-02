"use client";

import { useEffect, useRef, useState } from "react";
import { cn } from "@/lib/utils";
import {
  CREATE_TASKS,
  QUERY_TASKS,
  SEED_SQL,
  sameRows,
  toSqlite,
  type ExamTask,
  type Row,
} from "@/lib/sql-exam";

type Db = {
  run: (sql: string) => void;
  exec: (sql: string) => { columns: string[]; values: Row[] }[];
  close: () => void;
};

type SqlJs = { Database: new () => Db };

type Result = { ok: boolean; points: number; message: string };

function rowsOf(db: Db, sql: string): Row[] {
  const out = db.exec(sql);
  return out.length ? (out[out.length - 1].values as Row[]) : [];
}

export function DbExam() {
  const SQLRef = useRef<SqlJs | null>(null);
  const [ready, setReady] = useState(false);
  const [stage, setStage] = useState<"create" | "query">("create");
  const [code, setCode] = useState<Record<string, string>>(() => {
    const init: Record<string, string> = {};
    for (const t of [...CREATE_TASKS, ...QUERY_TASKS]) init[t.id] = t.starter;
    return init;
  });
  const [results, setResults] = useState<Record<string, Result>>({});

  useEffect(() => {
    let cancelled = false;
    (async () => {
      const mod = await import("sql.js");
      const init = (mod.default ?? mod) as unknown as (cfg: { locateFile: (f: string) => string }) => Promise<SqlJs>;
      const SQL = await init({ locateFile: (f: string) => `/${f}` });
      if (!cancelled) {
        SQLRef.current = SQL;
        setReady(true);
      }
    })();
    return () => {
      cancelled = true;
    };
  }, []);

  const tasks = stage === "create" ? CREATE_TASKS : QUERY_TASKS;
  const total = tasks.reduce((s, t) => s + t.points, 0);
  const earned = tasks.reduce((s, t) => s + (results[t.id]?.ok ? t.points : 0), 0);

  const freshDb = (seed: string) => {
    const db = new (SQLRef.current as SqlJs).Database();
    db.run(seed);
    return db;
  };

  const checkCreate = (task: ExamTask): Result => {
    const db = freshDb("");
    const own = (code[task.id] || "").trim();
    if (!own || own === task.starter.trim()) {
      db.close();
      return { ok: false, points: 0, message: "لسه مكتبتش تعريف الجدول." };
    }
    try {
      // Only the student's own statement for this task runs here; the other table is a
      // separate task with its own starter text, and running it would fail every check.
      db.run(toSqlite(own));
    } catch (err) {
      db.close();
      return { ok: false, points: 0, message: `خطأ في التنفيذ: ${(err as Error).message}` };
    }
    const table = task.id === "c1" ? "departments" : "employees";
    const info = db.exec(`pragma table_info(${table})`);
    db.close();
    if (!info.length) {
      return { ok: false, points: 0, message: `الجدول ${table} مش موجود — اتأكد من الاسم والأمر.` };
    }
    const cols = info[0].values as Row[];
    const names = cols.map((c) => String(c[1]).toLowerCase());
    const pk = cols.filter((c) => Number(c[5]) > 0).map((c) => String(c[1]).toLowerCase());
    const notNull = cols.filter((c) => Number(c[3]) === 1).map((c) => String(c[1]).toLowerCase());

    const need =
      task.id === "c1"
        ? { cols: ["department_id", "department_name", "location_id"], pk: "department_id", notNull: "department_name" }
        : { cols: ["employee_id", "first_name", "last_name", "salary", "department_id"], pk: "employee_id", notNull: "" };

    const missing = need.cols.filter((c) => !names.includes(c));
    if (missing.length) return { ok: false, points: 0, message: `ناقص أعمدة: ${missing.join(", ")}` };
    if (!pk.includes(need.pk)) return { ok: false, points: 0, message: `${need.pk} لازم PRIMARY KEY.` };
    if (need.notNull && !notNull.includes(need.notNull)) {
      return { ok: false, points: 0, message: `${need.notNull} لازم NOT NULL.` };
    }
    return { ok: true, points: task.points, message: `تمام — ${table} اتعمل صح.` };
  };

  const checkQuery = (task: ExamTask): Result => {
    const expectedDb = freshDb(SEED_SQL);
    let expected: Row[] = [];
    try {
      expectedDb.run(toSqlite(task.reference));
      expected = rowsOf(expectedDb, task.check);
    } catch {
      expected = [];
    } finally {
      expectedDb.close();
    }

    const db = freshDb(SEED_SQL);
    try {
      db.run(toSqlite(code[task.id] || ""));
    } catch (err) {
      db.close();
      return { ok: false, points: 0, message: `خطأ في SQL: ${(err as Error).message}` };
    }
    let actual: Row[] = [];
    try {
      actual = rowsOf(db, task.check);
    } finally {
      db.close();
    }
    if (sameRows(actual, expected, task.ordered)) return { ok: true, points: task.points, message: "صح ✅" };
    return {
      ok: false,
      points: 0,
      message: `النتيجة مش مطابقة — المتوقع ${expected.length} صف، وطلع ${actual.length}.`,
    };
  };

  const grade = (task: ExamTask) => {
    if (!SQLRef.current) return;
    const res = stage === "create" ? checkCreate(task) : checkQuery(task);
    setResults((prev) => ({ ...prev, [task.id]: res }));
  };

  return (
    <div className="space-y-5">
      <div className="flex flex-wrap items-center gap-2">
        <button
          onClick={() => setStage("create")}
          className={cn(
            "rounded-xl border px-3.5 py-2 text-sm font-medium",
            stage === "create"
              ? "border-violet-500/50 bg-violet-500/15 text-violet-200"
              : "border-zinc-800 bg-zinc-950/40 text-zinc-400"
          )}
        >
          المرحلة ١ — إنشاء الجداول (8 درجات)
        </button>
        <button
          onClick={() => setStage("query")}
          className={cn(
            "rounded-xl border px-3.5 py-2 text-sm font-medium",
            stage === "query"
              ? "border-violet-500/50 bg-violet-500/15 text-violet-200"
              : "border-zinc-800 bg-zinc-950/40 text-zinc-400"
          )}
        >
          المرحلة ٢ — الاستعلامات (12 درجة)
        </button>
        <span className="ms-auto rounded-xl border border-zinc-800 bg-zinc-900/60 px-3 py-2 text-sm text-zinc-300">
          {earned} / {total}
        </span>
      </div>

      <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-3 text-xs leading-6 text-zinc-400">
        <div className="mb-1 font-semibold text-zinc-300">
          {stage === "create" ? "ابدأ بقاعدة فاضية — الجداول لسه مش موجودة." : "القاعدة فيها البيانات دي:"}
        </div>
        {stage === "create" ? (
          <div dir="ltr" className="space-y-1 font-mono text-[11px] text-zinc-500">
            <div>departments(department_id, department_name, location_id)</div>
            <div>employees(employee_id, first_name, last_name, salary, department_id)</div>
          </div>
        ) : (
          <div dir="ltr" className="space-y-1 font-mono text-[11px] text-zinc-500">
            <div>departments: 10 Administration · 20 Marketing · 50 Shipping · 80 Sales</div>
            <div>employees: 10 rows (King 24000 … Faviet 9000)</div>
          </div>
        )}
      </div>

      {!ready && <div className="text-xs text-amber-300">بيحمّل محرك SQL…</div>}

      {tasks.map((task) => {
        const res = results[task.id];
        return (
          <div key={task.id} className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-4 space-y-3">
            <div className="flex items-start justify-between gap-3">
              <div>
                <h3 className="text-sm font-semibold text-white">{task.title}</h3>
                <p className="mt-1 text-xs leading-6 text-zinc-400">{task.prompt}</p>
              </div>
              <span className="shrink-0 rounded-full border border-zinc-700 bg-zinc-800/40 px-2.5 py-1 text-[11px] text-zinc-300">
                {task.points} درجة
              </span>
            </div>
            <textarea
              value={code[task.id]}
              onChange={(e) => {
                const v = e.target.value;
                setCode((prev) => ({ ...prev, [task.id]: v }));
                setResults((prev) => {
                  const next = { ...prev };
                  delete next[task.id];
                  return next;
                });
              }}
              spellCheck={false}
              dir="ltr"
              className="h-28 w-full resize-y rounded-xl border border-zinc-800 bg-zinc-950 p-3 font-mono text-[12px] leading-5 text-zinc-200 outline-none focus:border-violet-500"
            />
            <div className="flex flex-wrap items-center gap-2">
              <button
                onClick={() => grade(task)}
                disabled={!ready}
                className="rounded-xl border border-violet-500/40 bg-violet-500/15 px-4 py-2 text-sm font-medium text-violet-200 hover:bg-violet-500/25 disabled:opacity-40"
              >
                نفّذ وصحّح
              </button>
              <button
                onClick={() => {
                  setCode((prev) => ({ ...prev, [task.id]: task.starter }));
                  setResults((prev) => {
                    const next = { ...prev };
                    delete next[task.id];
                    return next;
                  });
                }}
                className="rounded-xl border border-zinc-800 bg-zinc-950/40 px-3 py-2 text-xs text-zinc-400 hover:text-white"
              >
                رجّع البداية
              </button>
              {res && (
                <span className={res.ok ? "text-xs text-emerald-300" : "text-xs text-rose-300"}>
                  {res.ok ? `+${res.points} ` : ""}
                  {res.message}
                </span>
              )}
            </div>
          </div>
        );
      })}

      <p className="text-xs leading-6 text-zinc-500">
        الـSQL بيتنفذ فعليًا على قاعدة حقيقية جوه المتصفح (SQLite)، والتصحيح بمقارنة نتيجتك بنتيجة الاستعلام الصح — مفيش
        rubric. أوامر Oracle زي VARCHAR2 و NUMBER بتتحوّل تلقائي للأنواع المقابلة.
      </p>
    </div>
  );
}
