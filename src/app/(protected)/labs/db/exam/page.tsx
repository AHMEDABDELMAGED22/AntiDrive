import Link from "next/link";
import { ArrowRight, Database } from "lucide-react";
import { requireAuthWithProfile } from "@/services/auth.service";
import { DbExam } from "@/components/labs/db-exam";

export const metadata = {
  title: "DB practical exam — 20 points | AntiDrive",
  robots: { index: false, follow: false },
};

export default async function DbExamPage() {
  await requireAuthWithProfile();

  return (
    <div className="space-y-6 max-w-3xl mx-auto">
      <div>
        <Link href="/labs/db" className="inline-flex items-center gap-1 text-xs text-zinc-500 hover:text-zinc-300">
          <ArrowRight className="h-3.5 w-3.5" /> لاب SQL
        </Link>
        <h1 className="mt-2 text-2xl font-bold text-white flex items-center gap-3">
          <span className="h-10 w-10 rounded-xl bg-emerald-500/10 border border-emerald-500/20 flex items-center justify-center">
            <Database className="h-5 w-5 text-emerald-400" />
          </span>
          امتحان SQL العملي — 20 درجة
        </h1>
        <p className="text-zinc-400 text-sm mt-2 ml-[52px]">
          8 درجات إنشاء جدولين، و12 درجة على 6 استعلامات (WHERE، JOIN، GROUP BY، UPDATE، DELETE، INSERT).
        </p>
      </div>

      <DbExam />
    </div>
  );
}
