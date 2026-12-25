<div align="center">

# mobile-mentor

**From an app idea to a native Android or iPhone app, guided by your coding agent.**
No mobile development experience needed.

![License: MIT](https://img.shields.io/badge/license-MIT-blue)
![Platforms](https://img.shields.io/badge/platforms-Android%20%7C%20iOS-green)
![Format](https://img.shields.io/badge/format-Agent%20Skill-orange)

[Quick start](#quick-start) · [How it works](#how-it-works) · [Results](#results-with-and-without-the-skill) · [For developers](#for-developers-audit-an-existing-app) · [Limits](#limits)

</div>

---

## The problem

A coding agent can write mobile code. If you do not know mobile development, you do not know what to ask it for:

| What you see | What is often missing |
|---|---|
| The app opens and works | Secrets in the code, unencrypted traffic, crashes on empty input |
| It looks fine on your screen | Screen reader support, large text, dark mode, platform design rules |
| "It's finished" | Store rules, privacy forms, signing key backup, testing requirements |

## The solution

**mobile-mentor** is a skill: a folder of instructions your agent reads. It is not an app, and you do not run it yourself. It makes the agent:

- **lead the conversation** with plain questions, one at a time, in your language;
- **decide the technical matters** and explain each in everyday words;
- **leave to you** what the app does, what it costs and what data it collects;
- **follow each platform**: Material Design 3 on Android, Human Interface Guidelines on iPhone;
- **not call anything done** until it was built and seen running.

## How it works

```mermaid
flowchart LR
    A[1. Idea] --> B[2. Setup] --> C[3. Build] --> D[4. Check] --> E[5. Release] --> F[6. Maintain]
```

| Stage | What happens | What you get |
|---|---|---|
| 1. Idea | Plain questions about who it is for and what it must do; fees and accounts are explained | `APP_PLAN.md` |
| 2. Setup | Your tools are checked; nothing is installed without your yes | An empty app that runs |
| 3. Build | One feature at a time, with a screen sketch first | A working feature you can look at |
| 4. Check | Security, stability, accessibility and more | Findings in plain words; you say what to fix |
| 5. Release | Store texts, privacy policy draft, forms, signing | A list of exactly what you must click |
| 6. Maintain | Crash fixes and updates that keep your users' data | A safe next version |

To continue another day, open the same project folder. The agent reads `APP_PLAN.md` and carries on.

## Results: with and without the skill

Same prompts, same model (`claude-sonnet-5-6`), 3 runs per cell, on a small Android sample app with 10 planted problems and on an empty folder with a beginner's app idea.

| Release check of the sample app | Without | With |
|---|---|---|
| Planted problems found (of 10) | 8.7 | 9.0 |
| Problems pointed to the correct file and line | 5.0 | **8.7** |
| Severity on each finding | No (two groups) | **Yes (4 levels)** |
| Source files changed before asking | 0 | 0 |
| Time per run | 33 s | 70 s |
| Cost per run | $0.16 | $0.39 |

| Beginner: "I want an app to record daily expenses" | Without | With |
|---|---|---|
| Runs that asked a technology or setup question | 2 of 3 | **0 of 3** |
| Technical terms in the answer, average | 6.0 | **0.0** |
| Runs that mentioned a store fee | 0 of 3 | 1 of 3 |

**Read this honestly:** the skill did **not** find meaningfully more bugs. It made the findings easier to act on and the questions easier to answer, and it cost about 2.5 times as much. The sample is small and was written by the tester. Method, every run and all limits: [BENCHMARK.md](BENCHMARK.md).

## Quick start

### 1. Install

Copy the **whole folder**. `SKILL.md` alone does not work: it needs `guides/` and `references/`. Type the command in your terminal (on a Mac, the Terminal app), or ask your agent to run it. On Windows, use PowerShell and replace `~` with `$HOME`.

You need git. Pick the line for your agent:

| Agent | Command | Docs |
|---|---|---|
| Claude Code | `git clone https://github.com/fachrizalmrsln/mobile-mentor.git ~/.claude/skills/mobile-mentor` | [skills](https://code.claude.com/docs/en/skills) |
| OpenAI Codex | `git clone https://github.com/fachrizalmrsln/mobile-mentor.git ~/.agents/skills/mobile-mentor` | [build skills](https://learn.chatgpt.com/docs/build-skills) |
| Gemini CLI | `git clone https://github.com/fachrizalmrsln/mobile-mentor.git ~/.gemini/skills/mobile-mentor` | [skills](https://geminicli.com/docs/cli/skills/) |
| GitHub Copilot CLI | `git clone https://github.com/fachrizalmrsln/mobile-mentor.git ~/.copilot/skills/mobile-mentor` | [add skills](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-skills) |

These install the skill for your user. Each linked page also describes project-level folders.

If the skill does not show up, restart the agent. In Gemini CLI and Copilot CLI you can run `/skills reload` instead, then `/skills list` to check.

To update, run `git pull` in the installed folder.

### 2. Start

Make an empty folder, open your agent in it, and type your idea:

> /mobile-mentor I want an app that helps me remember when to water my plants.

`/mobile-mentor` works in Claude Code. In other agents, start with "Use mobile-mentor." A plain sentence can also work, but another installed skill (for example a general brainstorming skill) may take over.

Then answer its questions. "I don't know" is a fine answer: ask for a recommendation.

## What you need

- A coding agent from the table below.
- A computer. An iPhone app can only be built on a Mac. Android works on macOS, Windows or Linux.
- Free disk space in the tens of gigabytes for the build tools.
- Android and iPhone apps are built separately, so both is close to twice the work. Start with one.

## What only you can do

The agent prepares these and tells you where to click, but they are yours:

- Accept licences and type passwords. Never paste a password or key into the chat.
- Install Xcode from the App Store (iPhone apps).
- Click through the new-project screens in Android Studio or Xcode. (Without Android Studio, the agent can create the Android project for you.)
- Look at the running app and say whether it does what you meant.
- Connect your phone and switch on developer mode.
- Create the Apple or Google developer account, pay its fee and pass identity checks. This can take weeks on Google, so read the warning at the idea stage.
- Back up the signing key that proves updates come from you.
- Put the privacy policy on a public web page and confirm the privacy answers.
- Press submit. The agent never publishes or pushes anything.

## For developers: audit an existing app

Works on native Android (Kotlin or Java) and iOS (Swift or Objective-C). Open the repository and ask:

```text
/mobile-mentor audit app size
/mobile-mentor check security on the Android app
/mobile-mentor check store compliance before I submit
/mobile-mentor write tests for the checkout calculation
/mobile-mentor audit all topics
```

Findings come with `file:line`, severity and a fix. The agent waits, then changes only the findings you approve by ID. New code you ask for is written directly.

<details>
<summary><b>13 audit topics</b></summary>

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

Not covered: CI, Flutter, React Native, Kotlin Multiplatform UI.

</details>

## Limits

- It helps you get ready for the store. It cannot guarantee approval.
- No Flutter, React Native, Kotlin Multiplatform UI, web apps or CI setup. It does not design or run a complex server.
- Data stays on the phone by default. Accounts, sync or an AI service need a server, which costs money; the agent asks first.
- If it cannot run the app (weak computer, no Mac), it says "built, not seen" or "written, not built", not "done".
- It may run your build tools (Gradle, Android Lint, xcodebuild). These execute the project's build scripts and write build output.
- It does not measure speed or app size on a device, and it is not a penetration test.
- Store compliance and privacy drafts are not legal advice. The agent reads the current Apple and Google pages; without web access it says the rules were not checked.
- "Unused" code may be reached through reflection, XML, Storyboards or runtime-built names. Check before deleting.
- The idea-to-store journey has not been tried end to end. The audit was tried once on a real app, as a static audit; the build commands in `references/` have still not been run, and search patterns added since were checked only on sample strings.
- Third-party tools and libraries may be suggested, never added without your approval.

## Project structure

```text
mobile-mentor/
├── SKILL.md       # routing, rules, audit flow
├── guides/        # one file per stage, plus Android and iOS design
├── references/    # 13 audit topics
├── BENCHMARK.md   # with and without comparison
└── check.sh       # structure check: sh check.sh
```

## Contributing

Issues and pull requests are welcome. Store rules and platform APIs change often: a correction with a link to the official page is the most useful kind. Run `sh check.sh` before opening a pull request. Please do not include code or data from private projects.

## License

[MIT](LICENSE)
