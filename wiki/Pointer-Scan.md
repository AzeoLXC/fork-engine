# Pointer Scan

Addresses you find by scanning usually change every time the program
restarts. The data moved, so last session's address points at garbage
now. A **pointer** is an address that stores another address, and
programs keep stable pointers to their important objects. The pointer
scanner works backwards from your found address to a stable starting
point, usually inside the program's main module.

## The idea in one paragraph

Your health value lives at some address that changes per run. But
somewhere there is a pointer holding that address, and another
pointer holding the address of that pointer, and so on, until you
reach a fixed location in the program file itself. That chain,
written as `game.exe+1234` plus a list of offsets, resolves to the
right place on every run.

## Running a scan

1. Find the address the normal way first, as in
   [Attach to Process](Attach-to-Process.md).
2. Right-click it and choose **Pointer scan for this address**.
3. Accept the defaults for a first try. Higher **max level** finds
   longer chains but takes much longer and returns far more results.
4. When the scan finishes, restart the target program, find the value
   again at its new address, and use **Pointer scanner > Rescan
   memory** with that new address. Chains that still resolve
   correctly survive; the rest are discarded.
5. Repeat the rescan after another restart or two. What is left is
   usually a short list of reliable chains.
6. Double-click a result to add it to your address list as a pointer
   entry.

## Tips

- Prefer chains that start in the main module (`game.exe+...`) over
  chains starting in heap allocations; module-based chains survive
  restarts best.
- Shorter chains with small offsets are generally more trustworthy
  than long chains with huge offsets.
- A rescan against a different save or level is a good extra filter.
- If no chain survives, the value may be reached through code rather
  than a stable pointer. An [Auto Assembler](Auto-Assembler.md)
  script that hooks the accessing instruction is the usual fallback.

Back to [Home](Home.md).
