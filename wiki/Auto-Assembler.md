# Auto Assembler

The Auto Assembler lets you patch the target program's code instead
of just freezing values. A script finds an instruction, replaces it
with a jump to your own code, does something extra there, and jumps
back. Done well, one script keeps working across restarts and game
updates that would break a plain address list.

## Anatomy of a script

Every script has an `[ENABLE]` section that applies the patch and a
`[DISABLE]` section that undoes it:

```
[ENABLE]
aobscanmodule(inject, game.exe, 29 83 48 01 00 00)
alloc(newmem, 1024, inject)
label(return)

newmem:
  // your code here, then the original instruction
  sub [rbx+148], eax
  jmp return

inject:
  jmp newmem
  nop
return:
registersymbol(inject)

[DISABLE]
inject:
  db 29 83 48 01 00 00
unregistersymbol(inject)
dealloc(newmem)
```

Key pieces:

- `aobscanmodule` searches for a byte pattern (an "array of bytes")
  inside a module, so the script finds the right spot even when
  addresses move between runs. The `x` and `?` wildcards in the
  pattern let bytes that change between versions be ignored.
- `alloc` reserves memory near the injection point for your code.
- `registersymbol` names the injection point so the `[DISABLE]`
  section and other scripts can find it again.
- The disable section must restore the original bytes exactly.
  A script that cannot be turned off cleanly will crash the target
  sooner or later.

## Writing one

1. Find the instruction first: use **Find out what writes to this
   address** from the main window, as described in
   [Memory View](Memory-View.md).
2. In Memory View, select the instruction and use
   **Tools > Auto Assemble**, then the template menu to generate a
   starting script (code injection, AOB injection, and others).
3. Fill in your code, keeping the original instruction unless you
   deliberately want to remove its effect.
4. Test enable and disable a few times. The target should survive
   both, every time.

## Tips

- Prefer AOB scans over fixed addresses; fixed addresses break on the
  next game update.
- Keep patterns as short as possible while still being unique. The
  assembler warns you when a pattern matches more than once.
- Scripts can embed [Lua](Lua.md) with `{$lua}` blocks for setup
  work that is easier in Lua than in assembly.

Back to [Home](Home.md).
