# Stage 2: Setup

## When

`APP_PLAN.md` is agreed and there is no project that builds yet.

## Steps

### 1. Check the tools

Run these yourself; report in one plain sentence what is missing. In this whole stage, for Android, run one shell command per call (no `;`, `&&` or pipes), so the user can read and approve each one (checks after a build too: read a build or lint report with your file tool); a multi-file change (the app ID rename below) is the exception: say first what it will do. Change single files (`.gitignore`, `APP_PLAN.md`) with your editing tool, not the shell. Do not prefix commands with `cd <folder> &&`: run from the project folder, or use `git -C <folder>` and `<folder>/gradlew -p <folder>`. Looking at several files is several calls. Explain each tool the first time you name it (`references/glossary.md`). Commands are for macOS. Windows/Linux (Android only): use `where`/`which` and the SDK path, by default `%LOCALAPPDATA%\Android\Sdk` on Windows and `~/Android/Sdk` on Linux.

| For | Command | Good result |
|---|---|---|
| Both | `git --version` | a version |
| Android | `ls "/Applications/Android Studio.app"` (macOS) | found |
| Android | `command -v android` (Windows: `where android`) | a path: the Android CLI |
| Android | `echo "$ANDROID_HOME"` | a path, or empty (then the default below) |
| Android | `ls ~/Library/Android/sdk` (macOS default) | `platform-tools`, `platforms`, `emulator` |
| Android | `~/Library/Android/sdk/emulator/emulator -list-avds` | at least one name; none: no emulator yet |
| Android | `java -version`, or `"/Applications/Android Studio.app/Contents/jbr/Contents/Home/bin/java" -version` | JDK 17 or newer; if the first build complains, use the one inside Android Studio |
| iOS | `xcodebuild -version` | an Xcode version, not "requires Xcode" |
| iOS | `xcrun simctl list devices available` | at least one iPhone |

Check free disk space (`df -h .`): these tools need tens of gigabytes. State the size shown on the download page before downloading.

### 2. Install what is missing

- **Git (macOS):** running `git` without it shows an install dialog, or run `xcode-select --install`; the user clicks Install.
- **Android:** recommend Android Studio from https://developer.android.com/studio (it includes a JDK and installs the SDK on first launch).
- **Android CLI:** the main way to create the project (step 3), with or without Studio. If it is missing, offer to download it from https://developer.android.com/tools/agents/android-cli/download: say the size shown (or that none is shown) and get a yes.
- **Android without Studio:** you need a JDK (https://developer.android.com/build/jdks) and the Android CLI, downloaded first from https://developer.android.com/tools/agents/android-cli/download, then `android --no-metrics sdk install platform-tools emulator platforms/android-<api> build-tools/<version>`, with names taken from `android --no-metrics sdk list --all` (the older `sdkmanager` is deprecated). Before downloading, say the size shown (or that none is shown), and that the CLI sends usage data unless run with `--no-metrics` (use it). Get a clear yes for the download and the licences. The user accepts licences and types passwords.
- **iOS:** the user installs Xcode from the App Store, opens it once, accepts the licence. A missing simulator: Xcode > Settings > Components > Get. If `xcodebuild` still points at Command Line Tools, the user runs `sudo xcode-select -s /Applications/Xcode.app`.

### 3. Create the project

Android: you create it with the CLI; do not send the user to the Android Studio wizard. iOS: the user creates it in Xcode.

For the Studio and Xcode lists, send one screen at a time. Labels change between versions: if one does not match, ask for a screenshot.

**Android with the CLI** (you run it): first run `android create -h` and read which options your version has. Then `android --no-metrics create --name="<App name>" -o <folder>` makes the empty Compose app (https://developer.android.com/tools/agents/android-cli/commands/create); add `--application-id=com.<yourname>.<app> --namespace=com.<yourname>.<app>` only if the help lists them. Keep the template's minimum API level.

- The app ID: explain it (`references/glossary.md`), propose `com.<yourname>.<app>` and ask the user to agree or give their own, since it cannot change after publishing. Ask what to use for `<yourname>`; do not take a name from the computer without asking.
- Create the project in the folder that holds `APP_PLAN.md`, so the plan sits at the project root. The CLI refuses a folder that is not empty: move `APP_PLAN.md` to the parent folder as `<folder>-APP_PLAN.md` (check that no such file is there), create, then move it back.
- Order of questions: ask the name part and state the full ID (they chose it, so no second yes); then give the download notice below and ask one yes for the download.

- Before running it, say in plain words that making and first building the project downloads tools from Google, roughly 2 GB (an estimate; much less when they were downloaded before). Do not name the tools. Get a yes.
- If your version has no `--application-id` or `--namespace`, create without them, then before the first commit replace `com.example.<name>` with `com.<yourname>.<app>` in `namespace`, `applicationId`, the source folders and the `package` and `import` lines. Tell the user only that you are replacing the placeholder ID everywhere it appears.
- Either way, `grep -rn 'com\.example' <new folder> --exclude-dir=build` must print nothing.
- Read the whole output of `create`. Tell the user each warning in one plain sentence and whether it matters (a package that was not found, a newer CLI version); do not pass over it silently. Warnings from building the untouched template get one sentence in total ("these come from the template, nothing to do now").
- Record the app ID under Decisions in `APP_PLAN.md` before the first commit.

**Android Studio** (only if the CLI cannot be used: the user says no to it, or it fails)
1. Welcome screen: **New Project** (or File > New > New Project).
2. Phone and Tablet: **Empty Activity** (the Compose one). **Next**.
3. **Name**: the app name. **Package name**: `com.<yourname>.<app>`, lowercase. It cannot change after publishing.
4. **Save location**: the folder you name. On macOS avoid Desktop, Documents and Downloads.
5. **Language**: Kotlin if asked. **Minimum API level**: keep the template default. **Finish**, then wait for the download and sync to end.

**Xcode**
1. Welcome window: New Project pop-up > **Choose Template** (or File > New > Project > Choose Template), then **iOS** > **App** > **Next**. Older Xcode: New Project > iOS > App. Do not pick App straight from the pop-up: it can skip the options below.
2. **Product Name**: the app name. **Team**: the user's Apple Account, or leave empty for now.
3. **Organization Identifier**: `com.<yourname>`. Check the **Bundle Identifier** shown below it: it cannot change after the first upload. Interface **SwiftUI**, language **Swift**. If offered, include tests; no storage template unless the plan needs it.
4. **Next**, choose the folder, **Create**.

Xcode and the Studio wizard make their own folder: put it inside the folder that holds `APP_PLAN.md`, then move `APP_PLAN.md` into the new project folder (the one with the Gradle files or `.xcodeproj`). In every case tell the user the full path of the project folder: "Open this folder next time, so we continue where we stopped."

Second platform later ("Android first, iOS later" or the reverse): create it in an `ios/` or `android/` folder inside that folder, with the same `APP_PLAN.md` and Git history.

### 4. Git and secrets

`git init` if there is no repository. If `git config user.name` or `user.email` is empty, ask the user for them, say they are stored in the history, and set them for this repository only (no `--global`). If they are already set on the computer, tell the user which name and email will be recorded and ask whether that is theirs. Build first (`./gradlew assembleDebug testDebugUnitTest lintDebug`, or the `xcodebuild` line in `guides/build.md`). Before the first commit, make `.gitignore` cover (its own step, not part of the rename):

- Android: `local.properties`, `.gradle/`, `build/`, `*.jks`, `*.keystore`, `keystore.properties`
- iOS: `xcuserdata/`, `DerivedData/`, `build/`, `*.p8`, `*.p12`, `*.mobileprovision`, `Secrets.xcconfig`
- Both: `.env*`, `.DS_Store`, `*.pem`, `*.key`, `*service-account*.json`

Xcode may already have committed. `git ls-files -ci --exclude-standard` lists tracked files that should be ignored: untrack them with `git rm -r --cached <path>` (the files stay on disk). Commit only code that builds; this applies to every commit. `git add` and `git commit` are two separate calls. Check `git status --short` for secrets before this and every later commit. Do not push. Tell the user: "The history is only on this computer. A private online copy protects it; you decide."

### 5. Run the empty app

Ask where to run it, as one question: on the emulator or simulator (explain it: `references/glossary.md`), or on their own phone. Recommend the emulator or simulator for this first run when the list in step 1 named one, since it needs nothing from the user. Use the commands in `guides/build.md`. Then tell the user: "Before release we create a key that proves updates come from you (on Android, the upload key). Losing it can delay or block updates, so we will back it up."

## When the machine cannot build

| Problem | Do |
|---|---|
| iOS wanted, Xcode not installed | Ask to install it, saying the size shown in the App Store. While waiting, keep Stage 2 and write Swift files only in `<App>/Sources`; never hand-make a `.xcodeproj` or use a third-party generator. Say "written, not built". `swiftc` on some files, or with `-parse`, is not an app build: say which files compiled. No commit until the app builds. |
| iOS wanted, no Mac | Say so now. Options: borrow or rent a Mac, or do Android first. |
| Emulator too slow or will not start | Use a real Android phone (`guides/build.md`). |
| Not enough disk, old OS, blocked installs | Name the exact blocker and error; offer the other platform or another computer. |

If you continue writing code anyway, a feature that built but was not run is `built-not-seen`. One that never compiled stays `building`: say "written, not built". Never say done.

## Done when

The empty app builds and is seen running on a simulator, emulator or phone, and the first commit exists. Set Stage to 3.

Built but not seen: commit, keep Stage 2 and note it under Waiting on the user. Features may still be built meanwhile; they stay `built-not-seen`.
