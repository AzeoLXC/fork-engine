# About Fork Engine

Fork Engine is a memory scanner, debugger, and disassembler for
Windows. You point it at a running program, search its memory for
values, and then watch, freeze, or change those values. Beyond simple
scanning it includes a full [Memory View](Memory-View.md) with a
disassembler and debugger, [Auto Assembler](Auto-Assembler.md) scripts
for code patches, a [pointer scanner](Pointer-Scan.md), and
[Lua](Lua.md) scripting for automation and trainers.

## Where it comes from

Fork Engine is based on Cheat Engine by Dark Byte and contributors,
maintained as a community fork by AzeoLXC. The engine, file formats,
and scripting API come from that upstream project; the fork keeps them
compatible on purpose, so existing `.CT` cheat tables, `.CETRAINER`
trainers, Lua scripts, and plugins keep working.

What the fork changes:

- Its own name, logo, and version numbering (starting at 0.0.1), so it
  never pretends to be the official release.
- One installer that contains both the x64 and x86 builds, with a
  per-user or per-machine install choice and a normal uninstaller.
- No ads, no microtransactions, and no donation buttons. Fork Engine
  is a non-donation project.
- Help links that point to this wiki and the
  [GitHub repository](https://github.com/AzeoLXC/fork-engine) instead
  of the upstream website.
- Settings stored separately from official Cheat Engine, so the two
  can sit side by side on the same PC. Your old Cheat Engine settings
  are not carried over automatically.

## Which build do I run?

- **Fork Engine (x64)** for 64-bit programs. Most modern Windows games
  and apps are 64-bit, so this is usually the one you want.
- **Fork Engine (x86)** for 32-bit programs, including older games.

Fork Engine and the target program should match. If scans come up
empty or the process will not open, a mismatched build is the first
thing to check. See the [FAQ](FAQ.md) for more fixes.

Back to [Home](Home.md).
