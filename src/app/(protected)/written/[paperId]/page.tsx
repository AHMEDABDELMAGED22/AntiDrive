import Link from "next/link";
import { notFound } from "next/navigation";
import { ArrowRight, PenLine } from "lucide-react";
import { requireAuthWithProfile } from "@/services/auth.service";
import { getWrittenPaper } from "@/services/written.service";
import { WrittenPaperView } from "@/components/written/written-paper";

export const metadata = {
  title: "ورقة امتحان | AntiDrive",
  robots: { index: false, follow: false },
};

export default async function WrittenPaperPage({
  params,
}: {
  params: Promise<{ paperId: string }>;
}) {
  await requireAuthWithProfile();
  const { paperId } = await params;
  const paper = await getWrittenPaper(paperId);
  if (!paper) notFound();

  return (
    <div className="mx-auto max-w-4xl space-y-5 study-fade">
      <div>
        <Link href="/written" className="inline-flex items-center gap-1 text-xs text-zinc-500 hover:text-zinc-300">
          <ArrowRight className="h-3.5 w-3.5" /> كل الأوراق
        </Link>
        <h1 className="mt-2 flex items-center gap-3 text-xl font-bold text-white">
          <span className="flex h-9 w-9 items-center justify-center rounded-xl border border-sky-500/20 bg-sky-500/10">
            <PenLine className="h-4.5 w-4.5 text-sky-400" />
          </span>
          <span dir="auto">
            {paper.subject_name} — {paper.label}
          </span>
        </h1>
      </div>

      <WrittenPaperView paper={paper} />
    </div>
  );
}
