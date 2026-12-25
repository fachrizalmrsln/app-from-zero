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
- `score.py` counts problems cited with a correct file name and a line within 1; ranges over 10 lines are ignored. It does not judge the wording, and a different finding on the same line also counts.
- Cost: the default audit is 6 runs (about $2 at the first run's prices); the trigger test is 8 more short runs.
- Results go to `benchmark/results/` (not committed). Needs `claude`, `jq` and `python3`.

## First run (2026-12-25, `claude-sonnet-5-6`, 1 run per arm)

| | Without skill | With skill |
|---|---|---|
| Cited /15 | 6 | 15 |
| Cost USD | 0.18 | 0.48 |
| Seconds | 19 | 73 |

Much of the gap is citation. Read by hand (by the agent that wrote the sample, not blind), the run without the skill also named most of the uncited problems; it did not mention the hand-built plural (14) or the missing timeout (15). One run per arm proves nothing about averages.

Trigger test with the skill installed as a project skill: 8 of 8.
