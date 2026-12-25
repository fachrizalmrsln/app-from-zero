# mobile-doctor

A skill for coding agents that audits native Android (Kotlin or Java) and iOS (Swift or Objective-C) apps and helps fix them.

For existing code, it reads your project, reports findings with `file:line`, severity and a fix, then waits, and changes only the findings you approve. When you ask it to build something new, such as a transition, it writes the code directly, without a report.

## Topics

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

## Install

Copy the **whole folder**, including `references/`. `SKILL.md` alone does not work: every topic lives in a file under `references/`.

You need git. Pick the line for your agent:

| Agent | Command | Docs |
|---|---|---|
| Claude Code | `git clone https://github.com/fachrizalmrsln/mobile-doctor.git ~/.claude/skills/mobile-doctor` | [skills](https://code.claude.com/docs/en/skills) |
| OpenAI Codex | `git clone https://github.com/fachrizalmrsln/mobile-doctor.git ~/.agents/skills/mobile-doctor` | [build skills](https://learn.chatgpt.com/docs/build-skills) |
| Gemini CLI | `git clone https://github.com/fachrizalmrsln/mobile-doctor.git ~/.gemini/skills/mobile-doctor` | [skills](https://geminicli.com/docs/cli/skills/) |
| GitHub Copilot CLI | `git clone https://github.com/fachrizalmrsln/mobile-doctor.git ~/.copilot/skills/mobile-doctor` | [add skills](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-skills) |

These install the skill for your user. Each linked page also describes project-level folders.

If the skill does not show up, restart the agent. In Gemini CLI and Copilot CLI you can run `/skills reload` instead, then `/skills list` to check.

To update, run `git pull` in the installed folder.

## Use

Open your app's repository in the agent and ask:

- "Use mobile-doctor to audit app size."
- "Use mobile-doctor to check security on the Android app."
- "Use mobile-doctor to check store compliance before I submit."
- "Use mobile-doctor to build a shared element transition from the list to the detail screen."
- "Use mobile-doctor to write tests for the checkout calculation."
- "Use mobile-doctor to audit all topics."

After the report, say which findings to fix.

## Limits

- It mostly reads code, but may run your build tools (Gradle, Android Lint, xcodebuild). These execute the project's build scripts and write build output.
- It does not measure speed or app size on a device.
- It is not a penetration test.
- Store compliance is not legal advice. The agent reads the current Apple and Google pages during the audit; without web access it says the rules were not checked.
- "Unused" code may be reached through reflection, XML, Storyboards or runtime-built names. Check before deleting.
- Tried once on a real app, as a static audit. The build commands in `references/` have still not been run; search patterns added since were checked only on sample strings.
- Third-party tools may be suggested, never installed without your approval.

## Check the skill's structure

```sh
sh check.sh
```

## License

[MIT](LICENSE)
