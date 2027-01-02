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
- **Lua 5.3.6** (`Cheat Engine/lua53/`, official lua.org
  tarball SHA-256 `fc5fd69bb8736323f026672b1b7235da613d7177e72558893a0bdcd320466d60`), **Lua 5.1.4**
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
  components, source in this repository, both built in CI. The
  Direct3D hooks compile against the official Microsoft NuGet
  package `Microsoft.DXSDK.D3DX` 9.29.952.8, downloaded in CI at a
  pinned version with SHA-256 verification and not vendored, since
  its headers are not licensed for redistribution as source.
- **SQLite 3.55.0** (`third_party/sqlite/`): public domain, by the
  SQLite developers, official amalgamation zip SHA3-256
  `d1ae05ff834bde94ce8d795034d3727ea12fae09711b96703539ba580b824214`.
  Built in CI as `sqlite3.dll`.
- **LuaFileSystem 1.9.0** (`third_party/luafilesystem/`): Kepler
  Project, MIT-style license in `third_party/luafilesystem/LICENSE`,
  official lunarmodules release archive SHA-256
  `1142c1876e999b3e28d1c236bf21ffd9b023018e336ac25120fb5373aade1450`.
  Built in CI as `lfs.dll`.
- **Intel Processor Trace decoder library (libipt) 1.5**
  (`third_party/libipt/`): Intel Corporation, BSD-3-Clause license
  in `third_party/libipt/LICENSE`. Built in CI as `libipt-32.dll`
  and `libipt-64.dll`.
- **Standalone trainer stubs** (`Cheat Engine/sfx/`): Cheat Engine
  components, source in this repository, built in CI as
  `standalonephase1.dat` and `tiny.dat` from
  `sfx/level1/standalonelevel1/` and as `standalonephase2.dat` from
  `sfx/level2/`. The generated trainer extracts and runs its payload
  by design, so antivirus heuristics can still flag generated
  trainers even though the stubs are built from this source.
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

## License not yet proven from repository contents

License and copyright headers, and attribution required by a
license, are kept. Explanatory comments and non-license
attribution comments in the project's own code have been removed.
These files are not claimed under any license:
`xmlSimple.lua`, `class.lua`, `custombase85.pas`, `xinput.pas`,
uFMOD (`xmplayer/libufmod.o`, binary without source), and the
Pascal bindings for mikmod, libipt, bCrypt, cvconst, and winsapi.

## Build tools (not redistributed)

- **Lazarus / Free Pascal** and **Inno Setup**: downloaded in CI
  at pinned versions with SHA-256 verification, not vendored.
