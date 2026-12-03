"use client";

import { useEffect, useMemo, useRef, useState } from "react";
import { CheckCircle2, ChevronDown, Circle, Eye, EyeOff, Save } from "lucide-react";
import { revealWrittenModel, saveWrittenAnswer, saveWrittenChecks } from "@/services/written.service";
import type { WrittenPaperDetail, WrittenQuestion } from "@/lib/written-types";

type SaveState = "idle" | "saving" | "saved" | "error" | "demo";

function CheckpointRow({
  label,
  checked,
  onToggle,
}: {
  label: string;
  checked: boolean;
  onToggle: () => void;
}) {
  return (
    <button
      type="button"
      onClick={onToggle}
      className="flex w-full items-start gap-2 rounded-lg px-2 py-1.5 text-right transition-colors hover:bg-zinc-800/40"
    >
      <span className="mt-0.5 shrink-0">
        {checked ? (
          <CheckCircle2 className="h-4 w-4 text-emerald-400" />
        ) : (
          <Circle className="h-4 w-4 text-zinc-600" />
        )}
      </span>
      <span className={checked ? "text-[13px] leading-6 text-emerald-100" : "text-[13px] leading-6 text-zinc-300"}>
        {label}
      </span>
    </button>
  );
}

function QuestionCard({
  question,
  index,
  total,
}: {
  question: WrittenQuestion;
  index: number;
  total: number;
}) {
  const [body, setBody] = useState(question.my_answer?.body ?? "");
  const [checked, setChecked] = useState<string[]>(question.my_answer?.checked ?? []);
  const [open, setOpen] = useState(false);
  const [model, setModel] = useState<
    | null
    | {
        model_answer: string;
        model_answer_extra: string | null;
        model_answer_note: string | null;
        checkpoints: { id: string; label: string; weight: number; sort_order: number }[];
      }
  >(question.model_answer ? question : null);
  const [revealMsg, setRevealMsg] = useState("");
  const [revealing, setRevealing] = useState(false);
  const hasAnswer = body.trim().length > 0;
  const [save, setSave] = useState<SaveState>("idle");
  const timer = useRef<ReturnType<typeof setTimeout> | null>(null);
  const firstRender = useRef(true);

  const flushSave = async () => {
    if (timer.current) clearTimeout(timer.current);
    const res = await saveWrittenAnswer(question.id, body);
    if (res.demo) setSave("demo");
    else setSave(res.ok ? "saved" : "error");
    return res.ok;
  };

  const toggleOpen = async () => {
    if (open) {
      setOpen(false);
      return;
    }
    if (!hasAnswer) {
      setRevealMsg("اكتب إجابتك الأول، وبعدها الإجابة النموذجية هتظهر.");
      return;
    }
    setRevealMsg("");
    if (!model) {
      setRevealing(true);
      const saved = await flushSave();
      const res = saved ? await revealWrittenModel(question.id) : null;
      setRevealing(false);
      if (!res || !res.ok) {
        setRevealMsg(
          res && res.reason === "write_first"
            ? "اكتب إجابتك الأول، وبعدها الإجابة النموذجية هتظهر."
            : "مقدرتش أحفظ إجابتك أو أجيب الإجابة النموذجية. جرّب تاني."
        );
        return;
      }
      setModel(res);
    }
    setOpen(true);
  };

  useEffect(() => {
    if (firstRender.current) {
      firstRender.current = false;
      return;
    }
    if (timer.current) clearTimeout(timer.current);
    setSave("saving");
    timer.current = setTimeout(() => {
      void flushSave();
    }, 1100);
    return () => {
      if (timer.current) clearTimeout(timer.current);
    };
  }, [body, question.id]);

  const toggleCheckpoint = async (id: string) => {
    const next = checked.includes(id) ? checked.filter((row) => row !== id) : [...checked, id];
    setChecked(next);
    const res = await saveWrittenChecks(question.id, next);
    if (res.demo) setSave("demo");
  };

  const score = useMemo(() => {
    const cps = model?.checkpoints ?? question.checkpoints;
    const hit = cps.filter((c) => checked.includes(c.id));
    return {
      hit: hit.length,
      total: cps.length,
      marks: hit.reduce((sum, c) => sum + c.weight, 0),
    };
  }, [checked, model, question.checkpoints]);

  const words = body.trim() ? body.trim().split(/\s+/).length : 0;

  return (
    <article
      id={`q-${question.id}`}
      className="scroll-mt-20 rounded-2xl border border-zinc-800 bg-zinc-900/40 p-4 sm:p-5"
    >
      <header className="flex flex-wrap items-center gap-2">
        <span className="rounded-lg border border-zinc-700 bg-zinc-950 px-2 py-0.5 text-[11px] font-semibold text-zinc-300">
          {question.number ?? `سؤال ${index + 1}`}
        </span>
        {question.marks !== null && (
          <span className="rounded-lg border border-amber-500/30 bg-amber-500/10 px-2 py-0.5 text-[11px] text-amber-200">
            {question.marks} درجة
          </span>
        )}
        <span className="text-[11px] text-zinc-500">
          سؤال {index + 1} من {total}
        </span>
      </header>

      <p className="mt-3 text-[14px] leading-7 text-zinc-100" dir="auto">
        {question.prompt}
      </p>

      {question.prompt_extra && (
        <pre
          dir="ltr"
          className="mt-3 overflow-x-auto rounded-xl border border-zinc-800 bg-zinc-950 p-3 font-mono text-[12px] leading-5 text-zinc-300"
        >
          {question.prompt_extra}
        </pre>
      )}

      <div className="mt-4">
        <div className="mb-1.5 flex items-center justify-between gap-2">
          <label className="text-[11px] font-semibold uppercase tracking-wide text-zinc-500" dir="rtl">
            إجابتك
          </label>
          <span className="text-[11px] text-zinc-500">
            {words > 0 ? `${words} كلمة` : "لسه مكتبتش"}
            {save === "saving" && " · بيتحفظ..."}
            {save === "saved" && " · اتحفظ ✓"}
            {save === "demo" && " · معاينة: مش بيتحفظ على السيرفر"}
            {save === "error" && " · الحفظ فشل، جرّب تاني"}
          </span>
        </div>
        <textarea
          value={body}
          onChange={(event) => setBody(event.target.value)}
          onBlur={() => {
            if (hasAnswer) void flushSave();
          }}
          dir="auto"
          placeholder="اكتب إجابتك هنا زي ما هتكتبها في الورقة — بالنقاط أو بالكود، وبعدين قارنها بالإجابة النموذجية."
          className="h-52 w-full resize-y rounded-xl border border-zinc-800 bg-zinc-950 p-3 text-[13.5px] leading-7 text-zinc-200 outline-none focus:border-violet-500"
        />
      </div>

      <div className="mt-3 flex flex-wrap items-center gap-2">
        <button
          type="button"
          onClick={() => void toggleOpen()}
          disabled={revealing}
          className="inline-flex items-center gap-1.5 rounded-xl border border-violet-500/40 bg-violet-500/15 px-3.5 py-2 text-xs font-semibold text-violet-200 hover:bg-violet-500/25"
        >
          {open ? <EyeOff className="h-3.5 w-3.5" /> : <Eye className="h-3.5 w-3.5" />}
          {revealing ? "ثواني..." : open ? "اقفل الإجابة النموذجية" : "شوف الإجابة النموذجية"}
          <ChevronDown className={`h-3.5 w-3.5 transition-transform ${open ? "rotate-180" : ""}`} />
        </button>
        <span className="inline-flex items-center gap-1 text-[11px] text-zinc-500">
          <Save className="h-3 w-3" /> الحفظ تلقائي
        </span>
        {revealMsg && (
          <span className="text-[11px] text-amber-300" dir="rtl">
            {revealMsg}
          </span>
        )}
      </div>

      {open && model && (
        <div className="mt-4 space-y-3 rounded-xl border border-emerald-500/25 bg-emerald-500/5 p-3.5">
          <div>
            <p className="mb-1 text-[11px] font-semibold uppercase tracking-wide text-emerald-300/80" dir="rtl">
              الإجابة النموذجية
            </p>
            <p className="whitespace-pre-wrap text-[13.5px] leading-7 text-emerald-50" dir="auto">
              {model.model_answer}
            </p>
          </div>

          {model.model_answer_extra && (
            <pre
              dir="ltr"
              className="overflow-x-auto rounded-lg border border-emerald-500/20 bg-zinc-950 p-3 font-mono text-[12px] leading-5 text-emerald-100"
            >
              {model.model_answer_extra}
            </pre>
          )}

          {model.model_answer_note && (
            <p className="text-[11px] text-emerald-300/70" dir="rtl">
              {model.model_answer_note}
            </p>
          )}

          {model.checkpoints.length > 0 && (
            <div className="rounded-xl border border-zinc-800 bg-zinc-950/60 p-3">
              <div className="mb-2 flex items-center justify-between gap-2">
                <p className="text-[11px] font-semibold uppercase tracking-wide text-zinc-400" dir="rtl">
                  النقاط اللي الإجابة الكاملة لازم تحتويها
                </p>
                <span className="text-[11px] text-zinc-500">
                  {score.hit} من {score.total}
                </span>
              </div>
              <div className="space-y-0.5">
                {model.checkpoints.map((checkpoint) => (
                  <CheckpointRow
                    key={checkpoint.id}
                    label={checkpoint.label}
                    checked={checked.includes(checkpoint.id)}
                    onToggle={() => toggleCheckpoint(checkpoint.id)}
                  />
                ))}
              </div>
              <p className="mt-2 border-t border-zinc-800 pt-2 text-[11px] leading-6 text-zinc-500" dir="rtl">
                علّم على اللي إجابتك فيه فعلًا. الدرجة هنا بتتحسب من النقاط اللي علّمتها بنفسك — مفيش تصحيح
                آلي للنص الحر.
              </p>
            </div>
          )}
        </div>
      )}
    </article>
  );
}

export function WrittenPaperView({ paper }: { paper: WrittenPaperDetail }) {
  const answered = paper.questions.filter((question) => (question.my_answer?.body ?? "").trim().length > 0).length;

  return (
    <div className="space-y-5">
      <div className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-4">
        <div className="flex flex-wrap items-center gap-2 text-[11px] text-zinc-400">
          {paper.academic_year && (
            <span className="rounded-lg border border-zinc-700 bg-zinc-950 px-2 py-0.5">{paper.academic_year}</span>
          )}
          {paper.exam_date && <span className="rounded-lg border border-zinc-700 bg-zinc-950 px-2 py-0.5">{paper.exam_date}</span>}
          {paper.duration && <span className="rounded-lg border border-zinc-700 bg-zinc-950 px-2 py-0.5">{paper.duration}</span>}
          {paper.marks_total !== null && (
            <span className="rounded-lg border border-zinc-700 bg-zinc-950 px-2 py-0.5">{paper.marks_total} درجة</span>
          )}
        </div>
        <p className="mt-3 text-[13px] leading-6 text-zinc-300" dir="rtl">
          {paper.questions.length} سؤال مقالي — جاوبت على {answered}. اكتب إجابتك الأول، وبعدها افتح الإجابة
          النموذجية وقارن نقطة بنقطة.
        </p>
        {paper.source_note && (
          <p className="mt-2 text-[11px] text-zinc-500" dir="rtl">
            {paper.source_note}
          </p>
        )}
      </div>

      {paper.questions.map((question, index) => (
        <QuestionCard key={question.id} question={question} index={index} total={paper.questions.length} />
      ))}
    </div>
  );
}
