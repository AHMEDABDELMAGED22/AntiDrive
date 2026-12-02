import Link from "next/link";
import { ArrowRight, Database } from "lucide-react";
import { requireAuthWithProfile } from "@/services/auth.service";
import { CodeLab } from "@/components/labs/code-lab";
import { DB_EXERCISES } from "@/lib/lab-exercises";

export const metadata = {
  title: "DB lab | AntiDrive",
  robots: { index: false, follow: false },
};

export default async function DbLabPage() {
  await requireAuthWithProfile();

  return (
    <div className="space-y-6 max-w-3xl mx-auto">
      <div>
        <Link href="/labs" className="inline-flex items-center gap-1 text-xs text-zinc-500 hover:text-zinc-300">
          <ArrowRight className="h-3.5 w-3.5" /> اللابات
        </Link>
        <h1 className="mt-2 text-2xl font-bold text-white flex items-center gap-3">
          <span className="h-10 w-10 rounded-xl bg-emerald-500/10 border border-emerald-500/20 flex items-center justify-center">
            <Database className="h-5 w-5 text-emerald-400" />
          </span>
          Lab — SQL
        </h1>
        <p className="text-zinc-400 text-sm mt-2 ml-[52px]">
          استعلامات على جداول employees و departments زي اللي في المحاضرة.
        </p>
      </div>

      <Link
        href="/labs/db/exam"
        className="flex items-center justify-between rounded-xl border border-emerald-500/30 bg-emerald-500/10 px-4 py-3 text-sm text-emerald-200 hover:bg-emerald-500/15"
      >
        <span>امتحان SQL العملي — 20 درجة، والاستعلام بيتنفذ فعليًا</span>
        <span>ابدأ ←</span>
      </Link>

      <CodeLab
        exercises={DB_EXERCISES}
        note="التشيك على عناصر الاستعلام (الأعمدة والشرط والتجميع) مش تنفيذ على قاعدة حقيقية."
      />
    </div>
  );
}
