# Contributing

Fork Engine is a community fork of Cheat Engine by Dark Byte and
contributors. Keep changes small, focused, and compatible: cheat
tables (`.CT`/`.CETRAINER`), the Lua API, and plugin exports are
public interfaces.

- Build with Lazarus: open `Cheat Engine/cheatengine.lpi` and build
  the `Release 64-Bit` and `Release 32-Bit` modes, or let CI do it.
- Preserve each file's existing line endings (see `.gitattributes`).
- Prebuilt payload binaries under `Cheat Engine/bin` are listed in
  `installer/payload-manifest.sha256`; update the manifest in the
  same change whenever a blob changes, and say where it came from.
- One logical change per commit, with a short conventional title.
