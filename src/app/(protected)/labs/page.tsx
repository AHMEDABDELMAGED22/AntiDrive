import Link from "next/link";
import { FlaskConical, ArrowLeft, Cpu, Code2, Database, Terminal } from "lucide-react";
import { requireAuthWithProfile } from "@/services/auth.service";

export const metadata = {
  title: "Labs | AntiDrive",
  description: "Interactive lab practice: OS, Web, Kotlin and DB.",
  robots: { index: false, follow: false },
};

const LABS = [
  {
    href: "/labs/os",
    title: "OS — scheduling lab",
    body: "FCFS, SJF and Round Robin on the same processes, with a Gantt chart and waiting-time averages.",
    icon: Cpu,
    ready: true,
    tag: "IT303",
  },
  {
    href: "/labs/web",
    title: "Web — HTML/CSS/JS editor",
    body: "Write the page and see the result in a live preview, with exercises shaped like the lab sheet.",
    icon: Code2,
    ready: true,
    tag: "IT351",
  },
  {
    href: "/labs/kotlin",
    title: "Kotlin — code exercises",
    body: "Class and function exercises that really run and are checked against their expected output.",
    icon: Terminal,
    ready: true,
    tag: "IT301",
  },
  {
    href: "/labs/db",
    title: "DB — SQL queries",
    body: "Queries against a sample database with the same tables as the lecture.",
    icon: Database,
    ready: true,
    tag: "IT304",
  },
];

export default async function LabsPage() {
  await requireAuthWithProfile();

  return (
    <div className="space-y-6 max-w-4xl mx-auto">
      <div>
        <h1 className="text-2xl font-bold text-white flex items-center gap-3">
          <span className="h-10 w-10 rounded-xl bg-emerald-500/10 border border-emerald-500/20 flex items-center justify-center">
            <FlaskConical className="h-5 w-5 text-emerald-400" />
          </span>
          Labs
        </h1>
        <p className="text-zinc-400 text-sm mt-2 ml-[52px]">
          Interactive practice in lab order: OS, Web, Kotlin and DB.
        </p>
      </div>

      <div className="grid gap-4 sm:grid-cols-2">
        {LABS.map((lab) => {
          const Icon = lab.icon;
          const inner = (
            <div className="h-full rounded-2xl border border-zinc-800 bg-zinc-900/40 p-5 transition-colors hover:border-violet-500/40">
              <div className="flex items-start justify-between gap-3">
                <span className="h-10 w-10 shrink-0 rounded-xl bg-zinc-800/60 border border-zinc-700/60 flex items-center justify-center">
                  <Icon className="h-5 w-5 text-zinc-300" />
                </span>
                <span
                  className={
                    lab.ready
                      ? "rounded-full border border-emerald-500/30 bg-emerald-500/10 px-2.5 py-1 text-[11px] text-emerald-300"
                      : "rounded-full border border-zinc-700 bg-zinc-800/40 px-2.5 py-1 text-[11px] text-zinc-400"
                  }
                >
                  {lab.ready ? "Available" : "Coming soon"}
                </span>
              </div>
              <h2 className="mt-3 text-base font-semibold text-white">{lab.title}</h2>
              <p className="mt-1.5 text-xs leading-6 text-zinc-400">{lab.body}</p>
              <div className="mt-3 flex items-center justify-between text-[11px] text-zinc-500">
                <span>{lab.tag}</span>
                {lab.ready && (
                  <span className="inline-flex items-center gap-1 text-violet-300">
                    Start <ArrowLeft className="h-3.5 w-3.5" />
                  </span>
                )}
              </div>
            </div>
          );
          return lab.ready ? (
            <Link key={lab.href} href={lab.href}>
              {inner}
            </Link>
          ) : (
            <div key={lab.href} className="opacity-70">
              {inner}
            </div>
          );
        })}
      </div>
    </div>
  );
}
