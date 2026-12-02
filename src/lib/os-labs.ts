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
            code: "Get-ComputerInfo | Select-Object WindowsProductName, OsArchitecture",
            output: ["WindowsProductName    OsArchitecture", "Windows 11 Pro       64-bit"],
            drill: "Get-ComputerInfo",
          },
          {
            title: "List processes",
            what: "Lists every running process with its name, PID, CPU time and working set.",
            explain:
              "Get-Process returns every running process, and Select-Object keeps Name, Id (the PID), CPU time and WorkingSet64 (the physical memory in bytes).",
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
  },
];
