# Attach to Process

Before you can scan anything, Fork Engine needs to open the program
you want to inspect. This is called attaching to a process.

## Opening a process

1. Start the target program first, and get it to a point where the
   value you care about is visible on screen.
2. In Fork Engine, click the process button in the top-left corner
   (the computer icon), or use **File > Open Process**.
3. Pick your program from the list and click **Open**. The process
   name appears at the top of the main window when the attach worked.

The list shows running programs with their icons. If yours is not
there, it may not be running yet, or it may be running as a different
user or with administrator rights. In that case, running Fork Engine
as administrator usually helps.

## Pick the right build

Attach with the build that matches the target:

- 64-bit program: **Fork Engine (x64)**
- 32-bit program: **Fork Engine (x86)**

A mismatched build can fail to open the process, or scans can return
nothing even though the value is clearly there.

## Your first scan

1. Type the value you see in the program into the **Value** box and
   click **First Scan**.
2. Go back to the program and change the value (take damage, spend
   money, pick up an item).
3. Enter the new value and click **Next Scan**. Repeat until only a
   few addresses are left.
4. Double-click an address to add it to the address list at the
   bottom, where you can freeze it or edit it.

If the exact number is hidden, scan types like **Increased value** or
**Decreased value** work without knowing the number at all.

## Notes

- Some programs protect themselves against being opened. Fork Engine
  cannot attach to everything, and that is expected.
- Closing the target program ends the session. Addresses you found may
  move next time; the [Pointer Scan](Pointer-Scan.md) page explains
  how to find ones that stay put.

Back to [Home](Home.md).
