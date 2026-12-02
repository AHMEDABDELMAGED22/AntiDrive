-- 036: OS essay model answers in English (batch 1 of 4: lesson 1 bank).
-- Explanation stays Arabic; only the model answer is converted.

update public.quiz_questions qq
set answer = v.answer
from (values
  ('40285846-ca1d-4915-b94e-52ff75eaf795', $a$An operating system is a program that acts as an intermediary between the user and the computer hardware, and it is the computer's manager. Its goals are to execute user programs, make the computer convenient to use, and use the hardware efficiently.

- User view: the emphasis is on ease of use and good performance — convenience and responsiveness on a PC, touch and voice on a mobile device, and unattended operation on an embedded system.
- System view: the OS is a resource allocator that manages the CPU, memory, storage and I/O devices and resolves conflicting requests, and it is also a control program that prevents errors and improper use of the computer.

Key terms: intermediary – goals – user view – system view – resource allocator – control program$a$),
  ('87f3477b-2769-426d-85d6-bcf5bbb75d52', $a$The main hardware components of a computer system are:

- CPU: executes the instructions; it contains registers, the ALU and the control unit.
- Main memory (RAM): volatile memory that holds the running programs and their data.
- I/O devices and controllers: every device has its own controller with a local buffer.
- System bus: connects all the components together.

A device controller is a chip on the device that runs the device itself, while a device driver is the software that talks to a specific controller. An I/O request travels as follows: the program asks the OS, the OS commands the controller, the controller works on its own while the CPU continues other work, and the controller sends an interrupt when it finishes.

Key terms: CPU – RAM – controller – driver – bus – buffer – interrupt$a$),
  ('7128ed7a-2834-4b93-8060-24fabd9c90bd', $a$An interrupt is a signal from hardware or from software to the CPU that asks for the attention of the operating system. There are two types: a hardware interrupt, which comes from a device, and a software interrupt (trap), which comes from an error or from a system call.

The steps of interrupt handling are: the CPU is interrupted; it stops the current process and saves its state; it jumps to a fixed location; it executes the interrupt service routine; then it resumes the interrupted process.

The interrupt vector is a table holding the addresses of the interrupt service routines, so the CPU reaches the right routine directly without searching (as in UNIX and DOS). An interrupt must be handled quickly and the state of the interrupted process must be saved.

Key terms: signal – hardware vs trap – save state – ISR – interrupt vector – fast handling$a$),
  ('a06d7728-d32f-46c5-ae03-4c36b4a312a1', $a$Storage is organized as a hierarchy: registers, then cache, then main memory, then secondary storage (hard disks and SSDs), then tertiary storage (tape and backups). Going down the hierarchy, capacity increases, speed decreases, and the cost per byte decreases. Registers, cache and main memory are volatile and lie above the line, while secondary and tertiary storage are non-volatile and keep their contents without power.

We need several levels because no single memory is fast, large and cheap at the same time, so the system balances speed, capacity and cost against each other.

Key terms: speed vs capacity – cost – volatile – primary / secondary / tertiary$a$),
  ('22aacdf6-a9c0-49f6-8e2c-26d492694288', $a$DMA (Direct Memory Access) is needed because interrupting the CPU for every byte of a large transfer wastes its time. A DMA controller transfers whole blocks between the device and memory without the CPU: the CPU gives a single command (source, destination and length) and receives one interrupt at the end, so it stays free for other work.

The boot process: the computer is powered on; the bootstrap program stored in ROM runs; it sets up the CPU registers, the device controllers and memory, and then loads the kernel; the kernel starts the first process, init; init then waits for an event (an interrupt). The bootstrap is kept in ROM because it must survive a power failure.

Key terms: DMA controller – block transfer – one interrupt – bootstrap – ROM – kernel – init$a$)
) as v(id, answer)
where qq.id = v.id::uuid;
