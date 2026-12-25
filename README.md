# mobile-mentor

A skill for coding agents that takes you from an app idea to a native Android or iPhone app that is ready to submit to a store. You do not need to know mobile development. Developers can also use it to audit and fix an existing app.

A skill is a folder of instructions your agent reads. It is not an app, and you do not run it yourself.

## What it does

The agent works through six stages with you:

1. **Idea:** asks plain questions, one at a time, and writes the plan to `APP_PLAN.md` in your project.
2. **Setup:** checks your computer's tools and gets an empty app running.
3. **Build:** adds one feature at a time, following Material Design 3 (Android) or Apple's Human Interface Guidelines (iPhone), and shows it to you.
4. **Check:** looks for security, stability, accessibility and other problems, and asks before fixing them.
5. **Release:** prepares the store texts, privacy policy draft, forms and a list of what you must click.
6. **Maintain:** fixes crashes and ships updates without losing your users' data.

It decides the technical matters and tells you why in one line. You decide what the app does, for whom, what it costs you and what data it collects. It talks to you in your language. To continue another day, open the same project folder: it reads `APP_PLAN.md` and carries on.

## What you need

- A coding agent from the table below.
- A computer. An iPhone app can only be built on a Mac. Android works on macOS, Windows or Linux.
- Free disk space in the tens of gigabytes for the build tools.
- Android and iPhone apps are built separately, so both is close to twice the work. Start with one.

## Install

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

## First sentence to type

Make an empty folder, open your agent in it, and type your idea, for example:

> Use mobile-mentor. I want an app that helps me remember when to water my plants.

Other installed skills (for example a general brainstorming skill) can take over a plain sentence. In Claude Code, start with `/mobile-mentor` followed by your idea to be sure.

Then answer its questions. "I don't know" is a fine answer; ask for a recommendation.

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

- "Use mobile-mentor to audit app size."
- "Use mobile-mentor to check security on the Android app."
- "Use mobile-mentor to check store compliance before I submit."
- "Use mobile-mentor to build a shared element transition from the list to the detail screen."
- "Use mobile-mentor to write tests for the checkout calculation."
- "Use mobile-mentor to audit all topics."

For existing code it reports findings with `file:line`, severity and a fix, then waits, and changes only the findings you approve by ID. New code you ask for is written directly. In a project that has `APP_PLAN.md`, a bug you report is fixed directly, and the check stage asks one yes-or-no question instead of IDs.

### Topics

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

## Check the skill's structure

```sh
sh check.sh
```

## License

[MIT](LICENSE)
