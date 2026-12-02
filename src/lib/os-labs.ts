export interface LabStep {
  title: string;
  what: string;
  /** Arabic explanation of what the step does and why, shown in its own RTL block. */
  ar: string;
  explain: string;
  code: string;
  output?: string[];
  drill?: string;
}

export interface LabPart {
  id: string;
  title: string;
  intro: string;
  steps: LabStep[];
}

export interface OsLab {
  id: string;
  title: string;
  subtitle: string;
  parts: LabPart[];
  linking: { scenario: string; tasks: string[] };
  /** Exam-style question the student solves before revealing the answer. */
  exam: {
    question: string;
    hints: string[];
    checks: { re: string; label: string; why: string }[];
    answer: string;
  };
}

export const OS_LABS: OsLab[] = [
  {
    id: "lab02",
    title: "Lab 02 · Processes",
    subtitle: "PowerShell and the C# Process class, built from the lab sheet.",
    parts: [
      {
        id: "p1",
        title: "Part 1 · PowerShell",
        intro:
          "In this part we look at the processes on the machine from PowerShell. The goal is to read the system name and architecture, and to list every process with its PID, CPU time and memory.",
        steps: [
          {
            title: "System information",
            what: "Prints the Windows product name and the OS architecture.",
            explain:
              "Get-ComputerInfo returns everything about the machine, and Select-Object keeps only the two columns you asked for. Without Select-Object you get a long screen full of details you do not need.",
            ar: "الأمر [[Get-ComputerInfo]] بيرجع object كبير فيه خصائص كتير عن الويندوز، وإحنا مش محتاجين كل ده. فالـ [[Select-Object]] بيختار منه عمودين بس: اسم نسخة الويندوز ومعمارية النظام.",
            code: "Get-ComputerInfo | Select-Object WindowsProductName, OsArchitecture",
            output: ["WindowsProductName    OsArchitecture", "Windows 11 Pro       64-bit"],
            drill: "Get-ComputerInfo",
          },
          {
            title: "List processes",
            what: "Lists every running process with its name, PID, CPU time and working set.",
            explain:
              "Get-Process returns every running process, and Select-Object keeps Name, Id (the PID), CPU time and WorkingSet64 (the physical memory in bytes).",
            ar: "الأمر [[Get-Process]] بيرجع كل عملية شغالة على الجهاز. والـ [[Select-Object]] بيضيّق النتيجة على أربع خصائص: الاسم، والـ PID، ووقت المعالج، والذاكرة الفعلية بالبايت.",
            code: "Get-Process | Select-Object Name, Id, CPU, WorkingSet64",
            output: ["Name     Id    CPU   WorkingSet64", "chrome   5200  41.2  402653184", "notepad  15432 0.4   18874368"],
            drill: "Get-Process",
          },
        ],
      },
      {
        id: "p2",
        title: "Part 2 · C# Process class",
        intro:
          "Your program never controls the CPU directly: it sends a request to the operating system. Every program in this part starts with two using lines: using System; and using System.Diagnostics;",
        steps: [
          {
            title: "Start a process",
            what: "Asks the OS to start notepad and prints its name and PID.",
            explain:
              "Process.Start returns a Process object that represents the process it just created. ProcessName gives the name without .exe, and Id is the PID the system assigned, which differs from one machine to another.",
            ar: "الأمر [[Process.Start]] بيطلب من نظام التشغيل يشغّل برنامج، وبيرجع object بيمثل العملية الجديدة. منه بنقرا الاسم من غير .exe، والـ PID اللي النظام اداهولها، والرقم ده بيختلف من جهاز لجهاز.",
            code: `using System;
using System.Diagnostics;

Process process = Process.Start("notepad.exe");
Console.WriteLine("Process Started");
Console.WriteLine("Name: " + process.ProcessName);
Console.WriteLine("PID: " + process.Id);`,
            output: ["Process Started", "Name: notepad", "PID: 15432"],
            drill: "Process\\.Start",
          },
          {
            title: "Start with arguments",
            what: "Starts notepad and opens a specific file with it.",
            explain:
              "ProcessStartInfo lets you set the file to open and its arguments. UseShellExecute = true means the operating system starts the file with the program registered for it.",
            ar: "الـ [[ProcessStartInfo]] بتخليك تحدد اسم البرنامج والملف اللي هيفتحه. ولما تحط [[UseShellExecute]] ب true، النظام هو اللي يشغّل الملف بالبرنامج المسجل له.",
            code: `ProcessStartInfo info = new ProcessStartInfo
{
    FileName = "notepad.exe",
    Arguments = "C:\\\\Temp\\\\notes.txt",
    UseShellExecute = true
};
Process process = Process.Start(info);`,
            drill: "ProcessStartInfo",
          },
          {
            title: "List all processes",
            what: "Prints the PID and name of every running process.",
            explain:
              "GetProcesses returns an array of every process on the machine. This code starts nothing new; it only asks the system what is running right now.",
            ar: "الأمر [[GetProcesses]] بيرجع array فيه كل العمليات الشغالة. الكود ده مش بيشغّل حاجة، هو بس بيسأل النظام: إيه الشغال دلوقتي؟",
            code: `Process[] processes = Process.GetProcesses();
foreach (Process p in processes)
{
    Console.WriteLine($"PID: {p.Id} | Name: {p.ProcessName}");
}`,
            output: ["PID: 1200 | Name: chrome", "PID: 2436 | Name: explorer", "PID: 15432 | Name: notepad"],
            drill: "GetProcesses",
          },
          {
            title: "Process information",
            what: "Shows the current process name, PID, memory in MB and CPU time.",
            explain:
              "GetCurrentProcess returns your own process. WorkingSet64 is in bytes, so we divide by 1024 * 1024 to get megabytes, and F2 prints two decimal places. TotalProcessorTime is the CPU time the process has used.",
            ar: "الأمر [[GetCurrentProcess]] بيرجع العملية بتاعتك انت. الذاكرة بتيجي بالبايت، فبنقسم على 1024 في 1024 عشان نطلعها ميجابايت، و [[F2]] معناها خانتين عشريتين. و [[TotalProcessorTime]] هو وقت المعالج اللي العملية استهلكته.",
            code: `Process p = Process.GetCurrentProcess();
Console.WriteLine("Process: " + p.ProcessName);
Console.WriteLine("PID: " + p.Id);
double memoryMB = p.WorkingSet64 / (1024.0 * 1024.0);
Console.WriteLine($"Memory: {memoryMB:F2} MB");
Console.WriteLine("CPU Time: " + p.TotalProcessorTime);`,
            output: ["Process: notepad", "PID: 15432", "Memory: 18.45 MB", "CPU Time: 00:00:00.1250000"],
            drill: "GetCurrentProcess",
          },
          {
            title: "Terminate a process",
            what: "Starts notepad, waits for ENTER, then kills it.",
            explain:
              "Kill() ends the process immediately, so any unsaved data in it is lost. Never kill system processes such as explorer or svchost; only terminate processes you started yourself.",
            ar: "الـ [[Kill]] بتقفل العملية على طول، وأي بيانات مش متحفظة فيها بتضيع. متقتلش عمليات النظام زي explorer أو svchost؛ اقتل بس اللي انت فتحتها.",
            code: `Process process = Process.Start("notepad.exe");
Console.WriteLine("PID: " + process.Id);
Console.WriteLine("Press ENTER to terminate Notepad...");
Console.ReadLine();
process.Kill();
Console.WriteLine("Process terminated.");`,
            output: ["PID: 15432", "Press ENTER to terminate Notepad...", "Process terminated."],
            drill: "Kill\\(\\)",
          },
        ],
      },
    ],
    linking: {
      scenario:
        "One scenario ties the whole lab together: a program starts Notepad, prints its name and PID, counts the running processes, prints the information of the current process, and then closes Notepad.",
      tasks: [
        'Process.Start("notepad.exe") — starts Notepad and returns the Process object',
        "process.ProcessName and process.Id — the process name and the PID",
        "Process.GetProcesses() — every running process",
        "Process.GetCurrentProcess() — information about your own program",
        "process.Kill() — closes Notepad",
      ],
    },
    exam: {
      checks: [
        { re: "using\\s+System\\.Diagnostics", label: "includes using System.Diagnostics;", why: "Without this using line the compiler cannot find the Process class." },
        { re: "Process\\.Start\\s*\\(", label: "starts Notepad with Process.Start(\"notepad.exe\")", why: "The question asks you to start Notepad; that is the only way to get a Process object for it." },
        { re: "ProcessName", label: "prints the process name with ProcessName", why: "The name is read from the Process object, not typed by hand." },
        { re: "\\.Id", label: "prints the PID with Id", why: "Id is the PID the OS assigned to the process." },
        { re: "GetProcesses\\s*\\(", label: "counts the running processes with Process.GetProcesses()", why: "GetProcesses returns an array of every running process." },
        { re: "\\.Length|\\.Count", label: "takes the number of processes from Length", why: "The count comes from the array size, not from a hard-coded number." },
        { re: "WorkingSet64", label: "reads the memory with WorkingSet64", why: "WorkingSet64 is the physical memory of the process in bytes." },
        { re: "1024", label: "converts bytes to megabytes (divide by 1024 * 1024)", why: "WorkingSet64 is in bytes; without dividing you print bytes, not MB." },
        { re: "\\.Kill\\s*\\(", label: "terminates Notepad with Kill()", why: "The last requirement is to close the process you started." },
      ],
      question:
        "Write a C# program that starts Notepad, prints the process name and PID, prints how many processes are running, prints the memory used by the current process in megabytes, and then terminates Notepad. Use the Process class only.",
      hints: [
        "Start with using System; and using System.Diagnostics;",
        "Process.Start returns a Process object you can read Name and Id from.",
        "Process.GetProcesses() returns an array, so use its Length.",
        "WorkingSet64 is in bytes; divide by 1024 * 1024 for megabytes.",
      ],
      answer: `using System;
using System.Diagnostics;

class Program
{
    static void Main()
    {
        // 1. Start Notepad and read its name and PID
        Process notepad = Process.Start("notepad.exe");
        Console.WriteLine("Name: " + notepad.ProcessName);
        Console.WriteLine("PID: " + notepad.Id);

        // 2. Count the running processes
        Process[] all = Process.GetProcesses();
        Console.WriteLine("Running processes: " + all.Length);

        // 3. Memory of the current process in MB
        Process current = Process.GetCurrentProcess();
        double memoryMB = current.WorkingSet64 / (1024.0 * 1024.0);
        Console.WriteLine($"Memory: {memoryMB:F2} MB");

        // 4. Terminate Notepad
        notepad.Kill();
        Console.WriteLine("Notepad terminated.");
    }
}`,
    },
  },
];
