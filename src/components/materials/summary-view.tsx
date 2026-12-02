import type { ReactNode } from "react";
import { AlertTriangle, Brain, CheckCircle2, Lightbulb, PenLine, Target, XCircle, Puzzle } from "lucide-react";
import { hasArabic, isolateLatin } from "@/components/bidi";

type CalloutKind = "note" | "warn" | "tip" | "idea" | "problem" | "solution" | "exam";

type Block =
  | { type: "h"; text: string }
  | { type: "p"; text: string }
  | { type: "ul"; items: string[] }
  | { type: "ol"; items: string[] }
  | { type: "code"; code: string }
  | { type: "callout"; kind: CalloutKind; lines: string[] }
  | { type: "def"; lines: string[] }
  | { type: "example"; lines: string[] }
  | { type: "answer"; lines: string[] }
  | { type: "table"; head: string[]; rows: string[][] };

const BULLET = /^\s*[-*]\s+/;
const NUMBERED = /^\s*\d+[.)]\s+/;
const HEADING = /^#{2,3}\s+/;
const FENCE = /^\s*```/;
const CALLOUT = /^\s*>\s*\[!(note|warn|tip|idea|problem|solution|exam)\]\s*/i;
const DEF_OPEN = /^\s*::def\s*$/i;
const EXAMPLE_OPEN = /^\s*::example\s*$/i;
const ANSWER_OPEN = /^\s*::answer\s*$/i;
const BLOCK_CLOSE = /^\s*::\s*$/;
const TABLE_ROW = /^\s*\|(.+)\|\s*$/;

function splitRow(line: string): string[] {
  const inner = line.trim().replace(/^\|/, "").replace(/\|$/, "");
  return inner.split("|").map((c) => c.trim());
}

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
    const callout = line.match(CALLOUT);
    if (callout) {
      const kind = callout[1].toLowerCase() as CalloutKind;
      const first = line.replace(CALLOUT, "").trim();
      const body: string[] = first ? [first] : [];
      i += 1;
      while (i < lines.length && /^\s*>/.test(lines[i])) {
        body.push(lines[i].replace(/^\s*>\s?/, "").trim());
        i += 1;
      }
      blocks.push({ type: "callout", kind, lines: body.filter((l) => l !== "") });
      continue;
    }
    if (DEF_OPEN.test(line) || EXAMPLE_OPEN.test(line) || ANSWER_OPEN.test(line)) {
      const isDef = DEF_OPEN.test(line);
      const isAnswer = ANSWER_OPEN.test(line);
      const body: string[] = [];
      i += 1;
      while (i < lines.length && !BLOCK_CLOSE.test(lines[i])) {
        body.push(lines[i]);
        i += 1;
      }
      i += 1;
      blocks.push(
        isAnswer ? { type: "answer", lines: body } : isDef ? { type: "def", lines: body } : { type: "example", lines: body },
      );
      continue;
    }
    if (TABLE_ROW.test(line)) {
      const rows: string[][] = [];
      while (i < lines.length && TABLE_ROW.test(lines[i])) {
        const cells = splitRow(lines[i]);
        if (!cells.every((c) => /^:?-{2,}:?$/.test(c))) rows.push(cells);
        i += 1;
      }
      const [head, ...rest] = rows;
      blocks.push({ type: "table", head: head ?? [], rows: rest });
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
      !FENCE.test(lines[i]) &&
      !CALLOUT.test(lines[i]) &&
      !DEF_OPEN.test(lines[i]) &&
      !EXAMPLE_OPEN.test(lines[i]) &&
      !ANSWER_OPEN.test(lines[i]) &&
      !TABLE_ROW.test(lines[i])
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
  const token = /(\*\*[^*]+\*\*|==[^=]+==|`[^`]+`)/g;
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
    } else if (value.startsWith("==")) {
      const inner = value.slice(2, -2);
      nodes.push(
        <span
          key={`m${key++}`}
          className="rounded bg-amber-400/15 px-1 py-0.5 font-semibold text-amber-100"
        >
          {hasArabic(inner) ? inner : <bdi>{inner}</bdi>}
        </span>,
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

const CALLOUT_STYLE: Record<CalloutKind, { Icon: typeof Lightbulb; label: string; box: string; title: string }> = {
  note: { Icon: Lightbulb, label: "ملاحظة", box: "border-sky-500/30 bg-sky-500/5", title: "text-sky-300" },
  warn: { Icon: AlertTriangle, label: "خد بالك", box: "border-amber-500/30 bg-amber-500/5", title: "text-amber-300" },
  tip: { Icon: Target, label: "نصيحة", box: "border-emerald-500/30 bg-emerald-500/5", title: "text-emerald-300" },
  idea: { Icon: Brain, label: "الفكرة", box: "border-violet-500/30 bg-violet-500/5", title: "text-violet-300" },
  problem: { Icon: XCircle, label: "المشكلة", box: "border-rose-500/30 bg-rose-500/5", title: "text-rose-300" },
  solution: { Icon: CheckCircle2, label: "الحل", box: "border-emerald-500/30 bg-emerald-500/5", title: "text-emerald-300" },
  exam: { Icon: PenLine, label: "بيجي في الامتحان", box: "border-fuchsia-500/30 bg-fuchsia-500/5", title: "text-fuchsia-300" },
};

function Prose({ lines, className = "" }: { lines: string[]; className?: string }) {
  return (
    <div className={`space-y-2 ${className}`}>
      {lines.map((line, index) => {
        if (line.trim() === "") return null;
        if (FENCE.test(line)) return null;
        if (BULLET.test(line) || NUMBERED.test(line)) {
          const ordered = NUMBERED.test(line);
          const text = line.replace(ordered ? NUMBERED : BULLET, "").trim();
          return (
            <div key={index} className="flex gap-2 text-[13px] leading-7 text-zinc-300">
              <span className={`mt-2.5 h-1.5 w-1.5 shrink-0 rounded-full ${ordered ? "bg-violet-400/80" : "bg-zinc-600"}`} />
              <span className="min-w-0 flex-1" dir={hasArabic(text) ? "rtl" : "ltr"}>
                <Inline text={text} />
              </span>
            </div>
          );
        }
        return (
          <p
            key={index}
            dir={hasArabic(line) ? "rtl" : "ltr"}
            className={`text-[13px] leading-7 text-zinc-300 sm:text-sm ${hasArabic(line) ? "text-right" : "text-left"}`}
          >
            <Inline text={line.trim()} />
          </p>
        );
      })}
    </div>
  );
}

/** Renders the lesson explanation: flowing prose, callouts, definition cards, tables, examples. */
export function SummaryView({ markdown }: { markdown: string }) {
  const blocks = parseSummary(markdown);
  let section = 0;

  return (
    <div dir="rtl" className="space-y-4 text-right">
      {blocks.map((block, index) => {
        if (block.type === "h") {
          section += 1;
          return (
            <h3
              key={index}
              dir={hasArabic(block.text) ? "rtl" : "ltr"}
              className="flex items-center gap-2.5 pt-2 text-sm font-bold text-white"
            >
              <span className="flex h-6 w-6 shrink-0 items-center justify-center rounded-lg bg-violet-500/15 text-[11px] font-semibold text-violet-300">
                {section}
              </span>
              <span>{hasArabic(block.text) ? isolateLatin(block.text) : block.text}</span>
            </h3>
          );
        }
        if (block.type === "def") {
          return (
            <div
              key={index}
              className="rounded-2xl border border-violet-500/30 bg-gradient-to-l from-violet-500/10 to-transparent p-4"
            >
              <Prose lines={block.lines} />
            </div>
          );
        }
        if (block.type === "example") {
          return (
            <div key={index} className="rounded-2xl border border-amber-500/30 bg-amber-500/5 p-4">
              <div className="mb-1.5 flex items-center gap-2 text-[11px] font-semibold text-amber-300">
                <Puzzle className="h-3.5 w-3.5" /> مثال محلول
              </div>
              <Prose lines={block.lines} />
            </div>
          );
        }
        if (block.type === "answer") {
          return (
            <div
              key={index}
              className="rounded-2xl border-2 border-amber-400/40 bg-amber-400/[0.07] p-4 shadow-[0_0_0_1px_rgba(251,191,36,0.08)]"
            >
              <div className="mb-2 flex items-center gap-2 text-[11px] font-semibold text-amber-300">
                <PenLine className="h-3.5 w-3.5" /> الجملة اللي تكتبها في الامتحان
              </div>
              <Prose lines={block.lines} className="[&_p]:text-[13.5px] [&_p]:font-medium [&_p]:text-amber-50" />
            </div>
          );
        }
        if (block.type === "callout") {
          const style = CALLOUT_STYLE[block.kind];
          return (
            <div key={index} className={`rounded-2xl border p-3.5 ${style.box}`}>
              <div className={`mb-1 flex items-center gap-2 text-[11px] font-semibold ${style.title}`}>
                <style.Icon className="h-3.5 w-3.5" /> {style.label}
              </div>
              <Prose lines={block.lines} />
            </div>
          );
        }
        if (block.type === "table") {
          return (
            <div key={index}>
              {/* Mobile: every row becomes a card with "header: value" lines */}
              <div dir="rtl" className="space-y-2 sm:hidden">
                {block.rows.map((row, ri) => (
                  <div key={ri} className="rounded-2xl border border-zinc-800 bg-zinc-900/40 p-3">
                    {row[0] && (
                      <div className="mb-1.5 text-[13px] font-semibold text-white" dir="auto">
                        <Inline text={row[0]} />
                      </div>
                    )}
                    <div className="space-y-1">
                      {row.slice(1).map((cell, ci) => (
                        <div key={ci} className="text-[12.5px] leading-6">
                          {block.head[ci + 1] && (
                            <div className="font-medium text-zinc-500" dir="auto">
                              {block.head[ci + 1]}
                            </div>
                          )}
                          <div className="text-zinc-300" dir="auto">
                            <Inline text={cell} />
                          </div>
                        </div>
                      ))}
                    </div>
                  </div>
                ))}
              </div>

              {/* Desktop: a normal table that wraps instead of overflowing */}
              <div dir="rtl" className="hidden overflow-x-auto rounded-2xl border border-zinc-800 sm:block">
                <table className="w-full table-fixed text-right text-[12.5px]" dir="rtl">
                  <thead className="bg-zinc-900/70">
                    <tr>
                      {block.head.map((cell, ci) => (
                        <th key={ci} className="px-3 py-2 align-top font-semibold text-zinc-200" dir="auto">
                          <span>{hasArabic(cell) ? isolateLatin(cell) : cell}</span>
                        </th>
                      ))}
                    </tr>
                  </thead>
                  <tbody>
                    {block.rows.map((row, ri) => (
                      <tr key={ri} className="border-t border-zinc-800/70">
                        {row.map((cell, ci) => (
                          <td key={ci} className="px-3 py-2 align-top text-zinc-300" dir="auto">
                            <span className="block break-words">
                              <Inline text={cell} />
                            </span>
                          </td>
                        ))}
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            </div>
          );
        }
        if (block.type === "code") {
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
                    className={`mt-2 h-1 w-1 shrink-0 rounded-full ${ordered ? "bg-violet-400/70" : "bg-zinc-600"}`}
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
            className={`text-[13px] leading-7 text-zinc-300 sm:text-sm ${hasArabic(block.text) ? "text-right" : "text-left"}`}
          >
            <Inline text={block.text} />
          </p>
        );
      })}
    </div>
  );
}
