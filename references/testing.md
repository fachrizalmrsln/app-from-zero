# Testing

Missing and unreliable tests on risky paths, plus writing tests. Coverage percentage is not a finding; an untested risky path is. A defect that another topic covers keeps its own row.

First map the tests. Android: `src/test*`, `src/androidTest*` per module and variant, `testImplementation`/`androidTestImplementation`. iOS: unit and UI test targets in `project.pbxproj`, `testTarget` in `Package.swift`, XcodeGen/Tuist targets, `*.xctestplan`, scheme files.

### Running (both platforms)
Run only if it does not modify the project. Read build scripts and tests first. To undo, revert only your own edit; never `git checkout`, `restore` or `stash`. Do not generate an XcodeGen or Tuist project without asking. Do not run: snapshot tests in record mode (some libraries also record a missing snapshot into the sources), tests that call production services, or anything that writes into source folders. Check `git status` before and after. No wrapper, Xcode, device or simulator: **not checked**. "Audit all" reads tests and does not run them unless asked. Green tests do not prove the path is covered.

### Checks (both platforms)
- **Risky path untested**: **High** for money, purchases and schema migrations; **Medium** for auth and session, persistence, parsing of server or user data. Find the code, then grep the test folders for its type and function names; a hit counts only if an enabled test asserts on the result. Template tests (`ExampleUnitTest`, empty `testExample`) count as no test. Cite the production `file:line`. Trap: covered indirectly, in another module or repository; say "no test found".
- **Asserts nothing** (Medium; High if it is the only test of a risky path): list files with `grep -rLiE 'assert|expect|verify|should|#require|xctfail|fail\(|check\('` over the test folders, then read tests in the other files too. Trap: helpers that assert, snapshot calls, "does not crash" tests that say so, shared fixtures with no tests.
- **Flaky** (Medium): real clock, random values, order dependence, shared mutable state or singletons not reset, `GlobalScope`, unawaited async work. Trap: injected clocks and fixed seeds.
- **Real network** (Medium; High if it hits production or changes data): unit tests calling live hosts; grep `https?://` in test folders. Trap: `localhost`, fake transports (MockWebServer, `URLProtocol` stubs), URLs that are only parsed.

## Android

- **Disabled** (Medium on a risky path, else Low): grep `@Ignore|@Disabled|assumeTrue\(("[^"]*",[[:space:]]*)?false`; also `enabled = false` on `Test` tasks and excluded sources in Gradle files. Trap: conditional assumptions for API levels or devices.
- **Sleeps** (Medium): grep `Thread\.sleep|SystemClock\.sleep|TimeUnit\.[A-Z]+\.sleep|(^|[^A-Za-z0-9_.])delay\(`. Fix: `runTest` virtual time, Compose `waitUntil`/`mainClock`, Espresso `IdlingResource`. Trap: `delay` inside `runTest` on a test dispatcher is virtual.
- **Test setup** (Medium): test files with no matching test dependency or `testInstrumentationRunner`, so they never run; JUnit 5 annotations without `useJUnitPlatform()` (or a JUnit 5 Android plugin). A missing JUnit 5 dependency that stops the test set compiling is **High**.
- **Room migrations** (High): database `version` above 1 with migrations and no `MigrationTestHelper` test. Trap: a database that is only a cache.
- Run: `./gradlew :app:testDebugUnitTest` (flavors: `test<Variant>UnitTest`); reports go to `build/`. `connected<Variant>AndroidTest` installs on and may remove the app and its data from the device: ask first, use an emulator. https://developer.android.com/studio/test/command-line

## iOS

- **Disabled** (Medium on a risky path, else Low): grep `XCTSkip|XCTExpectFailure|withKnownIssue|@(Test|Suite)\(.*\.(disabled|enabled)([^A-Za-z0-9_]|$)`; also skipped tests in `*.xctestplan` and `*.xcscheme`, and methods renamed so they no longer start with `test`. Trap: conditional skips for OS or hardware.
- **Sleeps** (Medium): grep `Thread\.sleep|sleepForTimeInterval|Task\.sleep|(^|[^A-Za-z0-9_.])u?sleep\(|asyncAfter\(`. Fix: `await` the work, expectations or `confirmation`, an injected clock. Trap: a sleep inside a fake that simulates slowness with a controlled clock.
- **Test setup** (Medium): test files in no test target (list them), or a target missing from the scheme or test plan, so they never run. Trap: folder-synchronized groups add files without listing them.
- **Parallel Swift Testing** (Medium): tests sharing global state; Swift Testing runs tests in parallel by default, and `.serialized` only orders tests inside one suite or parameterized test. https://developer.apple.com/documentation/testing/parallelization
- Run: `xcodebuild test -scheme <s> -destination <simulator> -derivedDataPath /tmp/dd -onlyUsePackageVersionsFromResolvedFile`, after the Run Script and scheme pre-action scripts are read. https://developer.apple.com/documentation/xcode/running-tests-and-interpreting-results

## Writing tests (when the developer asks, or while building a feature)

Follow the project's framework, naming, fakes and folders. Start with the riskiest untested behaviour: normal case, boundaries, failure. Assert outcomes, not implementation calls. No network, real clock or sleeps; in-memory or temporary storage. Run the new test and check that it fails when the behaviour is broken (then undo only your own edit). The break must fail on an assertion, not a compile error or crash; otherwise say not verified. If the test target already fails to compile, report it and ask.

- The platform's and first-party test libraries and the platform test target need no question. A third-party library or framework, or a testability change in existing production code: ask first.
- A test that exposes a bug: report it; do not change the code or weaken the assertion to pass.
- Android: JUnit with `runTest` for logic; Compose `createComposeRule` for composables (https://developer.android.com/develop/ui/compose/testing); Espresso for Views (https://developer.android.com/training/testing/espresso).
- iOS: XCTest if the project's tests use it; Swift Testing (`@Test`, `#expect`) only if the project already uses it or has no tests and the toolchain supports it. UI tests drive XCUIAutomation; performance tests use XCTest `measure`. https://developer.apple.com/documentation/xctest
