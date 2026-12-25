# Unused code, resources and dependencies

Severity: **Medium** for unused dependencies, permissions and large assets; **Low** for code and small resources. A tool hit is a candidate: grep the name (code, XML, plists, scripts) before reporting. Delete in small groups and build after each.

## Android

### Run
- `./gradlew :app:lintDebug` (writes reports under `build/`). A baseline or `disable` can hide findings.
- Dependency Analysis Gradle Plugin, only if already applied or approved: `./gradlew buildHealth`.

### Checks
- **Resources**: Lint `UnusedResources`; `UnusedIds` is disabled by default (run it by name in Android Studio's Run Inspection by Name; enabling it in `lint {}` is a build change). Also `drawable/`, `raw/`, `assets/`, `font/` by size. Trap: `getIdentifier`, `R.*` reflection, `tools:keep`, other flavors and build types, assets opened by string.
- **Code**: unreferenced classes and functions (IDE "Unused declaration", compiler `never used` warnings for private symbols). Without a build, list declared names and `grep -rnw '<name>'`: a name found only at its declaration is possibly unused. Trap: manifest components, custom views named in XML, navigation graphs, `@Keep`, keep rules, Hilt/Dagger, serialization models, `WorkManager` class names, data binding.
- **Dependencies**: declared but no import matches. Trap: `runtimeOnly`, annotation processors/KSP, BOMs, content providers that self-initialize, resource-only and transitive-API artifacts.
- **Version catalog**: entries in `gradle/libs.versions.toml` with no `libs.` reference. Trap: convention plugins read them by string.
- **Permissions**: declared in the manifest with no matching API use. Trap: a library may need it.
- **Dead branches**: Lint `ObsoleteSdkInt` (version checks below `minSdk`), feature flags stuck at one value, commented-out blocks, modules no other module depends on.

Fix: delete. For resources in a shipped app, `isShrinkResources` (see app-size) removes them from the artifact but leaves the source.

## iOS

### Run
- `periphery scan` if installed (Periphery is third-party: ask first). It builds the project. For libraries use `--retain-public`; for mixed Swift/Objective-C use `--retain-objc-accessible`. https://github.com/peripheryapp/periphery
- `xcodebuild` and Periphery run the project's script phases and may rewrite `Package.resolved`. Read the Run Script phases first; skip the build if they modify sources. Then `xcodebuild clean build -derivedDataPath /tmp/dd -onlyUsePackageVersionsFromResolvedFile ...` and check `git status` is unchanged.
- Build output: `never used`, `never read`, `will never be executed`. `xcodebuild analyze` (same flags) for Objective-C dead stores.

### Checks
- **Swift / ObjC code**: unreferenced types, methods, properties, protocols with one unused conformance. Without a build, `grep -rnw '<name>'`: found only at its declaration means possibly unused. Trap: Storyboard/XIB `customClass`, `@IBAction`/`@IBOutlet`, `#selector`, `NSClassFromString`, `Codable` properties, protocol witnesses, `#Preview`, test-only use, other targets and extensions.
- **Assets**: names in `*.xcassets` with no reference as `"Name"` or a generated symbol (`.name`; see `GeneratedAssetSymbols.swift` in DerivedData for the exact symbols). Trap: interpolated names, storyboard/plist references, `AppIcon`, `AccentColor`, launch screen.
- **Loose files**: in Copy Bundle Resources but never loaded; files on disk in no target.
- **Dependencies**: package/pod products linked but never `import`ed. Trap: ObjC categories (`-ObjC`), macros, plugins, resource-only packages, re-exports.
- **Permissions**: usage strings and entitlements/background modes with no matching API use: report as **possibly unused**. An SDK or framework may need them; removing one can crash the app or fail review.
- **Dead branches**: `#available` below the deployment target, `#if` flags no configuration defines.
