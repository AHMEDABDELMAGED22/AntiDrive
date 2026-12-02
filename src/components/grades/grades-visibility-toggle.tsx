"use client";

import { useState, useTransition } from "react";
import { useRouter } from "next/navigation";
import { setHideGradesAction } from "@/actions/preferences.actions";
import { Eye, EyeOff, Loader2 } from "lucide-react";

interface Props {
  /** "hide" is the small link while grades are shown, "show" is the button in the hidden state. */
  variant: "hide" | "show";
}

export function GradesVisibilityToggle({ variant }: Props) {
  const router = useRouter();
  const [pending, startTransition] = useTransition();
  const [error, setError] = useState<string | null>(null);

  function toggle(next: boolean) {
    setError(null);
    startTransition(async () => {
      const result = await setHideGradesAction(next);
      if (result?.error) {
        setError(result.error);
        return;
      }
      router.refresh();
    });
  }

  const isShow = variant === "show";

  return (
    <div className="flex flex-col items-end gap-1">
      <button
        type="button"
        onClick={() => toggle(isShow ? false : true)}
        disabled={pending}
        className={
          isShow
            ? "inline-flex items-center gap-2 rounded-lg bg-violet-600 hover:bg-violet-700 disabled:opacity-60 px-4 py-2 text-sm font-medium text-white transition-colors"
            : "inline-flex items-center gap-2 text-xs text-zinc-400 hover:text-zinc-200 transition-colors"
        }
      >
        {pending ? (
          <Loader2 className="h-4 w-4 animate-spin" />
        ) : isShow ? (
          <Eye className="h-4 w-4" />
        ) : (
          <EyeOff className="h-4 w-4" />
        )}
        <span>{isShow ? "إظهار درجتي" : "مش عايز أشوف درجتي"}</span>
      </button>
      {error && <span className="text-xs text-red-400">{error}</span>}
    </div>
  );
}
