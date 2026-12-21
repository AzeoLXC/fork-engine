# Lua

Fork Engine embeds Lua, so tables and trainers can automate scanning,
build custom windows, react to hotkeys, and do math that a plain
address list cannot. If a table asks to run a Lua script when you
open it, that script is what this page is about.

## Where scripts live

- **Table > Show Cheat Table Lua Script** edits the script saved
  inside the current table. It runs when the table loads (after
  asking, unless you turned that prompt off).
- **Memory View > Tools > Lua Engine** opens an interactive console
  for trying things out against the attached process.
- [Auto Assembler](Auto-Assembler.md) scripts can also call Lua with
  the `{$lua}` block.

## Version note

Fork Engine has its own version numbering, starting at 0.0.1.
`getCEVersion()` therefore returns a small number (for example
`0.03` for version 0.0.2), not the 7.x values from official Cheat
Engine. Scripts that check `getCEVersion()` against a 7.x minimum
will think Fork Engine is too old. If you write scripts for Fork
Engine, check for the features you need instead of a version floor,
or accept the 0.0x range explicitly.

Function names are unchanged for compatibility: `getCEVersion`,
`getCheatEngineDir`, and friends keep their upstream names so existing
scripts keep working.

## Common functions

A small taste of the API:

```lua
local hp = readInteger("game.exe+1234")   -- read a 4-byte value
writeInteger("game.exe+1234", 999)        -- write it back
print(getCEVersion())                     -- Fork Engine version
local list = getAddressList()             -- the address list
local rec = list.getMemoryRecordByDescription("Health")
rec.Active = true                         -- freeze that entry
```

Reading and writing come in sizes: `readByte`, `readSmallInteger`,
`readInteger`, `readQword`, `readFloat`, `readDouble`, `readString`,
and matching `write...` versions. Addresses can be numbers or strings
that the symbol handler understands, like `"game.exe+1234"` or a
registered symbol name.

## The full reference

The complete function list ships with Fork Engine as **`celua.txt`**
in the install folder. **Help > Lua documentation** opens it. That
file is the authoritative reference; this page is only an overview.

Back to [Home](Home.md).
