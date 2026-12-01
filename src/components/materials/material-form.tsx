"use client";

import { useMemo, useRef, useState, useTransition } from "react";
import { useRouter } from "next/navigation";
import { Loader2, Trash2, Upload } from "lucide-react";
import {
  addMaterialLinkAction,
  createLessonAction,
  deleteLessonAction,
  deleteMaterialAction,
  uploadMaterialAction,
} from "@/actions/material.actions";
import { MATERIAL_KINDS } from "@/lib/constants";
import type { GradeSubject } from "@/lib/types";

interface LessonOption {
  id: string;
  subject_id: string;
  number: number;
  title: string;
}

interface Props {
  subjects: GradeSubject[];
  lessons: LessonOption[];
}

const inputClass =
  "w-full rounded-xl border border-zinc-800 bg-zinc-900/60 px-3 py-2 text-sm text-white placeholder:text-zinc-500 focus:border-violet-500/50 focus:outline-none";

export function MaterialForm({ subjects, lessons }: Props) {
  const router = useRouter();
  const formRef = useRef<HTMLFormElement>(null);
  const [mode, setMode] = useState<"file" | "link" | "note">("file");
  const [subjectId, setSubjectId] = useState<string>("");
  const [error, setError] = useState<string | null>(null);
  const [done, setDone] = useState<string | null>(null);
  const [pending, startTransition] = useTransition();

  const lessonOptions = useMemo(
    () => lessons.filter((lesson) => lesson.subject_id === subjectId),
    [lessons, subjectId]
  );

  function submit(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault();
    const form = event.currentTarget;
    const formData = new FormData(form);
    const subject = subjects.find((item) => item.id === subjectId);
    if (subject) formData.set("subject_slug", subject.slug);

    setError(null);
    setDone(null);

    startTransition(async () => {
      const result =
        mode === "file"
          ? await uploadMaterialAction(formData)
          : await addMaterialLinkAction(formData);

      if ("error" in result && result.error) {
        setError(result.error);
        return;
      }
      formRef.current?.reset();
      setDone("تم الحفظ.");
      router.refresh();
    });
  }

  return (
    <form
      ref={formRef}
      onSubmit={submit}
      className="space-y-3 rounded-2xl border border-zinc-800 bg-zinc-900/40 p-5"
    >
      <div className="flex gap-2">
        {[
          { id: "file", label: "رفع ملف" },
          { id: "link", label: "لينك" },
          { id: "note", label: "ملاحظة" },
        ].map((tab) => (
          <button
            key={tab.id}
            type="button"
            onClick={() => setMode(tab.id as typeof mode)}
            className={`px-3 py-1.5 rounded-full text-xs border transition-colors ${
              mode === tab.id
                ? "bg-violet-500/15 border-violet-500/40 text-violet-300"
                : "border-zinc-800 text-zinc-400 hover:text-zinc-200"
            }`}
          >
            {tab.label}
          </button>
        ))}
      </div>

      <div className="grid gap-3 sm:grid-cols-3">
        <label className="space-y-1">
          <span className="text-xs text-zinc-400">المادة</span>
          <select
            name="subject_id"
            required
            className={inputClass}
            value={subjectId}
            onChange={(event) => setSubjectId(event.target.value)}
          >
            <option value="" disabled>
              اختار مادة
            </option>
            {subjects.map((subject) => (
              <option key={subject.id} value={subject.id}>
                {subject.name}
              </option>
            ))}
          </select>
        </label>

        <label className="space-y-1">
          <span className="text-xs text-zinc-400">الدرس</span>
          <select name="lesson_id" className={inputClass} defaultValue="">
            <option value="">على مستوى المادة</option>
            {lessonOptions.map((lesson) => (
              <option key={lesson.id} value={lesson.id}>
                L{lesson.number} — {lesson.title}
              </option>
            ))}
          </select>
        </label>

        <label className="space-y-1">
          <span className="text-xs text-zinc-400">النوع</span>
          <select name="kind" className={inputClass} defaultValue="slides">
            {MATERIAL_KINDS.map((kind) => (
              <option key={kind.value} value={kind.value}>
                {kind.label}
              </option>
            ))}
          </select>
        </label>
      </div>

      <label className="space-y-1 block">
        <span className="text-xs text-zinc-400">العنوان</span>
        <input name="title" required maxLength={200} className={inputClass} placeholder="مثال: Lecture 5 — Threads" />
      </label>

      <label className="space-y-1 block">
        <span className="text-xs text-zinc-400">وصف (اختياري)</span>
        <input name="description" maxLength={1000} className={inputClass} placeholder="سطر قصير يوضح الملف" />
      </label>

      {mode === "file" && (
        <label className="space-y-1 block">
          <span className="text-xs text-zinc-400">الملف (بحد أقصى 50 ميجا)</span>
          <input
            type="file"
            name="file"
            className="w-full text-sm text-zinc-300 file:mr-3 file:rounded-lg file:border-0 file:bg-violet-600 file:px-3 file:py-2 file:text-white"
          />
        </label>
      )}

      {mode === "link" && (
        <label className="space-y-1 block">
          <span className="text-xs text-zinc-400">اللينك</span>
          <input name="external_url" type="url" className={inputClass} placeholder="https://…" />
        </label>
      )}

      {mode === "note" && (
        <label className="space-y-1 block">
          <span className="text-xs text-zinc-400">نص الملاحظة</span>
          <textarea name="body_md" rows={5} className={inputClass} placeholder="اكتب الملاحظة…" />
        </label>
      )}

      {error && (
        <p className="text-xs text-red-400 border border-red-500/20 bg-red-500/10 rounded-lg px-3 py-2">
          {error}
        </p>
      )}
      {done && (
        <p className="text-xs text-emerald-400 border border-emerald-500/20 bg-emerald-500/10 rounded-lg px-3 py-2">
          {done}
        </p>
      )}

      <button
        type="submit"
        disabled={pending}
        className="inline-flex items-center gap-2 rounded-xl bg-violet-600 px-4 py-2 text-sm font-medium text-white hover:bg-violet-700 disabled:opacity-60"
      >
        {pending ? <Loader2 className="h-4 w-4 animate-spin" /> : <Upload className="h-4 w-4" />}
        حفظ
      </button>
    </form>
  );
}

export function LessonForm({ subjects }: { subjects: GradeSubject[] }) {
  const router = useRouter();
  const [error, setError] = useState<string | null>(null);
  const [pending, startTransition] = useTransition();

  return (
    <form
      onSubmit={(event) => {
        event.preventDefault();
        const form = event.currentTarget;
        const formData = new FormData(form);
        setError(null);
        startTransition(async () => {
          const result = await createLessonAction(formData);
          if ("error" in result && result.error) {
            setError(result.error);
            return;
          }
          form.reset();
          router.refresh();
        });
      }}
      className="space-y-3 rounded-2xl border border-zinc-800 bg-zinc-900/40 p-5"
    >
      <h2 className="text-sm font-semibold text-white">إضافة درس</h2>

      <div className="grid gap-3 sm:grid-cols-3">
        <label className="space-y-1">
          <span className="text-xs text-zinc-400">المادة</span>
          <select name="subject_id" required className={inputClass} defaultValue="">
            <option value="" disabled>
              اختار مادة
            </option>
            {subjects.map((subject) => (
              <option key={subject.id} value={subject.id}>
                {subject.name}
              </option>
            ))}
          </select>
        </label>

        <label className="space-y-1">
          <span className="text-xs text-zinc-400">رقم الدرس</span>
          <input name="number" type="number" step="0.1" min={1} required className={inputClass} placeholder="5.1" />
        </label>

        <label className="space-y-1">
          <span className="text-xs text-zinc-400">العنوان</span>
          <input name="title" required maxLength={200} className={inputClass} placeholder="Threads" />
        </label>
      </div>

      <label className="space-y-1 block">
        <span className="text-xs text-zinc-400">كود العرض (اختياري)</span>
        <input name="code" maxLength={12} className={inputClass} placeholder="3&4 أو 5.1" />
      </label>

      <label className="space-y-1 block">
        <span className="text-xs text-zinc-400">فيديو الدرس (اختياري)</span>
        <input name="video_url" type="url" className={inputClass} placeholder="https://youtu.be/…" />
      </label>

      <label className="space-y-1 block">
        <span className="text-xs text-zinc-400">شرح الدرس (اختياري)</span>
        <textarea name="summary_md" rows={4} className={inputClass} placeholder="اكتب شرح الدرس…" />
      </label>

      {error && (
        <p className="text-xs text-red-400 border border-red-500/20 bg-red-500/10 rounded-lg px-3 py-2">
          {error}
        </p>
      )}

      <button
        type="submit"
        disabled={pending}
        className="inline-flex items-center gap-2 rounded-xl border border-zinc-700 px-4 py-2 text-sm text-zinc-200 hover:border-violet-500/40 disabled:opacity-60"
      >
        {pending ? <Loader2 className="h-4 w-4 animate-spin" /> : null}
        إضافة الدرس
      </button>
    </form>
  );
}

export function DeleteMaterialButton({ materialId }: { materialId: string }) {
  const router = useRouter();
  const [pending, startTransition] = useTransition();

  return (
    <button
      type="button"
      disabled={pending}
      onClick={() => {
        const formData = new FormData();
        formData.set("material_id", materialId);
        startTransition(async () => {
          await deleteMaterialAction(formData);
          router.refresh();
        });
      }}
      className="text-zinc-500 hover:text-red-400 transition-colors disabled:opacity-50"
      aria-label="حذف"
    >
      {pending ? <Loader2 className="h-4 w-4 animate-spin" /> : <Trash2 className="h-4 w-4" />}
    </button>
  );
}

export function DeleteLessonButton({ lessonId }: { lessonId: string }) {
  const router = useRouter();
  const [pending, startTransition] = useTransition();

  return (
    <button
      type="button"
      disabled={pending}
      onClick={() => {
        const formData = new FormData();
        formData.set("lesson_id", lessonId);
        startTransition(async () => {
          await deleteLessonAction(formData);
          router.refresh();
        });
      }}
      className="text-zinc-500 hover:text-red-400 transition-colors disabled:opacity-50"
      aria-label="حذف الدرس"
    >
      {pending ? <Loader2 className="h-4 w-4 animate-spin" /> : <Trash2 className="h-4 w-4" />}
    </button>
  );
}
