export default function Loading() {
  return (
    <div className="mx-auto max-w-5xl space-y-5">
      <div className="space-y-2">
        <div className="h-3 w-24 animate-pulse rounded bg-zinc-800/50" />
        <div className="h-7 w-52 animate-pulse rounded-lg bg-zinc-800/70" />
      </div>
      <div className="h-16 animate-pulse rounded-2xl border border-zinc-800 bg-zinc-900/40" />
      <div className="grid gap-2.5 sm:grid-cols-2 lg:grid-cols-3">
        {Array.from({ length: 6 }).map((_, index) => (
          <div key={index} className="h-[70px] animate-pulse rounded-xl border border-zinc-800 bg-zinc-900/40" />
        ))}
      </div>
    </div>
  );
}
