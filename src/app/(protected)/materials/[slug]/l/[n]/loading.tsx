export default function Loading() {
  return (
    <div className="mx-auto max-w-4xl space-y-4">
      <div className="space-y-2">
        <div className="h-3 w-28 animate-pulse rounded bg-zinc-800/50" />
        <div className="h-6 w-3/4 animate-pulse rounded-lg bg-zinc-800/70" />
        <div className="h-3 w-40 animate-pulse rounded bg-zinc-800/50" />
      </div>
      <div className="h-24 animate-pulse rounded-2xl border border-zinc-800 bg-zinc-900/40" />
      <div className="h-40 animate-pulse rounded-2xl border border-zinc-800 bg-zinc-900/40" />
      <div className="h-20 animate-pulse rounded-2xl border border-violet-500/20 bg-violet-500/5" />
    </div>
  );
}
