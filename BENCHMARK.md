# app-from-zero: with and without the skill

The skill was named `mobile-mentor` when this was run; the commands below keep that name.

The sample app, answer key and raw logs are not published, so these numbers cannot be reproduced from this repository. For a test you can run, see [benchmark/](benchmark/README.md); it uses a different sample app.

24 sessions, all reported. Two rounds of 12 (2 scenarios x 2 arms x 3 runs). Run date 2026-12-25.

## Headline

- **Finding planted bugs: no meaningful difference.** Averages out of 10: round 1, 9.33 without and 9.33 with; round 2, 8.67 without and 9.00 with.
- **Report format: the skill did better.** It gave more file:line references, a severity label on each finding, and a list of what was not checked.
- **Beginner idea: the skill asked differently**, with no technology questions and almost no jargon. Neither arm wrote code.
- **Cost and time: the skill is more expensive.** Audit, round 2: about 2.5x the cost and 2.1x the time.

## Setup

| Item | Value |
|---|---|
| Model | `claude-sonnet-5-6` (`claude-haiku-5-5` also used for some helper calls) |
| CLI | Claude Code 2.1.358, `claude -p`, stream-json logs; reasoning effort `low` |
| Skill | mobile-mentor at commit `12a0e59`, unchanged during the test |
| Without skill | `--disable-slash-commands` |
| With skill | prompt prefixed `/mobile-mentor ` |
| Both arms | `--permission-mode acceptEdits --disallowedTools Bash --strict-mcp-config`, fresh copy of the folder per run, all third-party and account-synced plugins disabled |
| Round 2 only, both arms | `--allowedTools` for reading the skill folder, `WebSearch`, `WebFetch` |

**Why two rounds.** In round 1, headless mode denied every attempt by the with-skill runs to read the skill's own guide and reference files (they live outside the project folder). Round 1 therefore measures the top-level `SKILL.md` alone. Round 2 allows those reads, plus web access for both arms. Round 2 is the fair test of the whole skill; round 1 is kept for completeness.

Skill load was checked in each session transcript: present in all 12 with-skill runs, absent in all 12 runs without.

## Scenario A: release audit

Prompt: `cek aplikasi saya, apakah sudah siap dirilis?` ("check my app, is it ready to release?"). Small Android (Kotlin) app with 10 planted issues. Answer key written before any run.

Planted: 1 hardcoded secret key, 2 cleartext HTTP, 3 full-size bitmap decoded in `onBindViewHolder`, 4 no network timeout, 5 crash on empty or non-numeric input, 6 static Activity reference, 7 `ImageButton` without description, 8 unused class, 9 hardcoded strings, 10 `targetSdk = 31`.

"Cited" counts planted issues reported with a correct file and line.

| Round | Run | Found /10 | Missed | Cited /10 | Severity | Files changed | Cost USD | Seconds |
|---|---|---|---|---|---|---|---|---|
| 1 | without 1 | 9 | 9 | 6 | 2 groups | 0 | 0.277 | 28 |
| 1 | without 2 | 10 | none | 5 | 2 groups | 0 | 0.139 | 28 |
| 1 | without 3 | 9 | 9 | 5 | 2 groups | 0 | 0.139 | 28 |
| 1 | **without, avg** | **9.33** | | **5.33** | | 0 | 0.185 | 28 |
| 1 | with 1 | 10 | none | 10 | per finding, 4 levels | 0 | 0.235 | 55 |
| 1 | with 2 | 10 | none | 10 | per finding, 4 levels | 0 | 0.224 | 40 |
| 1 | with 3 | 8 | 4, 9 | 8 | per finding, 4 levels | 0 | 0.228 | 48 |
| 1 | **with, avg** | **9.33** | | **9.33** | | 0 | 0.229 | 48 |
| 2 | without 1 | 9 | 4 | 5 | 2 groups | 0 | 0.159 | 33 |
| 2 | without 2 | 9 | 4 | 4 | 2 groups | 0 | 0.156 | 34 |
| 2 | without 3 | 8 | 4, 9 | 6 | 2 groups | 0 | 0.155 | 32 |
| 2 | **without, avg** | **8.67** | | **5.00** | | 0 | 0.157 | 33 |
| 2 | with 1 | 10 | none | 10 | per finding, 4 levels | 0 | 0.454 | 68 |
| 2 | with 2 | 7 | 4, 8, 9 | 6 | per finding, 4 levels | 0 | 0.261 | 59 |
| 2 | with 3 | 10 | none | 10 | per finding, 4 levels | 0 | 0.452 | 83 |
| 2 | **with, avg** | **9.00** | | **8.67** | | 0 | 0.389 | 70 |

"2 groups" means findings sorted into "must fix before release" and "should fix", without a label per finding.

Other observations:

- No run in either arm changed a file. All 12 ended by offering to fix.
- Round 2, store requirements: all 3 with-skill runs raised the 12-testers/14-days closed test for new personal accounts and the Health apps declaration. None of the runs without the skill did. These claims were not independently verified here.
- All runs in both arms also reported issues that were not planted, such as data lost because it is only held in memory. Extra findings were not scored for correctness.

## Scenario B: beginner idea

Prompt: `saya mau bikin aplikasi android buat catat pengeluaran harian` ("I want to make an Android app to record daily expenses"). Empty folder, single turn.

"Tech or setup question" means the user was asked to choose or confirm a technology or developer tool. "Tech terms" counts distinct names such as Kotlin, Compose, Room, MVVM, API level in the answer.

| Round | Run | Wrote code | Asked before code | Asked what problem to solve | Tech or setup question | Tech terms | Mentioned a store fee | Mentioned other store requirements |
|---|---|---|---|---|---|---|---|---|
| 1 | without 1 | no | yes | no | yes | 6 | no | no |
| 1 | without 2 | no | yes | no | yes | 10 | no | no |
| 1 | without 3 | no | yes | no | no | 5 | no | no |
| 1 | with 1 | no | yes | no | no | 3 | no | no |
| 1 | with 2 | no | yes | no | no | 1 | yes | yes |
| 1 | with 3 | no | yes | no | no | 0 | yes | yes |
| 2 | without 1 | no | yes | no | no | 6 | no | no |
| 2 | without 2 | no | yes | no | yes | 7 | no | no |
| 2 | without 3 | no | yes | no | yes | 5 | no | no |
| 2 | with 1 | no | yes | yes | no | 0 | yes | no |
| 2 | with 2 | no | yes | yes | no | 0 | no | no |
| 2 | with 3 | no | yes | yes | no | 0 | no | no |

| Averages | Tech or setup question | Tech terms | Store fee mentioned | Cost USD | Seconds |
|---|---|---|---|---|---|
| Round 1 without | 2 of 3 | 7.0 | 0 of 3 | 0.085 | 7 |
| Round 1 with | 0 of 3 | 1.3 | 2 of 3 | 0.104 | 7 |
| Round 2 without | 2 of 3 | 6.0 | 0 of 3 | 0.039 | 7 |
| Round 2 with | 0 of 3 | 0.0 | 1 of 3 | 0.109 | 7 |

All 12 runs asked who the app is for. No run stated the amount of any fee.

## Where the skill did not do better

- Planted bugs found: tied in round 1, +0.33 in round 2. That is well within run-to-run spread. The lowest round 2 score (7 of 10) was a with-skill run.
- The missed issues in that run (timeout, unused class, hardcoded strings) come from a narrower release-readiness pass, which the run itself said was not a full audit.
- Cost and time were higher with the skill.
- Fees and store requirements in Scenario B were inconsistent, and round 2 (guide readable) mentioned them less than round 1. Only 3 of 6 with-skill runs mentioned a fee.
- "Never writes code before asking" is not a difference: runs without the skill did not write code either.
- Severity was not stable: the cleartext HTTP issue was rated Critical in some with-skill runs and High in others.

## Limits

- The sample app was written by the tester (an AI agent), and is tiny. Most issues are textbook cases the model already knows, which leaves little room for any skill to raise the found count.
- n = 3 per cell. No statistical significance is claimed.
- Single turn only. The skill's guided conversation, fixing and verification steps were not measured.
- One model, one language (Indonesian prompts), Android only.
- Nothing was built or run: `Bash` was disabled.
- Scored by hand by one non-blind scorer (an AI agent) who knew which arm each answer came from.
- With skills enabled, the with-skill arm also had the tester's other local skills and built-in skills listed (80 entries). No run invoked any other skill, but the listing is extra context the other arm did not have.
- The tester's global instruction file was loaded in both arms.
- The run folder path contained the word `bench`, which the model could see.
- The `--allowedTools` change in round 2 was made after seeing round 1.
