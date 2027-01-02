<p align="center">
  <img src=".github/assets/readme-hero.png" alt="Fork Engine" width="100%">
</p>

Fork Engine lets you look inside a running Windows program, find values
like health, score, or item counts, and watch or change them while the
program runs. People mostly use it with offline games, and it's also a
handy way to learn how software works under the hood.

Fork Engine is a community fork of Cheat Engine, maintained by AzeoLXC,
with Windows builds published on the
[Releases page](https://github.com/AzeoLXC/fork-engine/releases). It's
separate from the official Cheat Engine release.

[English](README.md) | [简体中文](README_zh-CN.md) | [Español](README_es.md) | [Deutsch](README_de.md) | [日本語](README_ja.md) | [Français](README_fr.md) | [Português (Brasil)](README_pt-BR.md) | [Русский](README_ru.md) | [한국어](README_ko.md) | [Bahasa Indonesia](README_id.md)

> [!NOTE]
> Please use this on software you own or are allowed to inspect, ideally
> offline. Modifying online games affects other players, can break the
> game's rules, and can get your account banned.

## Download

Grab the latest build from
[Releases](https://github.com/AzeoLXC/fork-engine/releases). There are
two variants, and both contain the x86 and x64 builds:

- **`Fork-Engine_..._universal_Setup.exe`** is the normal choice. Run
  it and pick whether to install for just your user or for everyone
  on the PC; no administrator rights are needed for a per-user
  install. Fork Engine shows up in the Start Menu and can be removed
  again from Windows Settings like any other app. The in-app updater
  downloads this one.
- **`Fork-Engine_..._portable.zip`** needs no installation. Extract it
  anywhere and run `forkengine-x86_64.exe` or `forkengine-i386.exe`
  from the extracted folder. Settings are still stored in the
  registry under `HKEY_CURRENT_USER\Software\Fork Engine`, so it is
  portable in files, not in settings.

Whichever variant you pick, it contains both builds. Which one you launch depends on the
program you want to inspect, not just on your Windows version:

- **Fork Engine (x64)** for 64-bit programs. Most modern Windows games
  and apps are 64-bit, so this is usually the one you want.
- **Fork Engine (x86)** for 32-bit programs, including older games.

Fork Engine and the target program should match. If scans come up empty
or the process won't open, a mismatched version is the first thing to
check.

Only download from this repository's Releases page. Tools like this are
a popular name for fake downloads, and random sites are an easy way to
end up with something you didn't ask for.

## Your first scan

Here's the basic loop, using a game value you can see on screen:

1. Start the game or program, and note a value you can change, like
   your score, health, or item count.
2. Open Fork Engine and use the process picker to select the running
   program.
3. Type the current value into the scan box and click **First Scan**.
   You'll usually get a long list of possible addresses. That's normal.
4. Go back to the program and change the value, for example by spending
   an item or taking damage.
5. Type the new value and click **Next Scan**. The list gets shorter
   every round.
6. Repeat until only one or a few addresses are left. Double-click the
   address to add it to your list, then edit its value or tick the box
   to freeze it.

If you don't know the exact value, start with an unknown initial value
scan, then narrow it down with increased or decreased value scans as
the number changes in the program.

## What else can it do?

Once you're comfortable with basic scans, there's a lot more in here:

- A debugger and disassembler for following what a program is doing
- Lua scripting for automating scans and building small tools
- Pointer scanning, so an address you found can be found again after
  the program restarts
- A trainer maker for packaging your changes into a standalone file

You don't need any of that to get started. Basic scans cover most of
what people open Fork Engine for.

## Compatibility

The rebrand is a new name, not a new format. Cheat tables (`.CT`),
trainers (`.CETRAINER`), Lua scripts, and plugins from Cheat Engine keep
working as they did before.

Settings are the one exception: Fork Engine keeps its own settings
under `HKEY_CURRENT_USER\Software\Fork Engine`, separate from an
official Cheat Engine install, so existing Cheat Engine settings are
not carried over.

The upstream CE Share community feature is off by default: there is
no first-run setup popup and no server list is fetched at startup.
Its files still ship for manual opt-in. Rename
`autorun/ceshare.lua.disabled` back to `ceshare.lua` and restart to
enable it.

## If something goes wrong

- **The process won't open:** check the architecture match first. If the
  target program runs as administrator, Fork Engine may need to run as
  administrator too. Some programs protect themselves on purpose;
  please don't try to work around that.
- **No results, or the list empties out:** the value on screen may be
  rounded, stored as a different type, or changed by something else
  between scans. Start a fresh scan and try a different value type.
- **The address stops working after a restart:** that's expected.
  Addresses move between runs, which is what pointer scanning and saved
  cheat tables are for.
- **Windows or your antivirus flags the download:** tools that inspect
  other programs' memory often trip security software. Make sure the
  file came from this repository's Releases page, and please don't turn
  off your protection just to run a copy from somewhere else. If a
  release from here gets flagged, open an issue with your Windows and
  antivirus versions so it can be looked into.

## Built from source

Fork Engine is built to be standalone and auditable. The app, Lua,
the VEH debugger, speedhack, tutorials, launcher, TCC libraries, and
the Java agent, and the Direct3D hooks are built in CI from source
in this repository. SQLite, LuaFileSystem, libipt, and libmikmod are
vendored under `third_party/` with their upstream licenses. The
standalone trainer stubs are built in CI from source too. The only
prebuilt binaries left are Microsoft's `dbghelp.dll`/`symsrv.dll`.

Every third-party component, its owner, and its license is listed in
[THIRD_PARTY.md](THIRD_PARTY.md). Release installers ship with a
`SHA256SUMS.txt` so downloads can be verified.

## About this fork

This fork is maintained by [AzeoLXC](https://github.com/AzeoLXC). The
**Fork maintained by AzeoLXC** link in the app's About window opens this
repository, so checking for a newer build takes one click.

Found a problem with this fork, or have a question about a release?
Please use [GitHub Issues](https://github.com/AzeoLXC/fork-engine/issues).

Fork Engine is based on Cheat Engine, from the upstream project at
[github.com/cheat-engine/cheat-engine](https://github.com/cheat-engine/cheat-engine).
All credit for the original tool goes to its author, Dark Byte, and its
contributors.

Third-party components, their owners, and their licenses are listed
in [THIRD_PARTY.md](THIRD_PARTY.md).
