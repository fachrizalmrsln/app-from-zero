<div align="center">

<img src="assets/logo-rocket.svg" width="180" alt="app-from-zero logo: a rocket lifting off from a phone">

# app-from-zero

*You bring the idea. It brings the mobile know-how.*

![License: MIT](https://img.shields.io/badge/license-MIT-7b5cff)
![Platforms](https://img.shields.io/badge/platforms-Android%20%7C%20iOS-2a1b6b)
![Format](https://img.shields.io/badge/format-Agent%20Skill-ff6b6b)

[Install](#install) · [How to use](#how-to-use) · [Usage in detail](#usage-in-detail) · [How it works](#how-it-works) · [Numbers](#numbers) · [Proof](#an-app-built-with-it) · [Changelog](https://fachrizalmrsln.com/portfolio/app-from-zero/changelog/) · [FAQ](#faq) · [Limits](#limits)

By [@fachrizalmrsln](https://github.com/fachrizalmrsln)

</div>

---

You have an app idea. Your coding agent can write the code. But it talks about Compose and Room, you do not know what those are, and when it says "finished" you cannot tell what is missing: secrets left in the code, text a screen reader cannot read, store rules that block your release.

**app-from-zero** is a folder of instructions your agent reads, so it leads in plain words, decides the technical matters and leaves the product decisions to you. It builds native Android and iPhone apps, and audits existing ones.

## Install

You type no terminal commands: you paste a sentence, and the agent does the copying. You need a coding agent that supports skills (Claude Code, Codex, Gemini CLI, Copilot CLI or another).

Paste this into the chat:

```text
Install this skill for yourself: https://github.com/fachrizalmrsln/app-from-zero/tree/v1.0.0
```

The agent may ask for permission. Allow downloading this repository and copying it into the skills folder; question anything else. Then close the agent, open it again and ask `Do you have the app-from-zero skill?`

<details>
<summary>Install by hand, update or remove</summary>

- **By hand (Claude Code):** `git clone --branch v1.0.0 https://github.com/fachrizalmrsln/app-from-zero ~/.claude/skills/app-from-zero`. Other agents use their own skills folder.
- **Update:** paste `Update the app-from-zero skill to its latest release.` Changes per version, with commits and tags: [changelog](https://fachrizalmrsln.com/portfolio/app-from-zero/changelog/) (or [CHANGELOG.md](CHANGELOG.md)).
- **Remove:** delete the `app-from-zero` folder from your skills folder. Your app projects are not touched.

</details>

> Proven so far: one sample app built from an empty folder to a first feature on an Android emulator ([catat-tanam-android](https://github.com/fachrizalmrsln/catat-tanam-android)). Not proven: a real beginner going from idea to store, iOS beyond a first screen, a real phone.

## How to use

1. Make a new, empty folder for your app, for example `plant-reminder`.
2. Open that folder in your coding agent.
3. Type your idea:

   ```text
   Use app-from-zero. I want an app that helps me remember when to water my plants.
   ```

4. Answer the questions, one at a time. "I don't know" is a fine answer, and you can ask what any word means.

It writes no code before you agree on the plan.

## Usage in detail

### What the first minutes look like

A real session (Claude Code, `claude-sonnet-5-6`), shortened:

> **Agent:** What's the one thing the app must do? My recommendation: you add each plant with a name and how often it needs water. Your phone reminds you when it's due, and you tap **Watered**.
>
> **You:** Just me. I keep forgetting, and two of my plants died.
>
> **Agent:** Since it's only for you, we can leave out accounts and a server. What phone do you have, an iPhone or an Android phone?

### Stage by stage

| Stage | The agent | You | You get |
|---|---|---|---|
| 1. Idea | Asks who it is for and what it must do; warns about fees and legal matters | Answer, then confirm the plan | `APP_PLAN.md` |
| 2. Setup | Checks your computer and tools | Say yes to downloads, accept licences | An empty app that runs |
| 3. Build | Builds one feature at a time | Look at the app and say if it is right | A feature you can see |
| 4. Check | Looks for security, crash and accessibility problems | Say which to fix | A report in plain words |
| 5. Release | Prepares store texts, forms and signing steps | Make accounts, pay, press submit | A submitted app |
| 6. Maintain | Fixes bugs and prepares updates | Report what goes wrong | A new version |

### What to type later

Open the same folder and paste one of these:

```text
Continue my app.
The app closes when I tap Save. Please fix it.
I want to add photos of my plants.
I want to publish my app.
```

### If you already have an app

Works on native Android (Kotlin or Java) and iOS (Swift or Objective-C). Open the repository and ask:

```text
Use app-from-zero to audit app size.
Use app-from-zero to check security on the Android app.
Use app-from-zero to check store compliance before I submit.
Use app-from-zero to write tests for the checkout calculation.
Use app-from-zero to audit all topics.
```

Findings come with `file:line`, severity, an ID and a fix. The agent waits. Approve by ID (`Fix A1 and A3`), and it changes only those. New code you ask for is written directly.

How far the audit is proven: it was tested on a small sample app ([results](benchmark/README.md)) and tried once on a real app, without building it. It has not been tried on a large project.

Screens follow their own platform: [Material Design 3](guides/design-android.md) on Android, [Human Interface Guidelines](guides/design-ios.md) on iPhone.

| Topic | Covers |
|---|---|
| unused-code | Dead code, unused resources and libraries |
| performance | Startup, rendering, memory, battery |
| network | Data usage: caching, batching, pagination |
| animation | Auditing and building animations and transitions |
| app-size | APK, AAB and IPA size |
| security | Data storage, transport, secrets, permissions, Firebase rules files |
| architecture | Structure, module dependencies, layering |
| store-compliance | App Store and Play Store rules |
| accessibility | Screen readers, touch targets, contrast, dynamic text |
| stability | Crashes, ANRs, memory leaks |
| testing | Missing, weak and flaky tests; writing tests |
| localization | Translations, hardcoded strings, plurals, locale formatting, RTL |
| dependencies | Vulnerable, outdated and unpinned libraries, licences |

## How it works

<img src="assets/how-it-works-rocket.svg" width="880" alt="Six stages: idea, setup, build, check, release, maintain.">

It asks one question at a time, in your language, follows Material Design 3 on Android and Human Interface Guidelines on iPhone, and calls nothing done until it was built and seen running. To continue another day, open the same project folder: the agent reads `APP_PLAN.md` and carries on.

## Before / after

<img src="assets/before-after-rocket.svg" width="880" alt="Excerpts from run 1 of each, translated from Indonesian, shortened. Without the skill, the reply proposes Kotlin, Jetpack Compose, Room and MVVM. With app-from-zero, it asks who the app is for and what bothers you most about recording expenses now.">

<img src="assets/hero-rocket.svg" width="880" alt="With the skill: 8.7 of 10 planted problems traced to file and line (without: 5.0), 0 technical terms to a beginner (6.0), 0 of 3 runs asked technology questions (2 of 3). One audit cost $0.39 instead of $0.16 and took 70 s instead of 33 s. Bugs found were about the same.">


**Same bugs found. Easier to act on. Costs more per run.**

## Numbers

These are from the first test, of an earlier version with another sample app. A later run cost about 4 times as much with the skill, and 1 of its 3 runs ended without a report: [benchmark/](benchmark/README.md#run-of-2026-12-25-claude-sonnet-5-6-3-runs-per-arm).

<img src="assets/numbers-rocket.svg" width="880" alt="Without versus with the skill. Planted problems found of 10: 8.7 and 9.0. Correct file and line: 5.0 and 8.7. Technical terms to a beginner: 6.0 and 0.0. Cost per audit: $0.16 and $0.39. Time per audit: 33 and 70 seconds.">

Same prompts, same model (`claude-sonnet-5-6`), 3 runs per cell, on a small Android sample app with 10 planted problems and on an empty folder with a beginner's app idea. The skill did **not** find meaningfully more bugs, and it cost about 2.5 times as much. It also gave a severity level (4 levels) on every finding; without it, findings came in two groups. Method, every run and all limits: [BENCHMARK.md](BENCHMARK.md). To test a change to the skill: [benchmark/](benchmark/README.md).

### Building an app: one trial

25 December 2026, `claude-sonnet-5-6`. An AI played a warung (small shop) owner who cannot program and asked for an expense recorder that keeps data on the phone. One conversation per row, on a Mac with the tools already installed. It is not a benchmark and no real beginner took part.

| Run | Skill | User turns | Cost | Result |
|---|---|---|---|---|
| Android | v0.2.0 | 5 | $2.09 | ran on an emulator |
| Android, again | v0.2.1 content | 3 | $1.73 | ran on an emulator |
| iOS | v0.2.0 | 3 | $1.58 | ran on a simulator |

The tester helped: prepared the emulator, added command permissions, and generated the empty Xcode project. No real phone was used and nothing was published.

### An app built with it

[catat-tanam-android](https://github.com/fachrizalmrsln/catat-tanam-android) is a plant-watering notes app for Android, written by an agent that followed this skill, from an empty folder. Its repository holds the code, the `APP_PLAN.md` the skill wrote, screenshots and an architecture description.

1 January 2027, `claude-sonnet-5-6`, version 1.0.0 content:

| What | Result |
|---|---|
| Features built | 1 of 2 planned (add a plant with its watering interval). Work continues. |
| Build | debug and release builds pass; 3 unit tests, 0 failures; Android Lint 0 errors, 17 warnings |
| Seen running | on an emulator (API 37 image, Pixel 4 profile) in light, dark, large text (1.3) and rotated |
| Main task | 2 taps plus typing the name |
| Kotlin | 13 files, 541 lines |

An AI played the beginner with a script, so the "yes, this is right" answers are not a real user's. No real phone was used, nothing was signed or published, and a screen reader, text larger than 1.3 and Android 7 were not tried.

The skill was also run through five rounds of simulated conversations (42 in all; an AI played users who skip questions, ask for a website, want a loan app, have no Mac and so on), each graded on 12 criteria by a separate agent. Fails of 96 marks per graded round: 23, 8, 11, 12. The fixes after the last round were not graded again.

## FAQ

<details>
<summary><b>What do I need?</b></summary>

- A coding agent that supports skills.
- A computer. An iPhone app can only be built on a Mac. Android works on macOS, Windows or Linux.
- Free disk space in the tens of gigabytes for the build tools.
- Android and iPhone apps are built separately, so both is close to twice the work. Start with one.

</details>

<details>
<summary><b>What do I still have to do myself?</b></summary>

The agent prepares these and tells you where to click, but they are yours:

- Accept licences and type passwords. Never paste a password or key into the chat.
- Install Xcode from the App Store (iPhone apps).
- For iPhone, click through the new-project screens in Xcode. The agent creates the Android project for you.
- Look at the running app and say whether it does what you meant.
- Connect your phone and switch on developer mode.
- Create the Apple or Google developer account, pay its fee and pass identity checks. This can take weeks on Google, so read the warning at the idea stage.
- Back up the signing key that proves updates come from you.
- Put the privacy policy on a public web page and confirm the privacy answers.
- Press submit. The agent never publishes or pushes anything.

</details>

<details>
<summary><b>Is it an app? Do I run it?</b></summary>

No. It is a skill: instructions your coding agent reads.

</details>

## Limits

- It helps you get ready for the store. It cannot guarantee approval.
- No Flutter, React Native, Kotlin Multiplatform UI, web apps or CI setup. It does not design or run a complex server.
- Data stays on the phone by default. Accounts, sync or an AI service need a server, which costs money; the agent asks first.
- If it cannot run the app (weak computer, no Mac), it says "built, not seen" or "written, not built", not "done".
- It may run your build tools (Gradle, Android Lint, xcodebuild). These execute the project's build scripts and write build output.
- It does not measure speed or app size on a device, and it is not a penetration test.
- It warns about copyright, trademarks, licences and personal data law. It cannot confirm that a name or asset is free to use.
- Store compliance, legal checks and privacy drafts are not legal advice. The agent reads the current Apple and Google pages; without web access it says the rules were not checked.
- "Unused" code may be reached through reflection, XML, Storyboards or runtime-built names. Check before deleting.
- The idea-to-store journey has not been tried end to end, and no real beginner has used version 1.0.0. The look guide was followed on Android only; its iOS commands have not been run. In one earlier trial with an AI playing the beginner, on a Mac with the Android tools already installed, a small Android app and a small iOS app were built and ran on an emulator and a simulator. The empty Xcode project was generated by the tester, so the Xcode wizard steps are untested, and no real phone was used. The audit was tried once on a real app, as a static audit; the build commands in `references/` have still not been run, and search patterns added since were checked only on sample strings.
- Third-party tools and libraries may be suggested, never added without your approval.
- The benchmark is small: 3 runs per cell, one model, a sample app written by the tester, single turn, nothing built or run.

Issues and pull requests are welcome, especially corrections with a link to the official page. Run `sh check.sh` first, and do not include code or data from private projects.

## License

[MIT](LICENSE)
