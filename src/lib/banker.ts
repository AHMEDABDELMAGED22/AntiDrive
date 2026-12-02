export interface BankerProcess {
  name: string;
  allocation: number[];
  max: number[];
}

export interface BankerResult {
  safe: boolean;
  sequence: string[];
  need: number[][];
  steps: { process: string; workBefore: number[]; workAfter: number[] }[];
  stuck: string[];
}

export function bankers(processes: BankerProcess[], available: number[]): BankerResult {
  const need = processes.map((p) => p.max.map((m, i) => Math.max(0, m - p.allocation[i])));
  const work = [...available];
  const done = new Array(processes.length).fill(false);
  const sequence: string[] = [];
  const steps: BankerResult["steps"] = [];
  let progressed = true;

  while (progressed) {
    progressed = false;
    for (let i = 0; i < processes.length; i += 1) {
      if (done[i]) continue;
      const fits = need[i].every((n, r) => n <= work[r]);
      if (fits) {
        const before = [...work];
        for (let r = 0; r < work.length; r += 1) work[r] += processes[i].allocation[r];
        done[i] = true;
        sequence.push(processes[i].name);
        steps.push({ process: processes[i].name, workBefore: before, workAfter: [...work] });
        progressed = true;
      }
    }
  }

  const stuck = processes.filter((_, i) => !done[i]).map((p) => p.name);
  return { safe: stuck.length === 0, sequence, need, steps, stuck };
}
