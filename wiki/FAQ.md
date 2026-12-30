# FAQ

## Is Fork Engine the same as Cheat Engine?

It is a fork: based on Cheat Engine by Dark Byte and contributors,
maintained separately by AzeoLXC, with its own name, logo, installer,
and version numbering. Tables, trainers, Lua scripts, and plugins
stay compatible. See [About](About.md) for the differences.

## Does it cost anything? Where is the donate button?

There is none. Fork Engine is a non-donation project: no Patreon, no
ads, no microtransactions. If a download page asks for money, it is
not us. Get it from the
[GitHub Releases page](https://github.com/AzeoLXC/fork-engine/releases).

## My antivirus flags the installer. Is it infected?

Memory scanners and debuggers look suspicious to antivirus software by
nature: they open other processes and change their memory. That
triggers generic detections even for clean builds. Only download from
the official Releases page above, and verify the download against the
published `SHA256SUMS.txt` if you want certainty. The repository's
`SECURITY.md` explains the verification steps.

## Scans find nothing. What is wrong?

The usual causes, in order:

1. **Wrong build.** A 64-bit target needs **Fork Engine (x64)**, a
   32-bit target needs **Fork Engine (x86)**.
2. **Wrong value type.** Health shown as a bar might be a float, not a
   4-byte integer. Try **All** types, or scan for increased/decreased
   instead of an exact value.
3. **The displayed number is rounded.** A bar showing 100 might store
   99.6. Float scans with a rounded display option help here.
4. **The process is protected.** Some programs, especially online
   games with anti-cheat, block being opened at all.

## The address worked yesterday and is wrong today.

That is normal: the data moved. Use the
[Pointer Scan](Pointer-Scan.md) to find a chain that survives
restarts, or an [Auto Assembler](Auto-Assembler.md) script that hooks
the code instead.

## A table says it needs Cheat Engine 7.x and refuses to run.

Fork Engine versions start at 0.0.1, so `getCEVersion()` returns a
small number like `0.04`. Scripts with a hard 7.x version check
misread that as "too old". The features are there; the check is the
problem. See the [Lua](Lua.md) page for details and workarounds.

## Where did my Cheat Engine settings go?

Fork Engine keeps its settings separate from official Cheat Engine,
so both can coexist. Old settings are not imported automatically;
set your preferences once in Fork Engine and they will stick.

## Where is CE Share?

Off by default. Fork Engine does not show the upstream first-run
community setup and does not fetch the cheatengine.org server list
at startup. The CE Share files still ship: rename
`autorun/ceshare.lua.disabled` back to `ceshare.lua` and restart
to opt in manually.

## Where do I report a bug or ask for help?

Open an issue on the
[GitHub repository](https://github.com/AzeoLXC/fork-engine). Include
your Fork Engine version, whether you used the x64 or x86 build, and
what you were doing when it went wrong. Screenshots help a lot.

Back to [Home](Home.md).
