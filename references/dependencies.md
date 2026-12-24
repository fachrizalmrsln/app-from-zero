# Dependencies

Libraries: vulnerable, outdated, deprecated, duplicated, unpinned, licensed. **Unused** libraries: use unused-code.md. Size cost: app-size.md. Secrets and app code: security.md. SDK declarations and manifests: store-compliance.md.

Severity: **Critical** a confirmed vulnerability the app reaches that exposes user data or runs code, or a version a store blocks; **High** other confirmed vulnerabilities in shipped code; **Medium** abandoned or deprecated libraries, dynamic versions, missing lockfile, licence that may conflict; **Low** old versions, test or build-only tidying.

### Rules (both platforms)
- Say "vulnerable", "outdated" or "deprecated" only after checking an official source **now**: the maintainer's release page or registry, https://osv.dev/, https://github.com/advisories. Cite the URL, the affected range and the declared or resolved version. Otherwise: **not checked**. Memory is not a source.
- Querying a public package name is a lookup. Sending the dependency list, lockfile or SBOM to a service (scanner, online checker) needs the developer's consent. Never send private or internal coordinates or repository URLs.
- Scanners (OSV-Scanner, OWASP Dependency-Check) may be suggested, never installed. Check which lockfiles one reads before relying on it: https://google.github.io/osv-scanner/supported-languages-and-lockfiles/
- Fix: the smallest version that contains the fix. Read release notes for breaking changes, update one library at a time, build and test. Never update or regenerate a lockfile while auditing.
- "Audit all": check direct, shipped dependencies only, and list the rest as not checked.

## Android

Read `build.gradle(.kts)`, `settings.gradle(.kts)`, `gradle/libs.versions.toml`, `buildSrc`/convention plugins. Resolved versions (runs build scripts; needs the wrapper): `./gradlew :app:dependencies --configuration releaseRuntimeClasspath`; why one is there: `./gradlew :app:dependencyInsight --dependency <name> --configuration releaseRuntimeClasspath`.

- **Lint** (`:app:lintDebug`): `GradleDynamicVersion`, `GradleDependency`, `GradleDeprecated`, `GradleCompatible`, `AndroidGradlePluginVersion`, `DuplicatePlatformClasses`, `RiskyLibrary`, `OutdatedLibrary`, `PlaySdkIndexNonCompliant`. `NewerVersionAvailable` contacts Maven Central with your coordinates: consent first. Index data ships with the tool and can be old: confirm at https://play.google.com/sdks
- **Dynamic versions** (Medium): grep `(:|=[[:space:]]*["'])[0-9]+(\.[0-9]+)*\.?\+["']|:\+["']|latest\.(release|integration)|-SNAPSHOT` in Gradle files and the catalog. Fix: exact versions. Trap: the app's own `versionName`.
- **Pinning** (Medium): no `gradle.lockfile` matters mainly with dynamic versions or ranges; `gradle/verification-metadata.xml` adds checksum checks. https://docs.gradle.org/current/userguide/dependency_locking.html
- **Deprecated** (Medium): grep `jcenter\(\)|com\.android\.support[.:]|kotlin-android-extensions|android\.enableJetifier[[:space:]]*=[[:space:]]*true`; confirm each on its official page. Trap: Jetifier still needed by an old transitive library.
- **Duplicates** (Low; Medium if behaviour differs): one artifact declared at two versions across modules, or two libraries for one job. Trap: Gradle resolves one version; a BOM sets versions that look missing.

## iOS

Read `Package.swift`, `Package.resolved` (also under `*.xcodeproj/project.xcworkspace/xcshareddata/swiftpm/`), `Podfile`, `Podfile.lock`, `Cartfile.resolved`, and vendored `*.xcframework`/source folders. Do not run `pod install`, `pod update` or `swift package update`: they rewrite files.

- **Unpinned** (Medium): grep `\.branch\(|branch:[[:space:]]*"|\.revision\(|kind = (branch|revision);` for packages; `^[[:space:]]*pod[[:space:]]+['"][^'"]+['"][[:space:]]*(#.*)?$|:git[[:space:]]*=>|:branch[[:space:]]*=>` in the Podfile. Trap: a lockfile that is committed pins them until the next update; a `:git` entry with `:tag` or `:commit` is pinned.
- **Lockfile** (Medium): an app without a committed `Package.resolved` or `Podfile.lock`. Check `git ls-files`. Trap: libraries usually do not commit one.
- **Deprecated or abandoned** (Medium): archived repository or deprecation notice, checked on the project's page. CocoaPods trunk is read-only, so pods published only there get no new versions: check the project's current channel. https://blog.cocoapods.org/CocoaPods-Specs-Repo/
- **Vendored binaries** (Medium): frameworks or copied source with no recorded version or origin: cannot be checked; say so.
- **Duplicates** (Low): the same library through SwiftPM and CocoaPods, or two for one job. Trap: subspecs and products of one package.

## Licences (both platforms)
List the licence of each direct, shipped library from its repository or POM/podspec. Copyleft (GPL, AGPL, LGPL), non-commercial, or no licence: Medium, "may conflict", for the developer to decide. Missing attribution the licence requires: Low. Unread licence: not checked. This is not legal advice.
