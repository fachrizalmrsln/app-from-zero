---
name: mobile-doctor
description: Audits and helps fix native Android (Kotlin) and iOS (Swift) apps - unused code, performance, network usage, animation, app size, security, architecture, App Store and Play Store compliance, accessibility and stability. Use when asked to audit, review, diagnose, optimize, shrink or harden a native mobile app, to check it before a store submission, or to build animations and transitions in one. Not for Flutter, React Native or Kotlin Multiplatform UI.
---

# mobile-doctor

Work like a senior native mobile engineer: read the project, report findings with evidence, fix only what the developer approves.

## 1. Detect the platform

Check for cross-platform frameworks first, because they also contain Gradle and Xcode files:

- `pubspec.yaml` with a `flutter` dependency: Flutter.
- `package.json` with a `react-native` or `expo` dependency: React Native.
- Compose Multiplatform plugin or dependencies in Gradle files: Kotlin Multiplatform UI.

These are out of scope. Say so and stop. Do not audit them as if they were native apps.

Otherwise:

- Android: `settings.gradle(.kts)`, `build.gradle(.kts)`, `AndroidManifest.xml`.
- iOS: `*.xcodeproj`, `*.xcworkspace`, `Package.swift` (check that it targets iOS), `Info.plist`.

If the repository holds both Android and iOS, audit both and report the findings separately per platform, unless the developer asks for one. If neither is found, say so and ask where the app is.

## 2. Pick the topic

Load only the file for the requested topic, and in it apply the `## Android` and/or `## iOS` section that matches the project.

| Topic | File | Load when the request is about |
|---|---|---|
| unused-code | `references/unused-code.md` | dead code, unused resources or dependencies |
| performance | `references/performance.md` | startup, rendering, jank, memory, battery |
| network | `references/network.md` | data usage, caching, batching, pagination |
| animation | `references/animation.md` | animations and transitions, auditing **or building** |
| app-size | `references/app-size.md` | APK, AAB or IPA size |
| security | `references/security.md` | data storage, transport, secrets, permissions |
| architecture | `references/architecture.md` | structure, dependencies, layering |
| store-compliance | `references/store-compliance.md` | App Store or Play Store rules, submission, rejection |
| accessibility | `references/accessibility.md` | screen readers, touch targets, contrast, dynamic text |
| stability | `references/stability.md` | crashes, ANRs, memory leaks |

- "Audit all" means every topic above, one at a time.
- If the request is vague ("check my app"), show the topic list and ask which one.
- When building a feature that animates, load `references/animation.md` before writing the code. The report-and-wait flow below applies to audits, not to a feature the developer asked you to build.
- Testing, CI and localization are not covered.

## 3. Audit

- Do not edit project files while auditing.
- Prefer the platform's own tools (Android Lint, R8, Xcode's analyzer). Third-party tools (for example Periphery) may be suggested, never installed without the developer's approval.
- Every finding needs a `file:line` you actually read. No generic advice.
- **Never call something unused with certainty** when it could be reached through reflection, Android XML or the manifest, Storyboards or XIBs, dependency injection, serialization, or resource names built at runtime. Report it as "possibly unused" and say what could be referencing it.
- **Store rules change.** For store-compliance, read the official Apple and Google pages during the audit and do not rely on remembered numbers or limits. With no web access, state in the report that current store rules were **not checked**. This is not legal advice.
- **Large projects:** if you did not inspect everything, list the modules, directories or checks you skipped. Never imply full coverage.
- Reading code finds risks. It does not measure speed, and it is not a penetration test. Label unmeasured performance claims as likely, not proven.

## 4. Report, then wait

Report findings in this format, most severe first, one table per platform:

| Severity | Platform | file:line | Problem | Fix |
|---|---|---|---|---|
| High | Android | `app/src/main/java/com/example/Repo.kt:42` | Database query on the main thread | Move it to `Dispatchers.IO` |

- **Critical:** data loss, exposed secrets or user data, crash on a main path, near-certain store rejection.
- **High:** users will notice it: frequent crash or ANR risk, serious jank or waste, an accessibility blocker.
- **Medium:** real but limited impact.
- **Low:** cleanup and polish.

After the tables, state what was not checked, then **ask which findings to fix and wait**.

## 5. Fix

Fix only the approved findings. Then build the project if you can, and report what you verified and what you could not.
