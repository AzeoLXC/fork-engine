# Memory View

Memory View is where you look at the target program's actual code and
raw memory. Open it with the **Memory View** button in the main
window, or by right-clicking an address and choosing
**Browse this memory region**.

## The two halves

- **Top: the disassembler.** This shows the program's machine code as
  assembly instructions, with addresses on the left. You can scroll,
  jump to an address with **Ctrl+G**, search for instructions, and
  follow jumps and calls.
- **Bottom: the hex view.** Raw bytes of memory, with a text column on
  the right. Useful for checking data structures, strings, and values
  around an address you found by scanning.

## Things you can do here

- **Find what writes to an address.** Right-click an address in the
  main window and choose **Find out what writes to this address**.
  Fork Engine sets a breakpoint and lists the instructions that change
  the value. This is the usual first step toward an
  [Auto Assembler](Auto-Assembler.md) script that hooks the code
  instead of freezing a value.
- **Find what accesses an address.** Same idea, but it also catches
  reads, which helps when you want to understand how a value is used.
- **Set breakpoints** on instructions to pause the program there and
  inspect registers and the stack.
- **Edit bytes directly** in the hex view, for quick experiments.
  Back up your table first; a wrong byte can crash the target.

## A word of caution

The debugger pauses the target program. Online games and anti-cheat
systems notice this, and a paused process can also trip watchdogs.
Keep debugging to offline programs you are allowed to inspect, as
mentioned on the [Home](Home.md) page.

If the disassembly looks like nonsense, you are probably looking at
data instead of code, or the wrong build is attached. Check the
[FAQ](FAQ.md).

Back to [Home](Home.md).
