"use client";

import { useState } from "react";
import { ExternalLink, PlayCircle } from "lucide-react";
import type { LessonVideo, VideoKind } from "@/lib/types";
import { BidiText } from "@/components/bidi";

const KIND_LABEL: Record<VideoKind, string> = {
  explain: "شرح",
  lecture: "محاضرة",
  practice: "حل مسائل",
};

function embedUrl(url: string): string | null {
  const playlist = url.match(/[?&]list=([\w-]+)/);
  const video = url.match(/(?:youtu\.be\/|[?&]v=)([\w-]{6,})/);
  if (video) return `https://www.youtube.com/embed/${video[1]}`;
  if (playlist) return `https://www.youtube.com/embed/videoseries?list=${playlist[1]}`;
  return null;
}

interface Props {
  videos: LessonVideo[];
  subjectLevel?: boolean;
}

export function VideoList({ videos, subjectLevel = false }: Props) {
  const [activeId, setActiveId] = useState<string | null>(videos[0]?.id ?? null);
  const active = videos.find((video) => video.id === activeId) ?? videos[0] ?? null;
  const activeEmbed = active ? embedUrl(active.url) : null;

  if (videos.length === 0) {
    return (
      <p className="py-5 text-center text-sm text-zinc-500">
        {subjectLevel ? "مفيش فيديوهات للمادة دي لسه." : "مفيش فيديو للدرس ده لسه."}
      </p>
    );
  }

  return (
    <div className="space-y-3">
      {active && activeEmbed && (
        <div className="aspect-video w-full overflow-hidden rounded-xl border border-zinc-800">
          <iframe
            key={active.id}
            src={activeEmbed}
            title={active.title}
            allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture"
            allowFullScreen
            className="h-full w-full"
          />
        </div>
      )}

      <ul className="space-y-1.5">
        {videos.map((video) => {
          const isActive = active?.id === video.id;
          const isEmbeddable = Boolean(embedUrl(video.url));
          return (
            <li key={video.id}>
              <button
                type="button"
                onClick={() => setActiveId(video.id)}
                className={`flex w-full items-center gap-2.5 rounded-xl border px-3 py-2 text-right transition-colors ${
                  isActive
                    ? "border-violet-500/40 bg-violet-500/10"
                    : "border-zinc-800 bg-zinc-950/40 hover:border-zinc-700"
                }`}
              >
                <PlayCircle
                  className={`h-4 w-4 shrink-0 ${isActive ? "text-violet-300" : "text-zinc-500"}`}
                />
                <span className="min-w-0 flex-1">
                  <BidiText
                    as="span"
                    text={video.title}
                    className="block truncate text-[13px] text-zinc-200"
                  />
                  <span className="mt-0.5 flex items-center gap-2 text-[10.5px] text-zinc-500">
                    <span className="rounded border border-zinc-700 px-1 py-0.5">
                      {KIND_LABEL[video.kind]}
                    </span>
                    {!isEmbeddable && <span>هيتفتح في تاب جديد</span>}
                  </span>
                  {video.description && (
                    <span className="mt-1 block text-[11px] leading-5 text-zinc-400">{video.description}</span>
                  )}
                </span>
                {!isEmbeddable && <ExternalLink className="h-3.5 w-3.5 shrink-0 text-zinc-500" />}
              </button>

              {isActive && !isEmbeddable && (
                <a
                  href={video.url}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="mt-1.5 inline-flex items-center gap-1.5 rounded-lg border border-violet-500/30 px-3 py-1.5 text-xs text-violet-300 hover:border-violet-500/60"
                >
                  <ExternalLink className="h-3.5 w-3.5" /> افتح الفيديو
                </a>
              )}
            </li>
          );
        })}
      </ul>
    </div>
  );
}
