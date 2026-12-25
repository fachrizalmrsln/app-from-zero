# Changelog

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
