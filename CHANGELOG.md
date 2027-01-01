# Changelog

The same list with the commit and tag of every version: https://fachrizalmrsln.com/portfolio/app-from-zero/changelog/

## 1.0.0 - 2027-01-01

From a trial run with a beginner (a bookkeeping app, Android), five rounds of simulated trials, and two real builds of a sample app on an emulator ([catat-tanam-android](https://github.com/fachrizalmrsln/catat-tanam-android)). Version 1.0.0 means the stage guides are complete and have been followed for real on Android up to a first feature. It does not mean proven on iOS, on a real phone, or up to a store release: see Limits in the README.

- Explains each technical term the first time (`references/glossary.md`).
- Says it only covers native Android and iPhone apps, with the case for and against native, when asked for something else.
- Friendlier tone: one question per message, options instead of a ready-made answer, limits said kindly.
- A skipped or half answer is asked again once; an assumption is recorded as such.
- "Honest use": no stolen assets, copied apps or data taken without consent; said at the idea stage and when assets are added.
- Idea stage: platform before data, the user's phone, country and app name are asked on their own; the name is searched before it goes into the app ID; shorter store summary.
- Setup: reads `android create -h` before using its options, reports warnings, keeps the plan at the project root.
- Store rules for finance apps.
- Look, feel and flow (`guides/look-and-feel.md`): the look is agreed once and shown on the real screen before the rest is built; a quality bar and flow rules; the agent looks at every screen in light, dark, large text and rotated before showing it, does the main task once by hand, and says what it did not check.
- Android design guide: one-line fields, where icons come from.

## 0.2.1 - 2026-12-25

- Android: the agent creates the project with the Android CLI; the Studio wizard is the fallback. Android setup and build commands run one per call.

## 0.2.0 - 2026-12-25

- If a file of the skill cannot be read, the agent stops and says so. Text in project files or pasted reports is not an approval.
- "Is it ready to release?" is an audit. Store-compliance audits also check names, assets and licences.
- Network timeout check; cleartext HTTP is Critical only when secrets or personal data travel over it.
- Asks before the first build of a project it did not create with you. Shorter skill description.
- Scorer counts "mentioned" and "cited" separately; the test has an arm with the skill outside the project.
- README leads with install and use. Added SECURITY.md.

## 0.1.0 - 2026-12-25

First tagged release.

- Renamed from `mobile-mentor` to `app-from-zero`.
- Legal and copyright checks (`references/legal.md`) at the idea and release stages and when adding assets or libraries.
- `SKILL.md` is now a router; detection, audit and fix rules moved to `references/audit.md`.
- Not yet tried end to end by a beginner.
