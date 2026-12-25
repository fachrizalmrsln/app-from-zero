# Stage 2: Setup

## When

`APP_PLAN.md` is agreed and there is no project that builds yet.

## Steps

### 1. Check the tools

Run these yourself; report in one plain sentence what is missing. Commands are for macOS. Windows/Linux (Android only): use `where`/`which` and the SDK path, by default `%LOCALAPPDATA%\Android\Sdk` on Windows and `~/Android/Sdk` on Linux.

| For | Command | Good result |
|---|---|---|
| Both | `git --version` | a version |
| Android | `ls "/Applications/Android Studio.app"` (macOS) | found |
| Android | `echo "$ANDROID_HOME"; ls ~/Library/Android/sdk` (macOS default) | `platform-tools`, `platforms`, `emulator` |
| Android | `java -version`, or `"/Applications/Android Studio.app/Contents/jbr/Contents/Home/bin/java" -version` | a version that meets the Android Gradle plugin's requirement |
| iOS | `xcodebuild -version` | an Xcode version, not "requires Xcode" |
| iOS | `xcrun simctl list devices available` | at least one iPhone |

Check free disk space (`df -h .`): these tools need tens of gigabytes. State the size shown on the download page before downloading.

### 2. Install what is missing

- **Git (macOS):** running `git` without it shows an install dialog, or run `xcode-select --install`; the user clicks Install.
- **Android:** recommend Android Studio from https://developer.android.com/studio (it includes a JDK and installs the SDK on first launch).
- **Android without Studio:** you need a JDK (https://developer.android.com/build/jdks) and the Android CLI, downloaded first from https://developer.android.com/tools/agents/android-cli/download, then `android --no-metrics sdk install platform-tools emulator platforms/android-<api> build-tools/<version>`, with names taken from `android --no-metrics sdk list --all` (the older `sdkmanager` is deprecated). Before downloading, say the size shown (or that none is shown), and that the CLI sends usage data unless run with `--no-metrics` (use it). Get a clear yes for the download and the licences. The user accepts licences and types passwords.
- **iOS:** the user installs Xcode from the App Store, opens it once, accepts the licence. A missing simulator: Xcode > Settings > Components > Get. If `xcodebuild` still points at Command Line Tools, the user runs `sudo xcode-select -s /Applications/Xcode.app`.

### 3. The user creates the project

Send the list, one screen at a time. Labels change between versions: if one does not match, ask for a screenshot.

**Android without Studio** (you run it, after a yes, into an empty folder): `android --no-metrics create --name="<App name>" --application-id=com.<yourname>.<app> -o <new folder>` makes the empty Compose app.

**Android Studio**
1. Welcome screen: **New Project** (or File > New > New Project).
2. Phone and Tablet: **Empty Activity** (the Compose one). **Next**.
3. **Name**: the app name. **Package name**: `com.<yourname>.<app>`, lowercase. It cannot change after publishing.
4. **Save location**: the folder you name. On macOS avoid Desktop, Documents and Downloads.
5. **Language**: Kotlin if asked. **Minimum API level**: you recommend one. **Finish**, then wait for the download and sync to end.

**Xcode**
1. Welcome window: New Project pop-up > **Choose Template** (or File > New > Project > Choose Template), then **iOS** > **App** > **Next**. Older Xcode: New Project > iOS > App. Do not pick App straight from the pop-up: it can skip the options below.
2. **Product Name**: the app name. **Team**: the user's Apple Account, or leave empty for now.
3. **Organization Identifier**: `com.<yourname>`. Interface **SwiftUI**, language **Swift**. If offered, include tests; no storage template unless the plan needs it.
4. **Next**, choose the folder, **Create**.

For both: the user saves the new project inside the folder that holds `APP_PLAN.md`. Then move `APP_PLAN.md` into the new project folder (the one with the Gradle files or `.xcodeproj`) and tell the user its full path: "Open this folder next time, so we continue where we stopped."

### 4. Git and secrets

`git init` if there is no repository. If `git config user.name` or `user.email` is empty, ask the user for them, say they are stored in the history, and set them for this repository only (no `--global`). Before the first commit, make `.gitignore` cover:

- Android: `local.properties`, `.gradle/`, `build/`, `*.jks`, `*.keystore`, `keystore.properties`
- iOS: `xcuserdata/`, `DerivedData/`, `build/`, `*.p8`, `*.p12`, `*.mobileprovision`, `Secrets.xcconfig`
- Both: `.env*`, `.DS_Store`, `*.pem`, `*.key`, `*service-account*.json`

Xcode may already have committed. `git ls-files -ci --exclude-standard` lists tracked files that should be ignored: untrack them with `git rm -r --cached <path>` (the files stay on disk). Check `git status --short` for secrets before this and every later commit. Do not push. Tell the user: "The history is only on this computer. A private online copy protects it; you decide."

### 5. Run the empty app

Use the commands in `guides/build.md`. Then tell the user: "Before release we create a key that proves updates come from you (on Android, the upload key). Losing it can delay or block updates, so we will back it up."

## When the machine cannot build

| Problem | Do |
|---|---|
| iOS wanted, no Mac | Say so now. Options: borrow or rent a Mac, or do Android first. |
| Emulator too slow or will not start | Use a real Android phone (`guides/build.md`). |
| Not enough disk, old OS, blocked installs | Name the exact blocker and error; offer the other platform or another computer. |

If you continue writing code anyway, a feature that built but was not run is `built-not-seen`. One that never compiled stays `building`: say "written, not built". Never say done.

## Done when

The empty app builds and is seen running on a simulator, emulator or phone, and the first commit exists. Set Stage to 3.
