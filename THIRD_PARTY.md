# Third-party components

Fork Engine is a community fork of Cheat Engine by Dark Byte and
contributors. It is a non-donation project. This file lists every
component in this repository that is not original Fork Engine code,
who owns it, and under what license it is included. Where a license
could not be proven from the repository contents, that is stated
plainly instead of guessed.

## Built from source in this repository

- **Cheat Engine core** (`Cheat Engine/`, `DBKKernel/`, `dbvm/`):
  by Dark Byte and contributors. No root LICENSE file exists
  upstream, so no license is claimed for the codebase as a whole.
  Attribution is kept in the app, README, and wiki.
- **Lua 5.3.0** (`Cheat Engine/lua53/`), **Lua 5.1.4**
  (`lua/`), and a modified **Lua 5.3.5** (`dbvm/vmm/lua/`):
  by Lua.org / PUC-Rio, MIT-style license in the tail of `lua.h`.
- **TinyCC 0.9.27** (`Cheat Engine/tcclib/`): mixed licensing,
  LGPL-2.0-or-later headers, LGPL-2.1 `COPYING`, and
  `libtcc1.c` GPL-2.0-or-later with a linking exception.
  It is not claimed as MIT.
- **JVCL design-time units** (`Cheat Engine/jvdesign/`):
  MPL-1.1 per its unit headers; no separate
  LICENSE file is present.
- **diStorm64 1.7.30** (disassembler headers): BSD-style per its
  headers; the upstream `COPYING` file is not present.
- **mingw-w64 headers** (`Cheat Engine/bin/include/`,
  `Cheat Engine/tcclib/win32/include/`): public domain, except
  `jni.h` from AOSP under Apache-2.0.
- **EDK II `mpService.h`**: Intel, BSD-2-Clause-Patent.
- **Direct3D hooks** (`Cheat Engine/Direct x mess/`) and
  **CEJVMTI** (`Cheat Engine/Java/CEJVMTI/`): Cheat Engine
  components, source in this repository.

## Prebuilt binaries shipped in the installer

Every shipped binary is listed with its SHA-256 in
`installer/payload-manifest.sha256` and verified in CI.

- **Microsoft `dbghelp.dll` / `symsrv.dll`** (10.0.22000.194, plus
  6.3.9600.x under `win64/old/`): proprietary Microsoft binaries,
  redistributed unmodified for symbol handling. Not Fork Engine
  code and not open source.
- **SQLite 3.8.8** (`sqlite3.dll`): public domain, by the SQLite
  developers.
- **LuaFileSystem 1.6.3** (`lfs.dll`): Kepler Project. Source is
  not in this repository yet.
- **Intel Processor Trace** (`libipt-32.dll`, `libipt-64.dll`):
  Intel. Source is not in this repository yet.
- **libmikmod** (`libmikmod32.dll`, `libmikmod64.dll`): source is
  not in this repository yet.
- **Lua 5.3.0 binaries** (`lua53-32.dll`, `lua53-64.dll`,
  `lua_extra/`): built from the Lua source above; being moved to
  CI builds from that source.
- **Direct3D hook and CEJVMTI binaries**: built from the sources
  above; being moved to CI builds from those sources.

## License not yet proven from repository contents

These are kept as-is with attribution to their original authors
where known, and are not claimed under any license:
`xmlSimple.lua`, `class.lua`, `custombase85.pas`, `xinput.pas`,
uFMOD (`xmplayer/libufmod.o`, binary without source), and the
Pascal bindings for mikmod, libipt, bCrypt, cvconst, and winsapi.

## Build tools (not redistributed)

- **Lazarus / Free Pascal** and **Inno Setup**: downloaded in CI
  at pinned versions with SHA-256 verification, not vendored.
