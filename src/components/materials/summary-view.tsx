import type { ReactNode } from "react";
import { hasArabic, isolateLatin } from "@/components/bidi";

type Block =
  | { type: "h"; text: string }
  | { type: "p"; text: string }
  | { type: "ul"; items: string[] }
  | { type: "ol"; items: string[] }
  | { type: "code"; code: string };

const BULLET = /^\s*[-*]\s+/;
const NUMBERED = /^\s*\d+[.)]\s+/;
const HEADING = /^#{2,3}\s+/;
const FENCE = /^\s*```/;

function parseSummary(markdown: string): Block[] {
  const lines = markdown.replace(/\r\n/g, "\n").split("\n");
  const blocks: Block[] = [];
  let i = 0;

  while (i < lines.length) {
    const line = lines[i];
    if (line.trim() === "") {
      i += 1;
      continue;
    }
    if (FENCE.test(line)) {
      const code: string[] = [];
      i += 1;
      while (i < lines.length && !FENCE.test(lines[i])) {
        code.push(lines[i]);
        i += 1;
      }
      i += 1;
      blocks.push({ type: "code", code: code.join("\n") });
      continue;
    }
    if (HEADING.test(line)) {
      blocks.push({ type: "h", text: line.replace(HEADING, "").trim() });
      i += 1;
      continue;
    }
    if (BULLET.test(line)) {
      const items: string[] = [];
      while (i < lines.length && BULLET.test(lines[i])) {
        items.push(lines[i].replace(BULLET, "").trim());
        i += 1;
      }
      blocks.push({ type: "ul", items });
      continue;
    }
    if (NUMBERED.test(line)) {
      const items: string[] = [];
      while (i < lines.length && NUMBERED.test(lines[i])) {
        items.push(lines[i].replace(NUMBERED, "").trim());
        i += 1;
      }
      blocks.push({ type: "ol", items });
      continue;
    }
    const paragraph: string[] = [];
    while (
      i < lines.length &&
      lines[i].trim() !== "" &&
      !HEADING.test(lines[i]) &&
      !BULLET.test(lines[i]) &&
      !NUMBERED.test(lines[i]) &&
      !FENCE.test(lines[i])
    ) {
      paragraph.push(lines[i].trim());
      i += 1;
    }
    blocks.push({ type: "p", text: paragraph.join(" ") });
  }

  return blocks;
}

function Inline({ text }: { text: string }) {
  const nodes: ReactNode[] = [];
  const token = /(\*\*[^*]+\*\*|`[^`]+`)/g;
  let last = 0;
  let key = 0;

  for (const match of text.matchAll(token)) {
    const start = match.index ?? 0;
    if (start > last) {
      const chunk = text.slice(last, start);
      nodes.push(<span key={`t${key++}`}>{hasArabic(chunk) ? isolateLatin(chunk) : chunk}</span>);
    }
    const value = match[0];
    if (value.startsWith("**")) {
      const inner = value.slice(2, -2);
      nodes.push(
        <strong key={`b${key++}`} className="font-semibold text-zinc-100">
          {hasArabic(inner) ? inner : <bdi>{inner}</bdi>}
        </strong>,
      );
    } else {
      nodes.push(
        <code
          key={`c${key++}`}
          dir="ltr"
          className="mx-0.5 inline-block rounded bg-zinc-800/70 px-1 py-0.5 align-middle font-mono text-[11px] text-violet-200"
        >
          {value.slice(1, -1)}
        </code>,
      );
    }
    last = start + value.length;
  }

  if (last < text.length) {
    const chunk = text.slice(last);
    nodes.push(<span key={`t${key++}`}>{hasArabic(chunk) ? isolateLatin(chunk) : chunk}</span>);
  }

  return <>{nodes}</>;
}

/** Renders the lesson explanation: headings, bullets, numbered points, code. */
export function SummaryView({ markdown }: { markdown: string }) {
  const blocks = parseSummary(markdown);

  return (
    <div className="space-y-3">
      {blocks.map((block, index) => {
        if (block.type === "h") {
          return (
            <h3
              key={index}
              dir={hasArabic(block.text) ? "rtl" : "ltr"}
              className="flex items-center gap-2 pt-1 text-[11px] font-semibold uppercase tracking-wide text-violet-300/90"
            >
              <span className="h-1 w-1 rounded-full bg-violet-400" />
              {hasArabic(block.text) ? isolateLatin(block.text) : block.text}
            </h3>
          );
        }
        if (block.type === "code") {
          // A block of real code stays LTR; a block that is mostly Arabic prose
          // (a diagram or a pseudo-code sketch) is laid out RTL line by line so
          // the Arabic reads correctly and the Latin runs keep their direction.
          if (hasArabic(block.code)) {
            return (
              <div
                key={index}
                dir="rtl"
                className="overflow-x-auto rounded-xl border border-zinc-800 bg-zinc-950 p-3 font-mono text-[11px] leading-6 text-zinc-200 sm:text-[12px]"
              >
                {block.code.split("\n").map((line, lineIndex) => (
                  <div key={lineIndex} className="whitespace-pre-wrap">
                    {line === "" ? "\u00a0" : isolateLatin(line)}
                  </div>
                ))}
              </div>
            );
          }
          return (
            <pre
              key={index}
              dir="ltr"
              className="overflow-x-auto rounded-xl border border-zinc-800 bg-zinc-950 p-3 text-left font-mono text-[11px] leading-6 text-zinc-200 sm:text-[12px]"
            >
              <code>{block.code}</code>
            </pre>
          );
        }
        if (block.type === "ul" || block.type === "ol") {
          const ordered = block.type === "ol";
          const List = ordered ? "ol" : "ul";
          return (
            <List key={index} dir="rtl" className="space-y-1.5">
              {block.items.map((item, itemIndex) => (
                <li key={itemIndex} className="flex gap-2 text-[13px] leading-6 text-zinc-300">
                  <span
                    className={`mt-2 h-1 w-1 shrink-0 rounded-full ${
                      ordered ? "bg-violet-400/70" : "bg-zinc-600"
                    }`}
                  />
                  <span className="min-w-0 flex-1">
                    <Inline text={item} />
                  </span>
                </li>
              ))}
            </List>
          );
        }
        return (
          <p
            key={index}
            dir={hasArabic(block.text) ? "rtl" : "ltr"}
            className="text-[13px] leading-7 text-zinc-300 sm:text-sm"
          >
            <Inline text={block.text} />
          </p>
        );
      })}
    </div>
  );
}
