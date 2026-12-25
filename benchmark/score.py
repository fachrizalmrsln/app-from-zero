#!/usr/bin/env python3
"""Count planted problems cited with a correct file and line. Usage: score.py REPORT... | --selftest"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).parent
TOLERANCE = 1
MAX_RANGE = 10  # a whole-file range is not a citation


def load_key():
    """Return {id: [(file, line), ...]} with line numbers read from the sample app."""
    key = {}
    for row in (ROOT / "key.tsv").read_text().splitlines():
        if row.startswith("#") or not row:
            continue
        number, path, needles, _ = row.split("\t")
        anchors = []
        for needle in needles.split("||"):
            file, text = needle.split("::") if "::" in needle else (path, needle)
            lines = (ROOT / "app" / file).read_text().splitlines()
            hits = [(file, n) for n, line in enumerate(lines, 1) if text in line]
            assert hits, f"key {number}: {text!r} not in {file}"
            anchors += hits
        key[int(number)] = anchors
    return key


def found(report, key):
    """Ids whose file:line (or file:first-last) appears in the report."""
    cites = [
        (name, int(first), int(last or first))
        for name, first, last in re.findall(r"([\w.]+\.(?:kts?|xml)):(\d+)(?:-(\d+))?", report)
    ]
    cites = [c for c in cites if c[2] - c[1] <= MAX_RANGE]
    return sorted(
        number
        for number, anchors in key.items()
        if any(
            Path(file).name == name and first - TOLERANCE <= line <= last + TOLERANCE
            for file, line in anchors
            for name, first, last in cites
        )
    )


def selftest():
    key = load_key()
    file, line = key[5][0]
    assert 5 in found(f"| A1 | `{file}:{line}` |", key)
    assert 5 not in found(f"{file}:{line + 40}", key)
    assert found("no citations here", key) == []
    assert found("MainActivity.kt:1-80", key) == []
    print(f"OK: {len(key)} planted problems")


if __name__ == "__main__":
    if sys.argv[1:] == ["--selftest"]:
        selftest()
    else:
        key = load_key()
        for name in sys.argv[1:]:
            hits = found(Path(name).read_text(), key)
            missed = sorted(set(key) - set(hits))
            print(f"{Path(name).name}: cited {len(hits)}/{len(key)}, missed {missed}")
