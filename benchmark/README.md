# Regression test

Run before and after changing the skill, then compare the numbers.

```bash
python3 benchmark/score.py --selftest
```

```bash
sh benchmark/run.sh audit
```

```bash
sh benchmark/run.sh triggers
```

- `app/`: a small Android sample with 15 planted problems. It is never built.
- `key.tsv`: the answer key. It is public, so do not use it to measure a model that may have read this repository.
- `score.py` reports two numbers. "Mentioned": the problem's keyword appears anywhere. "Cited": one line of the report has the keyword, the file name and a line within 1. Keywords are a heuristic: they can miss a differently worded finding.
- Arms: `without`, `with` (skill inside the project) and `outside` (skill loaded from a folder outside the project, like a user-folder install).
- Cost: the default audit is 9 runs (about $1.60 at the prices below); the trigger test is 8 more short runs.
- Results go to `benchmark/results/` (not committed). Needs `claude`, `jq` and `python3`.

## Run of 2026-12-25 (`claude-sonnet-5-6`, 3 runs per arm)

The raw reports are not committed, so this table cannot be checked from the repository.

| | Without | With (skill in project) | Outside (skill outside project) |
|---|---|---|---|
| Mentioned /15 | 13, 13, 13 | 15, 15, 0 | 0, 0, 0 |
| Cited /15 | 9, 3, 4 | 4, 14, 0 | 0, 0, 0 |
| Cost USD per run | 0.09 | 0.38 to 0.40 | 0.06 |
| Seconds | 19 to 20 | 61 to 93 | 5 to 7 |

Read these before using the numbers:

- **Outside:** headless mode denied reading `references/audit.md`, and all three runs stopped and said so instead of auditing from memory. A real session would ask for permission; that was not tested.
- **With, run 3:** the final answer was only "now writing the report". The run produced no report. It counts as a failure of that run.
- **With, run 1:** cited paths as `Main:27`, short for `MainActivity.kt`, which the scorer does not count. `references/audit.md` now asks for full file names; not re-measured.
- **Without:** never mentioned the hand-built plural (14) or the missing timeout (15).

Trigger test (beginner prompts in an empty folder, the rest in the sample app): 8 of 8, one run, no competing skills installed.
