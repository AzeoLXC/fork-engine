# Scan benchmark

Baseline throughput for the scan shapes Fork Engine uses most: exact
4-byte value, array-of-bytes with wildcards, float range, and
case-insensitive string search over an in-memory buffer.

This measures the machine, not Fork Engine itself. It does not attach
to any process. Use it to compare runs on the same PC with the same
arguments before and after scan changes.

## Run on Windows

Requires Python 3. From this folder:

```bat
py scan_benchmark.py
```

Options: `--size-mib 64` sets the buffer size, `--repeat 3` sets runs
per scenario. The best time per scenario wins. Output is seconds,
MiB/s, and hit count per scenario.

Close heavy background programs first and run it a few times; only
compare numbers taken under the same conditions.
