# Tutorials

Fork Engine ships with the classic tutorial programs: small practice
targets with known values, made for learning the scanner without a
real game in the way. Open them from the **Help** menu:

- **Fork Engine Tutorial** - the 32-bit tutorial. Attach with
  **Fork Engine (x86)**.
- **Fork Engine Tutorial (x86_64)** - the 64-bit tutorial. Attach
  with **Fork Engine (x64)**.
- **Fork Engine Tutorial Games** - a couple of tiny games to practice
  on once the basics feel easy.

## What the steps teach

The tutorial walks through the core skills in order:

1. Exact value scans and narrowing results down.
2. Unknown initial value scans (increased/decreased) for hidden
   numbers.
3. Float and double values, like health bars that are not whole
   numbers.
4. Finding what writes to an address, and dealing with code that
   touches many objects at once.
5. Pointers: values that move every run, and how to track them down.
   The [Pointer Scan](Pointer-Scan.md) page covers the automated
   version of this.
6. Code injection with the [Auto Assembler](Auto-Assembler.md).
7. Data structures, so one found address leads to the rest of an
   object's fields.

## How to get the most out of it

- Do the steps in order the first time; later steps assume the
  earlier ones.
- If a scan finds nothing, check the build match first (x86 tutorial
  with x86 Fork Engine), then re-read the step text. The
  [FAQ](FAQ.md) lists the usual traps.
- Repeat a step with a different method once it works. For example,
  solve the pointer step manually, then again with the pointer
  scanner, and compare.

When the tutorial feels boring, you are ready for a real offline
game. Start with [Attach to Process](Attach-to-Process.md).

Back to [Home](Home.md).
