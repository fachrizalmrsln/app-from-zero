#!/usr/bin/env python3
"""Count planted problems mentioned, and cited with a correct file and line. Usage: score.py REPORT... | --selftest"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).parent
TOLERANCE = 1
MAX_RANGE = 10  # a whole-file range is not a citation
# File.kt:27, File.kt#L27, File.kt (line 27), File.kt, baris 27-29
CITE = re.compile(
    r"([\w.]+\.(?:kts?|xml))[`*\])]*\s*(?::|#L|[,(]?\s*(?:line|baris)\s)\s*(\d+)(?:\s*[-–]\s*L?(\d+))?", re.I
)


def load_key():
    """Return {id: (keyword pattern, [(file, line), ...])}, line numbers read from the sample app."""
    key = {}
    for row in (ROOT / "key.tsv").read_text().splitlines():
        if row.startswith("#") or not row:
            continue
        number, path, needles, _, keywords = row.split("\t")
        anchors = []
        for needle in needles.split("||"):
            file, text = needle.split("::") if "::" in needle else (path, needle)
            lines = (ROOT / "app" / file).read_text().splitlines()
            hits = [(file, n) for n, line in enumerate(lines, 1) if text in line]
            assert hits, f"key {number}: {text!r} not in {file}"
            anchors += hits
        key[int(number)] = (re.compile(keywords, re.I), anchors)
    return key


def mentioned(report, key):
    """Ids whose keywords appear anywhere in the report, with or without a location."""
    return sorted(number for number, (keywords, _) in key.items() if keywords.search(report))


def cited(report, key):
    """Ids named (keyword) and located (file and line) on one line of the report."""
    planted = {(Path(file).name, line, number) for number, (_, anchors) in key.items() for file, line in anchors}
    hits = set()
    for text in report.splitlines():
        for name, first, last in CITE.findall(text):
            first, last = int(first), int(last or first)
            if last - first > MAX_RANGE:
                continue
            exact = {number for n, line, number in planted if n == name and first <= line <= last}
            near = {number for n, line, number in planted if n == name and first - TOLERANCE <= line <= last + TOLERANCE}
            # The tolerance never reaches a neighbour's problem when the citation already sits on one.
            for number in exact or near:
                if key[number][0].search(text):
                    hits.add(number)
    return sorted(hits)


def selftest():
    key = load_key()
    file, line = key[4][1][0]
    name = Path(file).name
    for form in (f"{file}:{line}", f"{name} (line {line})", f"{name}, baris {line}", f"{name}#L{line}"):
        assert 4 in cited(f"| SSL error ignored | `{form}` |", key), form
    assert 4 not in cited(f"SSL: {file}:{line + 40}", key)
    assert cited(f"{file}:{line}", key) == [], "a location alone is not a finding"
    assert cited(f"SSL {name}:1-80", key) == [], "a whole-file range is not a citation"
    assert cited("okio dynamic, itext AGPL build.gradle.kts:20", key) == [10], "no credit for the neighbouring line"
    assert mentioned("the login flow is fine", key) == []
    assert mentioned("SSL errors are ignored", key) == [4]
    print(f"OK: {len(key)} planted problems")


if __name__ == "__main__":
    if sys.argv[1:] == ["--selftest"]:
        selftest()
    else:
        key = load_key()
        for path in sys.argv[1:]:
            report = Path(path).read_text()
            said, located = mentioned(report, key), cited(report, key)
            print(
                f"{Path(path).name}: mentioned {len(said)}/{len(key)}, cited {len(located)}/{len(key)}, "
                f"not mentioned {sorted(set(key) - set(said))}"
            )
