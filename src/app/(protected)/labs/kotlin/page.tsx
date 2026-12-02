import Link from "next/link";
import { ArrowRight, Terminal } from "lucide-react";
import { requireAuthWithProfile } from "@/services/auth.service";
import { CodeLab } from "@/components/labs/code-lab";
import { KOTLIN_EXERCISES } from "@/lib/lab-exercises";

export const metadata = {
  title: "Kotlin lab | AntiDrive",
  robots: { index: false, follow: false },
};

export default async function KotlinLabPage() {
  await requireAuthWithProfile();

  return (
    <div className="space-y-6 max-w-3xl mx-auto">
      <div>
        <Link href="/labs" className="inline-flex items-center gap-1 text-xs text-zinc-500 hover:text-zinc-300">
          <ArrowRight className="h-3.5 w-3.5" /> اللابات
        </Link>
        <h1 className="mt-2 text-2xl font-bold text-white flex items-center gap-3">
          <span className="h-10 w-10 rounded-xl bg-amber-500/10 border border-amber-500/20 flex items-center justify-center">
            <Terminal className="h-5 w-5 text-amber-400" />
          </span>
          Lab — Kotlin
        </h1>
        <p className="text-zinc-400 text-sm mt-2 ml-[52px]">
          تمارين على كلاس ودوال واستثناءات ومجموعات، بنفس شكل أسئلة اللاب.
        </p>
      </div>

      <CodeLab
        exercises={KOTLIN_EXERCISES}
        note="التشيك هنا على شكل الحل (العناصر المطلوبة) مش تنفيذ فعلي للكود — التشغيل الفعلي محتاج كومبايلر Kotlin على السيرفر."
      />
    </div>
  );
}
