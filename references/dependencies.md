# Dependencies

Libraries: vulnerable, outdated, deprecated, duplicated, unpinned, licensed. **Unused** libraries: use unused-code.md. Size cost: app-size.md. Secrets and app code: security.md. SDK declarations and manifests: store-compliance.md.

Severity: **Critical** a confirmed vulnerability the app reaches that exposes user data or runs code, or a version a store blocks; **High** other confirmed vulnerabilities in shipped code; **Medium** abandoned or deprecated libraries, dynamic versions, missing lockfile, licence that may conflict; **Low** old versions, test or build-only tidying.

### Rules (both platforms)
- Say "vulnerable", "outdated" or "deprecated" only after checking an official source **now**: the maintainer's release page or registry, https://osv.dev/, https://github.com/advisories. Cite the URL, the affected range and the declared or resolved version. An empty or script-only page is not a result (osv.dev list pages need script). Memory is not a source.
- No advisory does not mean safe: write "no known advisory in <source> for <version>". No resolved version: **not checked**. Newest means the newest stable release on the maintainer's page: ignore alpha, beta and rc, and do not trust `maven-metadata.xml` `<latest>` alone.
- Reading the public page of one package you already have a specific reason to report is a lookup. Checking the dependency list package by package (API, batch query or web pages), or giving it, a lockfile or an SBOM to a scanner or online checker, is **sending the list**: ask once first, saying which service and that only public package names and versions go. This covers version, staleness, deprecation and licence checks too; without consent, report what the project files show and mark the rest **not checked**. Leave out packages you cannot confirm are public; never send private coordinates or repository URLs.
- After consent, per package: `POST https://api.osv.dev/v1/query` with `{"package":{"name":"<group:artifact>","ecosystem":"Maven"},"version":"<v>"}`; SwiftPM: ecosystem `SwiftURL`, name `github.com/<owner>/<repo>` with no scheme and no `.git`, case-sensitive, spelled as on the repository page. `{}` also comes back for a wrong name. CocoaPods is not an OSV ecosystem: check https://github.com/advisories. https://google.github.io/osv.dev/post-v1-query/
- Scanners (OSV-Scanner, OWASP Dependency-Check) may be suggested, never installed. Check which lockfiles one reads before relying on it: https://google.github.io/osv-scanner/supported-languages-and-lockfiles/
- Fix: the smallest version that contains the fix. Read release notes for breaking changes, update one library at a time, build and test. Never update or regenerate a lockfile while auditing.
- "Audit all": check direct, shipped dependencies only (after the consent above), and list the rest as not checked.

## Android

Read `build.gradle(.kts)`, `settings.gradle(.kts)`, `gradle/libs.versions.toml`, `buildSrc`/convention plugins, `lint.xml`; include build plugins (`plugins {}`, buildscript `classpath`). Resolved versions (runs build scripts; needs the wrapper): `./gradlew :app:dependencies --configuration releaseRuntimeClasspath` (flavored: `<flavor>ReleaseRuntimeClasspath`); why one is there: `./gradlew :app:dependencyInsight --dependency <name> --configuration releaseRuntimeClasspath`.

- **Lint** (`:app:lintDebug`): `GradleDynamicVersion`, `GradleDependency`, `SimilarGradleDependency`, `GradleDeprecated`, `GradleCompatible`, `AndroidGradlePluginVersion`, `DuplicatePlatformClasses`, `RiskyLibrary`, `OutdatedLibrary`, `PlaySdkIndexNonCompliant`, `PlaySdkIndexVulnerability`, `PlaySdkIndexDeprecated`, `PlaySdkIndexGenericIssues`. `NewerVersionAvailable` contacts Maven Central with your coordinates: if build files or `lint.xml` enable it or set `checkAllWarnings`, do not run Lint without consent. Index data ships with the tool and can be old: confirm at https://play.google.com/sdks
- **Dynamic versions** (Medium): grep `(:|=[[:space:]]*["'])[0-9]+(\.[0-9]+)*\.?\+["']|:\+["']|(:|=[[:space:]]*["'])[\[(][0-9.]*,|latest\.(release|integration)|-SNAPSHOT` in Gradle files and the catalog. Fix: exact versions. Trap: the app's own `versionName`.
- **Pinning** (Medium only with dynamic versions or ranges): no `gradle.lockfile`. `gradle/verification-metadata.xml` adds checksum checks. https://docs.gradle.org/current/userguide/dependency_locking.html
- **Supply chain** (Medium): grep `([uU]rl|maven)[[:space:]]*(=|\()?[[:space:]]*(uri\()?[[:space:]]*["']http://|[aA]llowInsecureProtocol[[:space:]]*=?[[:space:]]*true|mavenLocal\(\)`. Fix: HTTPS; no `mavenLocal()` in release builds. Trap: `mavenLocal()` behind a local-development flag.
- **Deprecated** (Medium): grep `jcenter\(\)|com\.android\.support[.:]|kotlin[.-]android[.-]extensions|android\.enableJetifier[[:space:]]*=[[:space:]]*true`; confirm each on its official page. Trap: Jetifier still needed by an old transitive library.
- **Duplicates** (Low; Medium if behaviour differs): one artifact declared at two versions across modules, or two libraries for one job. Trap: Gradle resolves one version; a BOM sets versions that look missing.

## iOS

Read `Package.swift`, `Package.resolved` (also under `*.xcodeproj/project.xcworkspace/xcshareddata/swiftpm/`), XcodeGen `project.yml`, Tuist `Project.swift`, `project.pbxproj`, `Podfile`, `Podfile.lock`, `Cartfile.resolved`, and vendored `*.xcframework`/source folders; include build tool plugins. Do not run `pod install`, `pod update` or `swift package update`: they rewrite files.

- **Unpinned** (Medium): grep `\.branch\(|branch:[[:space:]]*["']?[A-Za-z0-9_]|kind = branch;` for packages; `^[[:space:]]*pod[[:space:]]+['"][^'"]+['"][[:space:]]*(#.*)?$|:git[[:space:]]*=>|:branch[[:space:]]*=>` in the Podfile. Trap: a revision requirement is pinned; a committed lockfile pins until the next update; a `:git` entry with `:tag` or `:commit` is pinned.
- **Lockfile** (Medium only with branches or version ranges, else Low): an app without a committed `Package.resolved` or `Podfile.lock`. Check `git ls-files`. Trap: libraries usually do not commit one.
- **Supply chain** (Medium): grep `binaryTarget\(|:http[[:space:]]*=>|http://` in package manifests and podspecs; a `binaryTarget(url:)` or CocoaPods `:http` download from a host that is not the maintainer's official one. Trap: official release hosts, and `checksum` present for the expected host.
- **Deprecated or abandoned** (Medium): archived repository or deprecation notice, checked on the project's page. CocoaPods trunk is read-only, so pods published only there get no new versions: check the project's current channel. https://blog.cocoapods.org/CocoaPods-Specs-Repo/
- **Vendored binaries** (Medium): frameworks or copied source with no recorded version or origin: cannot be checked; say so.
- **Duplicates** (Low): the same library through SwiftPM and CocoaPods, or two for one job. Trap: subspecs and products of one package.

## Licences (both platforms)
List the licence of each direct, shipped library from its repository or POM/podspec. Copyleft (GPL, AGPL, LGPL), non-commercial, or no licence: Medium, "may conflict", for the developer to decide. Missing attribution the licence requires: Low. Unread licence: not checked. This is not legal advice.
