# Scan benchmark

Native Windows benchmark for the scan shapes Fork Engine uses most:
exact 4-byte value, array-of-bytes with wildcards, float range, and
case-insensitive string search over an in-memory buffer.

It is a Pascal console program built from `scan_benchmark.lpr` and
measures the whole-buffer scans in `Cheat Engine/forkscancore.pas`,
the GUI-free core unit whose predicates `memscan` uses. It does not
attach to any process, and it does not measure threading, region
walking, result storing, or the UI, so treat the numbers as a
before/after comparison for scan-loop changes on the same PC, not as
absolute in-game scan speed.

## Run on Windows

No install needed. Download the `scan-benchmark-<sha>` artifact from
the latest CI run (GitHub repo, Actions tab, newest successful
"Build and release Fork Engine" run, Artifacts section), unzip it,
and run the x64 build:

```bat
scan_benchmark_x64.exe
```

An x86 build is included when the CI cross compiler is available.
Options: `--size-mib 64` sets the buffer size (default 256),
`--repeat 3` sets runs per scenario (default 3), and `--no-pause`
skips the press-Enter prompt at the end (for scripts and CI). The
best time per
scenario wins. The header shows build, OS, and CPU info, live status
lines print as each scenario runs, and a results table at the end
shows seconds, MiB/s, and hit count per scenario with dot decimal
separators regardless of locale. The window waits for Enter at the
end so a double-click does not close it before the results can be
read. Paste the whole output when reporting a baseline.

Close heavy background programs first and run it a few times; only
compare numbers taken under the same conditions and arguments.
