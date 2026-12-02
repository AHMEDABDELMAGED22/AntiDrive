import type { ElementType, ReactNode } from "react";

const ARABIC = /[\u0600-\u06FF\u0750-\u077F\u08A0-\u08FF\uFB50-\uFDFF\uFE70-\uFEFF]/;

/**
 * A run of Latin letters, digits and the punctuation/spaces that sit between
 * them. Runs are isolated so an Arabic sentence that embeds English terms
 * (JVM, var x: Int = 5, ...) keeps the English piece reading left-to-right
 * without flipping the words around it.
 */
const LATIN_RUN =
  /\$\{[^{}]*\}|\$[A-Za-z_][A-Za-z0-9_]*|[A-Za-z0-9](?:[A-Za-z0-9 \t.,:;!?'"()\[\]{}<>/\\_\-+*=&#@$%|~^]*[A-Za-z0-9])?(?:\(\))?/g;

export function hasArabic(text: string): boolean {
  return ARABIC.test(text);
}

export function isolateLatin(text: string): ReactNode[] {
  const parts: ReactNode[] = [];
  let last = 0;
  let key = 0;
  for (const match of text.matchAll(LATIN_RUN)) {
    const start = match.index ?? 0;
    if (start > last) parts.push(text.slice(last, start));
    parts.push(<bdi key={key++}>{match[0]}</bdi>);
    last = start + match[0].length;
  }
  if (last < text.length) parts.push(text.slice(last));
  return parts;
}

interface BidiTextProps {
  text: string;
  className?: string;
  as?: ElementType;
  /** Force a direction instead of deriving it from the text. */
  dir?: "rtl" | "ltr" | "auto";
}

/**
 * Renders mixed Arabic/Latin text. Arabic text gets `dir="rtl"` on the element
 * and every Latin run inside it becomes its own `<bdi>` isolate, so the
 * sentence direction never depends on which language happens to come first.
 */
export function BidiText({ text, className, as, dir }: BidiTextProps) {
  const Tag = (as ?? "span") as ElementType;
  const rtl = dir ? dir === "rtl" : hasArabic(text);
  return (
    <Tag dir={dir ?? (rtl ? "rtl" : "ltr")} className={className}>
      {rtl ? isolateLatin(text) : text}
    </Tag>
  );
}
