"use client";

import { useMemo, useState, useTransition } from "react";
import {
  Download,
  ExternalLink,
  FileText,
  Loader2,
  Search,
  StickyNote,
} from "lucide-react";
import { getMaterialUrlAction } from "@/actions/material.actions";
import { MATERIAL_KINDS } from "@/lib/constants";
import type { Material, MaterialKind } from "@/lib/types";

interface Props {
  materials: Material[];
}

function formatSize(bytes: number) {
  if (!bytes) return "";
  if (bytes < 1024 * 1024) return `${Math.round(bytes / 1024)} KB`;
  return `${(bytes / (1024 * 1024)).toFixed(1)} MB`;
}

export function MaterialsList({ materials }: Props) {
  const [activeKind, setActiveKind] = useState<MaterialKind | "all">("all");
  const [query, setQuery] = useState("");
  const [pendingId, setPendingId] = useState<string | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [, startTransition] = useTransition();

  const counts = useMemo(() => {
    const map = new Map<MaterialKind, number>();
    for (const material of materials) {
      map.set(material.kind, (map.get(material.kind) ?? 0) + 1);
    }
    return map;
  }, [materials]);

  const visible = useMemo(() => {
    const needle = query.trim().toLowerCase();
    return materials.filter((material) => {
      if (activeKind !== "all" && material.kind !== activeKind) return false;
      if (!needle) return true;
      return (
        material.title.toLowerCase().includes(needle) ||
        (material.description ?? "").toLowerCase().includes(needle)
      );
    });
  }, [materials, activeKind, query]);

  function openMaterial(material: Material) {
    if (material.external_url) {
      window.open(material.external_url, "_blank", "noopener,noreferrer");
      return;
    }
    setError(null);
    setPendingId(material.id);
    startTransition(async () => {
      const result = await getMaterialUrlAction(material.id);
      setPendingId(null);
      if ("error" in result && result.error) {
        setError(result.error);
        return;
      }
      if ("url" in result && result.url) {
        window.open(result.url, "_blank", "noopener,noreferrer");
      }
    });
  }

  return (
    <div className="space-y-4">
      <div className="flex flex-wrap gap-2">
        <button
          type="button"
          onClick={() => setActiveKind("all")}
          className={`px-3 py-1.5 rounded-full text-xs font-medium border transition-colors ${
            activeKind === "all"
              ? "bg-violet-500/15 border-violet-500/40 text-violet-300"
              : "border-zinc-800 text-zinc-400 hover:text-zinc-200"
          }`}
        >
          الكل ({materials.length})
        </button>
        {MATERIAL_KINDS.filter((kind) => (counts.get(kind.value) ?? 0) > 0).map((kind) => (
          <button
            key={kind.value}
            type="button"
            onClick={() => setActiveKind(kind.value)}
            className={`px-3 py-1.5 rounded-full text-xs font-medium border transition-colors ${
              activeKind === kind.value
                ? "bg-violet-500/15 border-violet-500/40 text-violet-300"
                : "border-zinc-800 text-zinc-400 hover:text-zinc-200"
            }`}
          >
            {kind.label} ({counts.get(kind.value) ?? 0})
          </button>
        ))}
      </div>

      <div className="relative">
        <Search className="absolute right-3 top-1/2 -translate-y-1/2 h-4 w-4 text-zinc-500" />
        <input
          value={query}
          onChange={(event) => setQuery(event.target.value)}
          placeholder="دوّر على محاضرة أو ملف…"
          className="w-full rounded-xl border border-zinc-800 bg-zinc-900/60 py-2.5 pr-10 pl-3 text-sm text-white placeholder:text-zinc-500 focus:border-violet-500/50 focus:outline-none"
        />
      </div>

      {error && (
        <p className="text-xs text-red-400 border border-red-500/20 bg-red-500/10 rounded-lg px-3 py-2">
          {error}
        </p>
      )}

      {visible.length === 0 ? (
        <p className="text-sm text-zinc-500 py-8 text-center">مفيش حاجة هنا لسه.</p>
      ) : (
        <ul className="divide-y divide-zinc-800 rounded-xl border border-zinc-800 overflow-hidden">
          {visible.map((material) => (
            <li key={material.id} className="bg-zinc-900/40">
              <button
                type="button"
                onClick={() => openMaterial(material)}
                className="w-full flex items-center gap-3 px-4 py-3 text-right hover:bg-zinc-800/40 transition-colors"
              >
                <span className="h-8 w-8 rounded-lg bg-zinc-800 border border-zinc-700 flex items-center justify-center shrink-0">
                  {material.body_md ? (
                    <StickyNote className="h-4 w-4 text-amber-400" />
                  ) : (
                    <FileText className="h-4 w-4 text-zinc-400" />
                  )}
                </span>

                <span className="min-w-0 flex-1">
                  <span className="block text-sm text-zinc-100 truncate" dir="auto">
                    {material.title}
                  </span>
                  <span className="block text-[11px] text-zinc-500">
                    {formatSize(material.size_bytes)}
                    {material.description ? ` · ${material.description}` : ""}
                  </span>
                </span>

                {pendingId === material.id ? (
                  <Loader2 className="h-4 w-4 animate-spin text-violet-400" />
                ) : material.external_url ? (
                  <ExternalLink className="h-4 w-4 text-zinc-500" />
                ) : (
                  <Download className="h-4 w-4 text-zinc-500" />
                )}
              </button>
            </li>
          ))}
        </ul>
      )}
    </div>
  );
}
