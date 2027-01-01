# Stage 3: Build

## When

The empty app runs, or builds but is not yet seen (Stage stays 2; features stay `built-not-seen`), and `APP_PLAN.md` has features not yet `done`.

## Steps

One feature at a time, in plan order.

1. Set Current feature and status `building`. (No `APP_PLAN.md`, an existing app: skip all plan updates in this guide.)
2. Load `guides/design-android.md` or `guides/design-ios.md`, and `guides/look-and-feel.md`. New app, first feature: agree on the look first (its section 1). Sketch the screens as simple text, including the empty, loading, error and offline states that can actually happen, and name the one thing the eye lands on. Get a yes. For the first feature, show the look on the real main screen before building the rest (its section 2).
   - Only in a project you created in setup, before its first feature: delete the template's sample screen and sample tests. Never in an existing app.
3. Load the topic files that match, before writing code:

| The feature has | Read in `references/` |
|---|---|
| Any screen or text | `accessibility.md`, `localization.md` |
| Structure, first real feature | `architecture.md` |
| Saved personal data, login, secrets, permissions (camera, location, notifications) | `security.md`, `store-compliance.md` |
| Internet calls, sync, images from the web | `network.md`, `security.md` |
| Payments, ads, user-posted content, accounts | `store-compliance.md`, `security.md` |
| Long lists, many images, startup or background work | `performance.md`, `stability.md` |
| Animation or transitions | `animation.md` |
| Logic that can be wrong (money, dates, rules) | `testing.md` |
| A library that is not platform or first party (ask first) | `dependencies.md` |

While building, apply what these files say to the code you write. Do not run an audit or show the user the rules.

4. Write the smallest set of behaviour that works, finished to the quality bar and flow rules of `guides/look-and-feel.md`: small in scope, not rough in finish. Add tests for risky logic. When saved data changes shape, migrate it; never wipe it. No secret keys in the app.
5. Build and test. Report how many of this app's tests ran (not template samples); zero tests is not "tests pass".
6. If the build succeeded, install and run it where the plan says (their phone or the emulator). Look at every new or changed screen yourself first (`guides/look-and-feel.md`, section 5), then show the user. Tell them where to look ("a window with a phone in it has opened on your computer"), what to tap and what should happen.
7. When they confirm: status `done`. A feature that fires later (notification, alarm, background work) is `done` only after the user saw it fire on a real device with the app closed; until then `built-not-seen`.
8. Update Data collected and Decisions, check `git status --short` for secrets and commit (only code that builds, seen or not). Then the next feature.

If something breaks and is not quickly fixed, offer to return to the last working commit. Say what will be lost and get a yes first; `git stash -u` keeps it.

## Commands

Run from the project root. Replace `<...>` with names read from the project. Run install and launch only after the build succeeds.

Windows/Linux (Android only): on Windows use `gradlew.bat`, `%LOCALAPPDATA%\Android\Sdk`, `adb.exe` and `emulator.exe`; on Linux the SDK is usually `~/Android/Sdk`.

**Android** (one command per call, no `;`, `&&` or pipes, so the user can read and approve each one; if Java is missing, set `JAVA_HOME` to the JDK found in setup):

```sh
./gradlew assembleDebug testDebugUnitTest lintDebug
~/Library/Android/sdk/emulator/emulator -list-avds
~/Library/Android/sdk/emulator/emulator -avd <avd>      # run in background
~/Library/Android/sdk/platform-tools/adb wait-for-device
~/Library/Android/sdk/platform-tools/adb shell getprop sys.boot_completed   # repeat until it prints 1
~/Library/Android/sdk/platform-tools/adb devices   # read before installing
./gradlew installDebug                             # installs on every connected device
~/Library/Android/sdk/platform-tools/adb shell am start -n <applicationId>/<full.activity.ClassName>
~/Library/Android/sdk/platform-tools/adb exec-out screencap -p > screen.png
```

Install on a real phone only after the user says it is theirs and agrees: ask it as one question ("May I install the app on the phone you connected? Say yes only if it is yours."). If `adb devices` shows one without that yes, use `adb -e install <apk path>` (emulator only) instead of `installDebug`. A store-installed copy on the phone: `guides/maintain.md`, step 3; never uninstall without a yes.

No emulator listed: the user opens Android Studio > View > Tool Windows > Device Manager and creates one. Without Studio: `android --no-metrics emulator create`, then `android --no-metrics emulator start <device>`.

With a phone and an emulator both connected, add `-e` (emulator) to the `adb wait-for-device`, `shell` and `exec-out` commands.

**iOS:**

```sh
xcodebuild -list
xcrun simctl list devices available
xcodebuild -scheme <scheme> -destination 'platform=iOS Simulator,name=<device>' -derivedDataPath build test
xcrun simctl boot "<device>"
open -a "Device Hub"     # Xcode 27+; older: open -a Simulator
xcrun simctl install booted build/Build/Products/Debug-iphonesimulator/<App>.app
xcrun simctl launch booted <bundle id>
xcrun simctl io booted screenshot screen.png
```

With no test target, use `build` instead of `test`. `boot` alone shows no window: if none opens, the user presses Run in Xcode. Your screenshot does not count as the user seeing the app. Delete `screen.png` afterwards; do not commit it.

## Real phone

Ask for this before the first release, and earlier for camera, location or notifications.

**Android** (menu names differ by maker):
1. Settings > About phone: tap **Build number** seven times.
2. Settings > Developer options: turn on **USB debugging**.
3. Connect by cable; on the phone accept the "allow debugging" prompt.
4. `~/Library/Android/sdk/platform-tools/adb devices` shows it; then `./gradlew installDebug` (with an emulator also running, use `adb -d install <apk path>`), or Run in Android Studio.

**iPhone:**
1. Connect the phone, accept the trust prompt, and pick it as the run destination in Xcode (pair it if Xcode asks).
2. Phone: Settings > Privacy & Security > **Developer Mode** on, restart, confirm.
3. Xcode: the user signs in under Settings > Apple Accounts, then in the target's **Signing & Capabilities** turns on automatic signing and picks their team.
4. Press Run. If the phone reports an untrusted developer, usually Settings > General > VPN & Device Management > Trust.

With a free Apple Account the install stops opening after 7 days and must be redone from Xcode; say so plainly, and that it must not be relied on for medicine, alarms or safety. Publishing needs the paid program. https://developer.apple.com/help/account/basics/about-your-developer-account/

## Done when

For each feature: it builds, its tests pass, and the user has seen it run (fires-later features: seen firing on a real device, app closed). If you could not run it, say "built, not seen", set `built-not-seen`, and tell the user how to see it. If it did not build, say so with the error and keep `building`. When all first-release features are `done`, set Stage to 4.
