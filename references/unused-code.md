# Unused code, resources and dependencies

Severity: **Medium** for unused dependencies, permissions and large assets; **Low** for code and small resources. A tool hit is a candidate: grep the name (code, XML, plists, scripts) before reporting. Delete in small groups and build after each.

## Android

### Run
- `./gradlew :app:lintDebug` (writes reports under `build/`). If `lint.baseline` points to a missing file, running lint creates it: check first. A baseline or `disable` can hide findings.
- Dependency Analysis Gradle Plugin, only if already applied or approved: `./gradlew buildHealth`.

### Checks
- **Resources**: Lint `UnusedResources`, `UnusedIds`. Also `drawable/`, `raw/`, `assets/`, `font/` by size. Trap: `getIdentifier`, `R.*` reflection, `tools:keep`, other flavors and build types, assets opened by string.
- **Code**: unreferenced classes and functions (IDE "Unused declaration", compiler `never used` warnings for private symbols). Trap: manifest components, custom views named in XML, navigation graphs, `@Keep`, keep rules, Hilt/Dagger, serialization models, `WorkManager` class names, data binding.
- **Dependencies**: declared but no import matches. Trap: `runtimeOnly`, annotation processors/KSP, BOMs, content providers that self-initialize, resource-only and transitive-API artifacts.
- **Version catalog**: entries in `gradle/libs.versions.toml` with no `libs.` reference. Trap: convention plugins read them by string.
- **Permissions**: declared in the manifest with no matching API use. Trap: a library may need it.
- **Dead branches**: Lint `ObsoleteSdkInt` (version checks below `minSdk`), feature flags stuck at one value, commented-out blocks, modules no other module depends on.

Fix: delete. For resources in a shipped app, `isShrinkResources` (see app-size) removes them from the artifact but leaves the source.

## iOS

### Run
- `periphery scan` if installed (Periphery is third-party: ask first). It builds the project. For libraries use `--retain-public`; for mixed Swift/Objective-C use `--retain-objc-accessible`. https://github.com/peripheryapp/periphery
- `xcodebuild build` output: `never used`, `never read`, `will never be executed`. `xcodebuild analyze` for Objective-C dead stores.

### Checks
- **Swift / ObjC code**: unreferenced types, methods, properties, protocols with one unused conformance. Trap: Storyboard/XIB `customClass`, `@IBAction`/`@IBOutlet`, `#selector`, `NSClassFromString`, `Codable` properties, protocol witnesses, `#Preview`, test-only use, other targets and extensions.
- **Assets**: names in `*.xcassets` with no reference as `"Name"` or generated symbol (`.name`, `.nameResource`). Trap: interpolated names, storyboard/plist references, `AppIcon`, `AccentColor`, launch screen.
- **Loose files**: in Copy Bundle Resources but never loaded; files on disk in no target.
- **Dependencies**: package/pod products linked but never `import`ed. Trap: ObjC categories (`-ObjC`), macros, plugins, resource-only packages, re-exports.
- **Permissions**: usage strings and entitlements/background modes with no matching API use.
- **Dead branches**: `#available` below the deployment target, `#if` flags no configuration defines.
