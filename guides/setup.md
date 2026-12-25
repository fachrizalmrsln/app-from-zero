# Stage 2: Setup

## When

`APP_PLAN.md` is agreed and there is no project that builds yet.

## Steps

### 1. Check the tools

Run these yourself; report in one plain sentence what is missing.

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

- **Android:** recommend Android Studio from https://developer.android.com/studio (it includes a JDK and installs the SDK on first launch). Without it, you may install a JDK and the command-line tools after a clear yes: https://developer.android.com/build/jdks and https://developer.android.com/tools/agents/android-cli (`android sdk install`; the older `sdkmanager` is deprecated). The user accepts licences and types passwords.
- **iOS:** the user installs Xcode from the App Store, opens it once, accepts the licence. A missing simulator: Xcode > Settings > Components > Get. If `xcodebuild` still points at Command Line Tools, the user runs `sudo xcode-select -s /Applications/Xcode.app`.

### 3. The user creates the project

Send the list, one screen at a time. Labels change between versions: if one does not match, ask for a screenshot.

**Android Studio**
1. Welcome screen: **New Project** (or File > New > New Project).
2. Phone and Tablet: **Empty Activity** (the Compose one). **Next**.
3. **Name**: the app name. **Package name**: `com.<yourname>.<app>`, lowercase. It cannot change after publishing.
4. **Save location**: the folder you name. On macOS avoid Desktop, Documents and Downloads.
5. **Language**: Kotlin if asked. **Minimum API level**: you recommend one. **Finish**, then wait for the download and sync to end.

**Xcode**
1. Welcome window: New Project > **App** (or File > New > Project > iOS > App).
2. **Product Name**: the app name. **Team**: the user's Apple Account, or leave empty for now.
3. **Organization Identifier**: `com.<yourname>`. Interface **SwiftUI**, language **Swift**. If offered, include tests; no storage template unless the plan needs it.
4. **Next**, choose the folder, **Create**.

Move `APP_PLAN.md` into the project root if it is elsewhere.

### 4. Git and secrets

`git init` if there is no repository. Before the first commit, make `.gitignore` cover:

- Android: `local.properties`, `.gradle/`, `build/`, `*.jks`, `*.keystore`, `keystore.properties`
- iOS: `xcuserdata/`, `DerivedData/`, `build/`, `*.p8`, `*.p12`, `*.mobileprovision`, `Secrets.xcconfig`
- Both: `.env*`, `.DS_Store`

Check `git status --short` for secrets, then commit. Do not push. Tell the user: "The history is only on this computer. A private online copy protects it; you decide."

### 5. Run the empty app

Use the commands in `guides/build.md`. Then tell the user: "Later we create a signing key, the thing that proves updates come from you. Losing it can block updates, so we will back it up."

## When the machine cannot build

| Problem | Do |
|---|---|
| iOS wanted, no Mac | Say so now. Options: borrow or rent a Mac, or do Android first. |
| Emulator too slow or will not start | Use a real Android phone (`guides/build.md`). |
| Not enough disk, old OS, blocked installs | Name the exact blocker and error; offer the other platform or another computer. |

If you continue writing code anyway, mark features `built-not-seen`, or "not built" if it never compiled. Never say done.

## Done when

The empty app builds and is seen running on a simulator, emulator or phone, and the first commit exists. Set Stage to 3.
