import Link from "next/link";
import { ArrowRight, Code2 } from "lucide-react";
import { requireAuthWithProfile } from "@/services/auth.service";
import { WebLabTabs } from "@/components/labs/web-lab-tabs";

export const metadata = {
  title: "Web lab — HTML/CSS/JS | AntiDrive",
  robots: { index: false, follow: false },
};

export default async function WebLabPage() {
  await requireAuthWithProfile();

  return (
    <div className="space-y-6 max-w-3xl mx-auto">
      <div>
        <Link href="/labs" className="inline-flex items-center gap-1 text-xs text-zinc-500 hover:text-zinc-300">
          <ArrowRight className="h-3.5 w-3.5" /> اللابات
        </Link>
        <h1 className="mt-2 text-2xl font-bold text-white flex items-center gap-3">
          <span className="h-10 w-10 rounded-xl bg-sky-500/10 border border-sky-500/20 flex items-center justify-center">
            <Code2 className="h-5 w-5 text-sky-400" />
          </span>
          Lab — HTML / CSS / JS
        </h1>
        <p className="text-zinc-400 text-sm mt-2 ml-[52px]">
          اكتب الصفحة وشوف النتيجة في المعاينة على طول، على نفس شكل تمارين اللاب.
        </p>
      </div>

      <WebLabTabs />
    </div>
  );
}
