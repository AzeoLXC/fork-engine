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
  components, source in this repository. CEJVMTI is built in CI;
  the Direct3D hook binaries are still prebuilt (see below).
- **SQLite 3.8.8** (`third_party/sqlite/`): public domain, by the
  SQLite developers. Built in CI as `sqlite3.dll`.
- **LuaFileSystem 1.6.3** (`third_party/luafilesystem/`): Kepler
  Project, MIT-style license in `third_party/luafilesystem/LICENSE`.
  Built in CI as `lfs.dll`.
- **Intel Processor Trace decoder library (libipt) 1.5**
  (`third_party/libipt/`): Intel Corporation, BSD-3-Clause license
  in `third_party/libipt/LICENSE`. Built in CI as `libipt-32.dll`
  and `libipt-64.dll`.
- **libmikmod 3.1.18** (`third_party/libmikmod/`): Miodrag Vallat
  and contributors, GNU Library General Public License version 2
  or later (`third_party/libmikmod/COPYING.LIB`; the LGPL 2.1 text
  is in `third_party/libmikmod/COPYING.LESSER`). Built in CI as
  `libmikmod32.dll` and `libmikmod64.dll`.

## Prebuilt binaries shipped in the installer

Every prebuilt binary below is listed with its SHA-256 in
`installer/payload-manifest.sha256` and verified in CI. Binaries
built in CI from the sources above are not in that manifest.

- **Microsoft `dbghelp.dll` / `symsrv.dll`** (10.0.22000.194, plus
  6.3.9600.x under `win64/old/`): proprietary Microsoft binaries,
  redistributed unmodified for symbol handling. Not Fork Engine
  code and not open source.
- **Direct3D hook binaries** (`CED3D10Hook.dll`, `CED3D11Hook.dll`,
  `ced3d9hook.dll`, `d3dhook.dll`, and their 64-bit variants):
  built from the Direct3D hook source above, but still shipped
  prebuilt until they can be built in CI.

## License not yet proven from repository contents

These are kept as-is with attribution to their original authors
where known, and are not claimed under any license:
`xmlSimple.lua`, `class.lua`, `custombase85.pas`, `xinput.pas`,
uFMOD (`xmplayer/libufmod.o`, binary without source), and the
Pascal bindings for mikmod, libipt, bCrypt, cvconst, and winsapi.

## Build tools (not redistributed)

- **Lazarus / Free Pascal** and **Inno Setup**: downloaded in CI
  at pinned versions with SHA-256 verification, not vendored.
