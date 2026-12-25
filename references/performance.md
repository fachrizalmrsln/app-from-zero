# Performance

Startup, rendering, memory, battery. Measure on a release build and a physical low-end device; without numbers, call findings "likely". Never quote a speed-up you did not measure.

## Android

### Measure
- Startup: `adb shell am start -S -W <pkg>/<activity>`; add `reportFullyDrawn()` for time to full display.
- Macrobenchmark or a Perfetto trace for jank; Play Console Android vitals for field data.
- Compose: `composeCompiler { reportsDestination = ...; metricsDestination = ... }` on a release build (a build-file change: needs approval).
- `./gradlew :app:lintDebug`.

### Checks
- **Main-thread I/O** (High): database, file, network, bitmap decode or `runBlocking` on main. Grep `runBlocking|allowMainThreadQueries|\.commit\(\)|commit[[:space:]]*=[[:space:]]*true|decode(File|Resource|Stream)|rawQuery|execSQL|readableDatabase|writableDatabase|(read|write|append)(Text|Bytes|Lines)\(|forEachLine|useLines|File(Input|Output)Stream\(|openFile(Input|Output)\(` and check which thread each hit runs on; a temporary debug-only `StrictMode` `detectAll()` confirms (code change: ask first). Fix: `Dispatchers.IO`, `apply()`, DataStore. Lint `ApplySharedPref`. Trap: not findings: `SharedPreferences.commit()` off the main thread, Firestore `WriteBatch.commit()` (returns a `Task`) and `FragmentTransaction.commit()`; check the receiver of every `commit()` hit.
- **Slow startup** (High): heavy work in `Application.onCreate` or many auto-init `ContentProvider`s in the merged manifest. Fix: lazy init, App Startup library.
- **No Baseline Profile** (Medium): no `androidx.baselineprofile` plugin and no `src/*/baseline-prof.txt`, `src/*/baselineProfiles/` or `src/*/generated/baselineProfiles/`. Trap: libraries ship their own; add one for the app's own startup and scroll paths.
- **R8 off in release** (High): see app-size.
- **Compose lists** (Medium): `LazyColumn` `items(` without `key =`; `Column` + `forEach` over large data, with `verticalScroll` or no scroll at all (High, use `LazyColumn`).
- **Compose recomposition** (Medium): sorting/filtering in composition without `remember`; scroll state read directly where `derivedStateOf` fits; backwards writes (state written after read, High). Lint `FrequentlyChangingValue`, `AutoboxingStateCreation`. Trap: unstable parameters are not automatically a problem under strong skipping; check the report.
- **Views** (Medium): Lint `DrawAllocation`, `ViewHolder`, `NotifyDataSetChanged`, `NestedWeights`, `Overdraw`, `TooDeepLayout`.
- **Bitmaps** (High): full-size images into small views. Fix: an image loader with target size.
- **Caches** (Medium): unbounded maps or lists in singletons. Fix: `LruCache`, `onTrimMemory`. Leaks: see stability.
- **Battery** (High): Lint `Wakelock`, `WakelockTimeout`, `BatteryLife`, `ScheduleExactAlarm`; polling loops, location updates never removed, high accuracy where coarse is enough. Fix: WorkManager with constraints, remove listeners with lifecycle.

## iOS

### Measure
- Instruments on a release build: App Launch, Time Profiler, Animation Hitches, Allocations, Leaks.
- Xcode Organizer metrics and MetricKit for field data.

### Checks
- **Main-thread work** (High): `Data(contentsOf:`, `String(contentsOf:`, `DispatchQueue.main.sync`, `semaphore.wait`, large JSON decode or Core Data fetch in `@MainActor` code. Fix: async APIs, background context, nonisolated work off the main actor. Trap: a small bundled file is fine; `Task { }` inside a main-actor type still runs on main.
- **Slow launch** (High): synchronous SDK setup and I/O in `App.init`, `didFinishLaunching`, `+load`, static initializers; many dynamic frameworks. Fix: defer, lazy, static linking.
- **SwiftUI body cost** (Medium): formatters, sorting, decoding inside `body`; `VStack` + `ForEach` over large data, in a `ScrollView` or with no scroll at all (High, use `List` or `ScrollView` + `LazyVStack`); unstable `ForEach` ids; `AnyView` in rows.
- **Broad invalidation** (Medium): one large `ObservableObject` with many `@Published` observed everywhere. Fix: split, or `@Observable` if the deployment target allows.
- **Cells** (Medium): `UITableViewCell()` created instead of dequeued; image decode in `cellForRowAt`.
- **Images** (High): full-resolution `UIImage` in thumbnails. Fix: ImageIO downsampling or `preparingThumbnail(of:)`.
- **Memory** (Medium): unbounded dictionaries (use `NSCache`), ignored memory warnings.
- **Battery** (High): `startUpdatingLocation` never stopped, `kCLLocationAccuracyBest` without need, unused `UIBackgroundModes`, repeating `Timer` without tolerance or invalidation. Fix: stop with lifecycle, `BGTaskScheduler`.
