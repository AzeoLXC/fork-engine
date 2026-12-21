# Fork Engine Wiki

[English](Home.md) | [简体中文](zh-CN/Home.md) | [Español](es/Home.md) | [Deutsch](de/Home.md) | [日本語](ja/Home.md) | [Français](fr/Home.md) | [Português (Brasil)](pt-BR/Home.md) | [Русский](ru/Home.md) | [한국어](ko/Home.md) | [Bahasa Indonesia](id/Home.md)

Welcome to the Fork Engine wiki. Fork Engine lets you look inside a
running Windows program, find values like health, score, or item counts,
and watch or change them while the program runs. It is mostly used with
offline games, and it is also a handy way to learn how software works
under the hood.

Fork Engine is a community fork of Cheat Engine, based on Cheat Engine
by Dark Byte and contributors, maintained by AzeoLXC. It is a
non-donation project: there is no Patreon, no ads, and nothing to buy.
Downloads and source live at
[github.com/AzeoLXC/fork-engine](https://github.com/AzeoLXC/fork-engine).

> Please use Fork Engine on software you own or are allowed to inspect,
> ideally offline. Modifying online games affects other players, can
> break the game's rules, and can get your account banned.

## Pages

- [About](About.md) - what Fork Engine is, and how it differs from the
  official Cheat Engine release
- [Attach to Process](Attach-to-Process.md) - opening a program so you
  can scan it
- [Memory View](Memory-View.md) - the disassembler and hex editor
- [Table Extras](Table-Extras.md) - notes and extra info stored in a
  cheat table
- [Lua](Lua.md) - scripting Fork Engine with Lua
- [Auto Assembler](Auto-Assembler.md) - writing code patches and hooks
- [Tutorials](Tutorials.md) - the built-in practice programs
- [Pointer Scan](Pointer-Scan.md) - finding addresses that survive a
  restart
- [FAQ](FAQ.md) - common questions and fixes

## Quick start

1. Download the installer from the
   [Releases page](https://github.com/AzeoLXC/fork-engine/releases)
   and run it.
2. Launch **Fork Engine (x64)** for 64-bit programs or
   **Fork Engine (x86)** for 32-bit programs. Matching the target
   program matters more than your Windows version.
3. [Attach to a process](Attach-to-Process.md), run a first scan for a
   value you can see in the program, change that value, and scan again
   to narrow the results down.
