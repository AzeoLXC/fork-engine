# Tests

FPCUnit suite for the GUI-free core units in `Cheat Engine/`
(`forkscancore.pas`, `forktablecore.pas`): signed and unsigned
byte/word scan ranges, case-insensitive string matching without
buffer mutation, and cheat table XML validation plus round-trip.

CI builds and runs this suite on every push with range and overflow
checks and heaptrc enabled. To run it locally with Free Pascal:

```sh
cd tests
fpc -Mdelphi -Cr -Co -gh -Fu"../Cheat Engine" forkengine_tests.lpr
./forkengine_tests --all --format=plain
```

Scope is deliberately narrow: only logic that lives in GUI-free units
is covered. The full application, debugger, and driver paths still
need manual testing on Windows.
