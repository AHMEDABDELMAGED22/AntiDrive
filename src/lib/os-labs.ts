export interface LabStep {
  title: string;
  what: string;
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
}

export const OS_LABS: OsLab[] = [
  {
    id: "lab02",
    title: "Lab 02 · Processes",
    subtitle: "PowerShell + C# Process class — من ملف اللاب نفسه",
    parts: [
      {
        id: "p1",
        title: "Part 1 · PowerShell",
        intro:
          "في اللاب بنشوف العمليات على الجهاز من PowerShell الأول. الهدف إنك تعرف تقرا اسم النظام والـarchitecture، وتشوف كل عملية بالـPID والـCPU والذاكرة.",
        steps: [
          {
            title: "System information",
            what: "Prints the Windows product name and the OS architecture.",
            explain:
              "Get-ComputerInfo بترجع معلومات الجهاز كلها، وSelect-Object بتختار منها عمودين بس. من غير Select هتطلع لك شاشة كبيرة مليانة تفاصيل مش محتاجها.",
            code: "Get-ComputerInfo | Select-Object WindowsProductName, OsArchitecture",
            output: ["WindowsProductName    OsArchitecture", "Windows 11 Pro       64-bit"],
            drill: "Get-ComputerInfo",
          },
          {
            title: "List processes",
            what: "Lists every running process with its name, PID, CPU time and working set.",
            explain:
              "Get-Process بترجع كل العمليات الشغالة، وSelect-Object بتختار Name وId (الـPID) وCPU وWorkingSet64 (الذاكرة الفعلية بالبايت).",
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
          "البرنامج بتاعك مش بيتحكم في الـCPU بنفسه — هو بيبعت طلب لنظام التشغيل. كل الأوامر دي محتاجة في أول الملف: using System; و using System.Diagnostics;",
        steps: [
          {
            title: "Start a process",
            what: "Asks the OS to start notepad and prints its name and PID.",
            explain:
              "Process.Start بيرجع object من نوع Process بيمثل العملية اللي اتولدت. ProcessName بيطلع الاسم من غير .exe، وId هو الـPID اللي النظام اداهولها — وبيختلف من جهاز لجهاز.",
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
              "ProcessStartInfo بتخليك تحدد الملف اللي هيفتح والـarguments. UseShellExecute = true معناها إن النظام هو اللي يشغل الملف بالبرنامج المناسب له.",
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
              "GetProcesses بترجع array فيه كل العمليات. الكود ده مش بيعمل أي عملية جديدة — هو بس بيسأل النظام: إيه الشغال دلوقتي؟",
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
              "GetCurrentProcess بيرجع العملية بتاعتك انت. WorkingSet64 بالبايت فبنقسم على 1024*1024 عشان نطلع الميجابايت، وF2 معناها خانتين عشريتين. TotalProcessorTime هو وقت الـCPU اللي استهلكته العملية.",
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
              "Kill() بتقفل العملية فورًا — أي بيانات مش متحفظة بتضيع. عمرك ما تقتل عمليات النظام زي explorer أو svchost. اقتل بس العمليات اللي انت فتحتها.",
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
        "سيناريو واحد بيجمع اللاب كله: برنامج بيفتح Notepad، بيطبع اسمه وPID، بيعدّ العمليات الشغالة، بيطبع معلومات العملية الحالية، وبعدها بيقفل Notepad.",
      tasks: [
        'Process.Start("notepad.exe") — يفتح Notepad ويرجع الـProcess object',
        "process.ProcessName و process.Id — اسم العملية والـPID",
        "Process.GetProcesses() — كل العمليات الشغالة",
        "Process.GetCurrentProcess() — معلومات برنامجك انت",
        "process.Kill() — يقفل Notepad",
      ],
    },
  },
];
