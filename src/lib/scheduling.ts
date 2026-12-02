export interface LabProcess {
  id: string;
  name: string;
  arrival: number;
  burst: number;
}

export interface GanttBlock {
  id: string;
  name: string;
  start: number;
  end: number;
}

export interface ProcessStat {
  id: string;
  name: string;
  arrival: number;
  burst: number;
  start: number;
  finish: number;
  waiting: number;
  turnaround: number;
}

export interface ScheduleResult {
  blocks: GanttBlock[];
  stats: ProcessStat[];
  avgWaiting: number;
  avgTurnaround: number;
  makespan: number;
  algorithm: string;
}

function finish(blocks: GanttBlock[], processes: LabProcess[], algorithm: string): ScheduleResult {
  const first = new Map<string, number>();
  const last = new Map<string, number>();
  for (const block of blocks) {
    if (!first.has(block.id)) first.set(block.id, block.start);
    last.set(block.id, block.end);
  }
  const stats: ProcessStat[] = processes
    .filter((p) => first.has(p.id))
    .map((p) => {
      const start = first.get(p.id) as number;
      const end = last.get(p.id) as number;
      const turnaround = end - p.arrival;
      return {
        id: p.id,
        name: p.name,
        arrival: p.arrival,
        burst: p.burst,
        start,
        finish: end,
        waiting: turnaround - p.burst,
        turnaround,
      };
    })
    .sort((a, b) => a.arrival - b.arrival || a.name.localeCompare(b.name));
  const makespan = blocks.length ? Math.max(...blocks.map((b) => b.end)) : 0;
  const avg = (nums: number[]) => (nums.length ? nums.reduce((s, n) => s + n, 0) / nums.length : 0);
  return {
    blocks,
    stats,
    avgWaiting: Math.round(avg(stats.map((s) => s.waiting)) * 100) / 100,
    avgTurnaround: Math.round(avg(stats.map((s) => s.turnaround)) * 100) / 100,
    makespan,
    algorithm,
  };
}

export function fcfs(processes: LabProcess[]): ScheduleResult {
  const queue = [...processes].sort((a, b) => a.arrival - b.arrival || a.name.localeCompare(b.name));
  const blocks: GanttBlock[] = [];
  let time = 0;
  for (const p of queue) {
    if (time < p.arrival) time = p.arrival;
    blocks.push({ id: p.id, name: p.name, start: time, end: time + p.burst });
    time += p.burst;
  }
  return finish(blocks, processes, "FCFS");
}

export function sjf(processes: LabProcess[]): ScheduleResult {
  const remaining = [...processes];
  const blocks: GanttBlock[] = [];
  let time = 0;
  let done = 0;
  while (done < processes.length) {
    const ready = remaining.filter((p) => p.arrival <= time);
    if (!ready.length) {
      time = Math.min(...remaining.map((p) => p.arrival));
      continue;
    }
    ready.sort((a, b) => a.burst - b.burst || a.arrival - b.arrival || a.name.localeCompare(b.name));
    const pick = ready[0];
    blocks.push({ id: pick.id, name: pick.name, start: time, end: time + pick.burst });
    time += pick.burst;
    remaining.splice(remaining.indexOf(pick), 1);
    done += 1;
  }
  return finish(blocks, processes, "SJF");
}

export function roundRobin(processes: LabProcess[], quantum: number): ScheduleResult {
  const q = Math.max(1, Math.floor(quantum));
  const queue = [...processes].sort((a, b) => a.arrival - b.arrival || a.name.localeCompare(b.name));
  const left = new Map(queue.map((p) => [p.id, p.burst] as const));
  const blocks: GanttBlock[] = [];
  const pending = [...queue];
  const ready: LabProcess[] = [];
  let time = queue.length ? queue[0].arrival : 0;
  const pushArrivals = () => {
    while (pending.length && pending[0].arrival <= time) ready.push(pending.shift() as LabProcess);
  };
  pushArrivals();
  while (ready.length || pending.length) {
    if (!ready.length) {
      time = pending[0].arrival;
      pushArrivals();
      continue;
    }
    const current = ready.shift() as LabProcess;
    const slice = Math.min(q, left.get(current.id) as number);
    blocks.push({ id: current.id, name: current.name, start: time, end: time + slice });
    time += slice;
    left.set(current.id, (left.get(current.id) as number) - slice);
    pushArrivals();
    if ((left.get(current.id) as number) > 0) ready.push(current);
  }
  return finish(blocks, processes, `RR (q=${q})`);
}

export function schedule(algorithm: string, processes: LabProcess[], quantum: number): ScheduleResult {
  if (!processes.length) return finish([], [], algorithm);
  if (algorithm === "sjf") return sjf(processes);
  if (algorithm === "rr") return roundRobin(processes, quantum);
  return fcfs(processes);
}
