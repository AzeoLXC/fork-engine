#!/usr/bin/env python3
"""Fork Engine scan baseline benchmark.

Measures raw scan throughput over an in-memory buffer for the scenario
shapes Fork Engine uses most: exact 4-byte value, array-of-bytes with
wildcards, float range, and case-insensitive string search.

This is a machine baseline for comparing runs on the same PC before and
after scan changes. It does not measure Fork Engine itself and it does
not attach to any process.

Usage:
    py scan_benchmark.py [--size-mib 64] [--repeat 3]
"""

import argparse
import random
import struct
import time
from array import array


def build_buffer(size_bytes):
    rng = random.Random(20261224)
    buf = bytearray(rng.randbytes(size_bytes))
    exact = struct.pack("<I", 0x12345678)
    aob = bytes([0x48, 0x8B, 0x05, 0x11, 0x22, 0x33, 0x44, 0x48, 0x85, 0xC0])
    text = b"FoRk EnGiNe BeNcHmArK"
    float_hit = struct.pack("<f", 123.5)
    step = max(1, size_bytes // 1024)
    for offset in range(0, size_bytes - 64, step):
        buf[offset:offset + 4] = exact
        buf[offset + 16:offset + 26] = aob
        buf[offset + 32:offset + 32 + len(text)] = text
        buf[offset + 56:offset + 60] = float_hit
    return bytes(buf)


def scan_exact_dword(buf):
    needle = struct.pack("<I", 0x12345678)
    hits = 0
    start = 0
    while True:
        index = buf.find(needle, start)
        if index < 0:
            return hits
        hits += 1
        start = index + 1


def scan_aob_wildcard(buf):
    anchor = bytes([0x48, 0x8B, 0x05])
    tail = bytes([0x48, 0x85, 0xC0])
    hits = 0
    start = 0
    while True:
        index = buf.find(anchor, start)
        if index < 0 or index + 10 > len(buf):
            return hits
        if buf[index + 7:index + 10] == tail:
            hits += 1
        start = index + 1


def scan_float_range(buf):
    values = array("f")
    values.frombytes(buf[:len(buf) // 4 * 4])
    hits = 0
    for value in values:
        if 123.0 <= value <= 124.0:
            hits += 1
    return hits


def scan_string_ci(buf):
    needle = b"fork engine benchmark"
    lowered = buf.lower()
    hits = 0
    start = 0
    while True:
        index = lowered.find(needle, start)
        if index < 0:
            return hits
        hits += 1
        start = index + 1


SCENARIOS = [
    ("exact dword", scan_exact_dword),
    ("aob wildcard", scan_aob_wildcard),
    ("float range", scan_float_range),
    ("string case-insensitive", scan_string_ci),
]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--size-mib", type=int, default=64,
                        help="buffer size in MiB (default 64)")
    parser.add_argument("--repeat", type=int, default=3,
                        help="runs per scenario, best time wins (default 3)")
    args = parser.parse_args()
    if args.size_mib < 1 or args.repeat < 1:
        parser.error("--size-mib and --repeat must be at least 1")
    size_bytes = args.size_mib * 1024 * 1024
    print("Fork Engine scan baseline: %d MiB buffer, %d run(s) per scenario"
          % (args.size_mib, args.repeat))
    buf = build_buffer(size_bytes)
    for name, scenario in SCENARIOS:
        best = None
        hits = 0
        for _ in range(args.repeat):
            started = time.perf_counter()
            hits = scenario(buf)
            elapsed = time.perf_counter() - started
            if best is None or elapsed < best:
                best = elapsed
        mib_per_second = args.size_mib / best if best > 0 else 0.0
        print("%-26s %8.3f s  %9.1f MiB/s  hits=%d"
              % (name, best, mib_per_second, hits))
    print("Compare only runs on the same PC with the same arguments.")


if __name__ == "__main__":
    main()
