export interface FsNode {
  type: "dir" | "file";
  content?: string;
}

export interface TermState {
  cwd: string;
  fs: Record<string, FsNode>;
  processes: { pid: number; cmd: string; cpu: number; mem: number }[];
  history: string[];
}

const HOME = "/home/student";

export function initialState(): TermState {
  return {
    cwd: HOME,
    fs: {
      "/": { type: "dir" },
      "/home": { type: "dir" },
      [HOME]: { type: "dir" },
      [`${HOME}/notes.txt`]: { type: "file", content: "OS lab — الفايل ده موجود عشان تجرب عليه cat." },
      [`${HOME}/labs`]: { type: "dir" },
      [`${HOME}/labs/lab1.txt`]: { type: "file", content: "Lab 1: commands\nls, cd, pwd, mkdir, touch, cat, echo, cp, mv, rm, grep, ps, kill" },
      "/etc": { type: "dir" },
      "/etc/hostname": { type: "file", content: "os-lab" },
      "/tmp": { type: "dir" },
    },
    processes: [
      { pid: 1, cmd: "systemd", cpu: 0.1, mem: 1.2 },
      { pid: 402, cmd: "bash", cpu: 0.3, mem: 2.4 },
      { pid: 917, cmd: "python3 train.py", cpu: 62.4, mem: 180.5 },
      { pid: 1203, cmd: "chrome", cpu: 18.9, mem: 420.1 },
    ],
    history: [],
  };
}

function resolve(cwd: string, path: string): string {
  if (!path) return cwd;
  const base = path.startsWith("/") ? "" : cwd;
  const parts = `${base}/${path}`.split("/");
  const out: string[] = [];
  for (const part of parts) {
    if (!part || part === ".") continue;
    if (part === "..") out.pop();
    else out.push(part);
  }
  return `/${out.join("/")}`;
}

const HELP = [
  "الأوامر المتاحة:",
  "  pwd · ls [path] · cd <path> · mkdir <dir> · touch <file>",
  "  cat <file> · echo <text> [> file] · cp <src> <dst> · mv <src> <dst> · rm <path>",
  "  grep <word> <file> · ps · kill <pid> · whoami · uname -a · clear · help",
];

export function runCommand(state: TermState, line: string): { state: TermState; output: string[] } {
  const next: TermState = {
    ...state,
    fs: { ...state.fs },
    processes: state.processes.map((p) => ({ ...p })),
    history: [...state.history, line],
  };
  const trimmed = line.trim();
  if (!trimmed) return { state: next, output: [] };

  const [cmd, ...args] = trimmed.split(/\s+/);
  const out: string[] = [];
  const dirOf = (path: string) => {
    const parts = path.split("/").filter(Boolean);
    parts.pop();
    return `/${parts.join("/")}` || "/";
  };
  const baseName = (path: string) => path.split("/").filter(Boolean).pop() ?? path;

  switch (cmd) {
    case "help":
      return { state: next, output: HELP };
    case "clear":
      return { state: next, output: ["__CLEAR__"] };
    case "pwd":
      return { state: next, output: [next.cwd] };
    case "whoami":
      return { state: next, output: ["student"] };
    case "uname":
      return { state: next, output: ["Linux os-lab 6.8.0-generic x86_64 GNU/Linux"] };
    case "ls": {
      const target = args[0] ? resolve(next.cwd, args[0]) : next.cwd;
      if (!next.fs[target]) return { state: next, output: [`ls: cannot access '${args[0] ?? target}': No such file or directory`] };
      if (next.fs[target].type === "file") return { state: next, output: [baseName(target)] };
      const children = Object.keys(next.fs)
        .filter((p) => dirOf(p) === target && p !== target)
        .map((p) => (next.fs[p].type === "dir" ? `${baseName(p)}/` : baseName(p)))
        .sort();
      return { state: next, output: [children.length ? children.join("  ") : ""] };
    }
    case "cd": {
      const target = resolve(next.cwd, args[0] ?? HOME);
      if (!next.fs[target]) return { state: next, output: [`cd: ${args[0]}: No such file or directory`] };
      if (next.fs[target].type !== "dir") return { state: next, output: [`cd: ${args[0]}: Not a directory`] };
      next.cwd = target;
      return { state: next, output: [] };
    }
    case "mkdir": {
      if (!args[0]) return { state: next, output: ["mkdir: missing operand"] };
      const target = resolve(next.cwd, args[0]);
      if (next.fs[target]) return { state: next, output: [`mkdir: cannot create directory '${args[0]}': File exists`] };
      next.fs[target] = { type: "dir" };
      return { state: next, output: [] };
    }
    case "touch": {
      if (!args[0]) return { state: next, output: ["touch: missing file operand"] };
      const target = resolve(next.cwd, args[0]);
      if (!next.fs[target]) next.fs[target] = { type: "file", content: "" };
      return { state: next, output: [] };
    }
    case "cat": {
      if (!args[0]) return { state: next, output: ["cat: missing operand"] };
      const target = resolve(next.cwd, args[0]);
      const node = next.fs[target];
      if (!node) return { state: next, output: [`cat: ${args[0]}: No such file or directory`] };
      if (node.type === "dir") return { state: next, output: [`cat: ${args[0]}: Is a directory`] };
      return { state: next, output: (node.content ?? "").split("\n") };
    }
    case "echo": {
      const redirect = args.indexOf(">");
      const text = (redirect >= 0 ? args.slice(0, redirect) : args).join(" ");
      if (redirect >= 0 && args[redirect + 1]) {
        const target = resolve(next.cwd, args[redirect + 1]);
        next.fs[target] = { type: "file", content: text };
        return { state: next, output: [] };
      }
      return { state: next, output: [text] };
    }
    case "cp":
    case "mv": {
      if (args.length < 2) return { state: next, output: [`${cmd}: missing destination file operand`] };
      const src = resolve(next.cwd, args[0]);
      const dst = resolve(next.cwd, args[1]);
      const node = next.fs[src];
      if (!node) return { state: next, output: [`${cmd}: cannot stat '${args[0]}': No such file or directory`] };
      next.fs[dst] = { ...node };
      if (cmd === "mv") delete next.fs[src];
      return { state: next, output: [] };
    }
    case "rm": {
      if (!args[0]) return { state: next, output: ["rm: missing operand"] };
      const target = resolve(next.cwd, args[0]);
      if (!next.fs[target]) return { state: next, output: [`rm: cannot remove '${args[0]}': No such file or directory`] };
      for (const key of Object.keys(next.fs)) {
        if (key === target || key.startsWith(`${target}/`)) delete next.fs[key];
      }
      return { state: next, output: [] };
    }
    case "grep": {
      if (args.length < 2) return { state: next, output: ["usage: grep <word> <file>"] };
      const target = resolve(next.cwd, args[1]);
      const node = next.fs[target];
      if (!node || node.type === "dir") return { state: next, output: [`grep: ${args[1]}: No such file`] };
      const hits = (node.content ?? "").split("\n").filter((l) => l.includes(args[0]));
      return { state: next, output: hits.length ? hits : [] };
    }
    case "ps": {
      const rows = ["  PID  %CPU   MEM  COMMAND", ...next.processes.map(
        (p) => `${String(p.pid).padStart(5)}  ${p.cpu.toFixed(1).padStart(4)}  ${p.mem.toFixed(1).padStart(4)}  ${p.cmd}`
      )];
      return { state: next, output: rows };
    }
    case "kill": {
      const pid = Number(args[0]);
      const target = next.processes.find((p) => p.pid === pid);
      if (!target) return { state: next, output: [`kill: (${args[0]}) - No such process`] };
      if (pid === 1) return { state: next, output: ["kill: (1) - Operation not permitted"] };
      next.processes = next.processes.filter((p) => p.pid !== pid);
      return { state: next, output: [] };
    }
    default:
      return { state: next, output: [`${cmd}: command not found`] };
  }
}

export interface TerminalTask {
  id: string;
  title: string;
  prompt: string;
  hint: string;
  /** returns true when the shell state shows the task was done */
  done: (state: TermState) => boolean;
}

export const TERMINAL_TASKS: TerminalTask[] = [
  {
    id: "t1",
    title: "١) اعرف مكانك واعرض الملفات",
    prompt: "اعرض المسار الحالي، وبعدها اعرض محتويات المجلد اللي انت فيه.",
    hint: "pwd ثم ls",
    done: (s) => s.history.some((h) => h.trim() === "pwd") && s.history.some((h) => h.trim() === "ls"),
  },
  {
    id: "t2",
    title: "٢) اعمل مجلد وادخل فيه",
    prompt: "اعمل مجلد اسمه lab2 وادخل جواه.",
    hint: "mkdir lab2 ثم cd lab2",
    done: (s) => Boolean(s.fs[`${HOME}/lab2`]) && s.cwd === `${HOME}/lab2`,
  },
  {
    id: "t3",
    title: "٣) اكتب ملف واقرأه",
    prompt: "اعمل ملف اسمه hello.txt فيه كلمة hello، وبعدها اقرأه بـcat.",
    hint: "echo hello > hello.txt ثم cat hello.txt",
    done: (s) =>
      s.fs[`${HOME}/lab2/hello.txt`]?.content?.includes("hello") === true &&
      s.history.some((h) => h.trim().startsWith("cat")),
  },
  {
    id: "t4",
    title: "٤) شوف العمليات واقتل واحدة",
    prompt: "اعرض العمليات الشغالة، وبعدها اقتل العملية اللي واخدة أعلى CPU.",
    hint: "ps ثم kill <PID> (python3 هي الأعلى)",
    done: (s) => s.history.some((h) => h.trim() === "ps") && !s.processes.some((p) => p.cmd.startsWith("python3")),
  },
];
