# Stability

Crashes, ANRs/hangs, leaks. Start from field data if the developer can share it (stack traces beat grep). A crash on a main path is **Critical**; reachable crash, ANR or growing leak **High**; edge case **Medium**. Skip test-support modules (test utilities, fakes, fixtures).

## Android

Data: Play Console Android vitals, crash reporter, `adb logcat`, `ActivityManager.getHistoricalProcessExitReasons` (`ApplicationExitInfo`, API 30+: `REASON_CRASH`, `REASON_ANR`). Leaks: LeakCanary on `debugImplementation` (add only if approved).

- **Unsafe null and casts**: grep `!!`, ` as [A-Z]`, `lateinit` read before init, Java platform types from intents and APIs. Drop import and comment lines: pipe `grep -rnE` output through `grep -vE ':[0-9]+:[[:space:]]*(import |//|(/\*|\*[[:space:]])([^*]|\*+[^*/])*(\*+/[[:space:]]*)?$)'`, and skip hits in `@Preview` functions. Trap: `lateinit` on fields set by injection (`@Inject`) or by the framework before use; `!!` right after a guaranteeing check; `import x as Y` aliases; platform casts fixed by the API contract (`openConnection() as HttpURLConnection` for an http URL, `getSystemService(...) as X`).
- **Unchecked input**: `[0]`, `intent.extras` on external or server data; `.first()`, `toInt()`, `valueOf` only where they parse external data.
- **Swallowed errors** (High if data is lost): empty `catch`; `catch (e: Exception)` in suspend code that eats `CancellationException`.
- **Uncaught background errors**: I/O with no `try`/`catch` in `launch`, `Thread` or an executor crashes the app. Grep `launch[[:space:]]*(\(|\{)|[Tt]hread[[:space:]]*(\(|\{)|[Ee]xecutor[A-Za-z0-9_()]*\??\.(execute|submit)`.
- **ANR**: main-thread I/O, `runBlocking`, locks shared with background work, slow `BroadcastReceiver.onReceive`. See performance.
- **Lifecycle**: flows collected without `repeatOnLifecycle`/`collectAsStateWithLifecycle` (Medium); fragment transactions after state save; `requireContext()` in async callbacks; view binding kept after `onDestroyView`.
- **Leaks**: Lint `StaticFieldLeak`, `HandlerLeak`, `Recycle`; receivers, sensors, listeners and observers registered without unregistering. When Lint is unavailable, `grep -rnE` `register[A-Za-z]*\(|add[A-Za-z]*Listener|observeForever|postDelayed|INFINITE|rawQuery|obtainStyledAttributes|bindService|requestLocationUpdates|static[[:space:]][^(=]*(Context|Activity|View)[[:space:]]|var [A-Za-z0-9_]+:[[:space:]]*[A-Za-z]*(Context|Activity|View)\??([[:space:]]*=|[[:space:]]*$)` and find the matching release for each hit (unregister, unbind, remove, `removeCallbacks`, `close()`, `recycle()`); cancel infinite animators.
- **Database migration** (Critical): Room version bumped with neither a `Migration` nor an `AutoMigration` for the path crashes on upgrade; `fallbackToDestructiveMigration*` deletes data instead. Trap: a database that is only a cache.
- **Release-only crashes**: reflection or serialization without keep rules under R8 (read `proguard-rules.pro` and `src/*/keepRules/*.keep`). Mapping file not uploaded to the crash reporter (Medium).
- **New-OS restrictions**: background service or foreground service starts, exact alarms without the permission check, missing notification permission handling.

## iOS

Data: Xcode Organizer crashes and hangs, MetricKit (`MXCrashDiagnostic`), crash reporter. Scheme diagnostics: Address and Thread Sanitizer, Main Thread Checker; Memory Graph and Instruments Leaks.

- **Force operations**: grep `[])A-Za-z0-9_]!([^=]|$)` (force unwrap, `try!`, `as!`, implicitly unwrapped types) and `fatalError\(`. Drop import and comment lines: pipe `grep -rnE` output through `grep -vE ':[0-9]+:[[:space:]]*(import |//|(/\*|\*[[:space:]])([^*]|\*+[^*/])*(\*+/[[:space:]]*)?$)'`, and skip hits in `#Preview` blocks and `PreviewProvider` types. Trap: `!` inside strings and comments, `@IBOutlet`, bundled resources that must exist, a literal `URL(string: "...")!`. Force unwraps of a constant `UUID(uuidString:)` or of calendar arithmetic (`date(byAdding:`) are Low or not findings.
- **Unchecked input**: `[0]`, `URL(string:)!` with dynamic text, `Int` conversion and arithmetic on server data, duplicate keys in `Dictionary(uniqueKeysWithValues:)`.
- **Swallowed errors** (High if data is lost): `try?` or empty `catch` around saves.
- **Retain cycles**: escaping closures stored on `self` (or Combine `sink` stored in `cancellables`, `assign(to:on: self)`) without `[weak self]`; non-`weak` delegates; repeating `Timer`/`CADisplayLink` with `target: self` not invalidated on screen teardown (it retains `self`, so an `invalidate` in `deinit` never runs); block-based `NotificationCenter` observers not removed; `WKUserContentController` `add` without remove; `URLSession(delegate: self)` never invalidated; Objective-C blocks held by `self` that use `self` or an ivar without `__weak`. Trap: non-stored, one-shot closures do not leak.
- **Unreleased CF/CG objects**: `Create`/`Copy` results never released (Objective-C, C, or `Unmanaged` in Swift).
- **Never-ending tasks**: `Task { for await ... }` holding `self`. Fix: `.task` or cancel on teardown.
- **Continuations**: a `with*Continuation` path that never resumes (hang) or resumes twice (crash).
- **Threading**: UI or `@Published` updates off main; Core Data objects used outside their context's queue.
- **Hangs**: main-thread I/O, `.sync` onto the current queue (deadlock).
- **Store migration** (Critical): model changed with no migration, or recovery that deletes the store.
- **Unhandled states**: no `@unknown default` on non-frozen enums; missing `#available` checks.
