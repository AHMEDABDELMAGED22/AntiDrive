import Link from "next/link";
import { ArrowRight, Cpu } from "lucide-react";
import { requireAuthWithProfile } from "@/services/auth.service";
import { OsScheduler } from "@/components/labs/os-scheduler";

export const metadata = {
  title: "OS lab — CPU scheduling | AntiDrive",
  robots: { index: false, follow: false },
};

export default async function OsLabPage() {
  await requireAuthWithProfile();

  return (
    <div className="space-y-6 max-w-3xl mx-auto">
      <div>
        <Link href="/labs" className="inline-flex items-center gap-1 text-xs text-zinc-500 hover:text-zinc-300">
          <ArrowRight className="h-3.5 w-3.5" /> اللابات
        </Link>
        <h1 className="mt-2 text-2xl font-bold text-white flex items-center gap-3">
          <span className="h-10 w-10 rounded-xl bg-violet-500/10 border border-violet-500/20 flex items-center justify-center">
            <Cpu className="h-5 w-5 text-violet-400" />
          </span>
          Lab — CPU Scheduling
        </h1>
        <p className="text-zinc-400 text-sm mt-2 ml-[52px]">
          عدّل العمليات، بدّل الخوارزمية، وشوف الـGantt والـwaiting time بيتحسبوا إزاي.
        </p>
      </div>

      <OsScheduler />
    </div>
  );
}
