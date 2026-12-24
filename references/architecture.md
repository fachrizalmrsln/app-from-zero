# Architecture

Judge against the project's own pattern and size. Do not propose a rewrite or a new pattern (MVVM, MVI, TCA, Clean) for its own sake. Report a finding only with a concrete cost: a bug risk, a blocked change, build time. Small apps need few layers: over-engineering is also a finding.

First map it: modules/targets, their dependencies, where UI, state, data and DI live, the largest files.

## Android

- **Dependency direction** (Medium): data or domain modules importing UI (`android.view`, `androidx.compose`, app module). Check `project(":...")` edges; `./gradlew projects` lists modules.
- **Logic in UI** (Medium): composables, Activities or Fragments calling DAOs, Retrofit or Firebase directly. Fix: move behind the existing state holder. Trap: a trivial screen.
- **ViewModel holding UI** (High): references to `Context` of an Activity, `View`, `Fragment`, `NavController` in a `ViewModel` or singleton. Lint `StaticFieldLeak`. Trap: `Application` context.
- **State** (Medium): mutable state exposed publicly (`MutableStateFlow`, `MutableLiveData` not private); two sources of truth for the same data; one-off events that replay after rotation.
- **State lost on process death** (High): in-progress input kept only in memory. Fix: `SavedStateHandle`, `rememberSaveable`, persistence.
- **Scopes** (High): `GlobalScope` or ad hoc `CoroutineScope(...)` never cancelled. Trap: a deliberate, injected application scope.
- **DI** (Low): manual singletons beside a DI framework; service locator calls deep in logic.
- **Duplication** (Low): the same mapping, formatting or query in several features. Cite every copy.
- **Build structure** (Low): one huge module, `api` where `implementation` suffices, versions scattered outside the catalog (`UseTomlInstead`, `GradleDependency`).
- **God files** (Medium): large classes mixing unrelated jobs. Name the split; size alone is not a finding.

## iOS

- **Dependency direction** (Medium): data/domain targets or packages importing `SwiftUI`/`UIKit`. Check `Package.swift` and target dependencies; cycles worked around with singletons or notifications.
- **Logic in UI** (Medium): `URLSession`, database or business rules in `View.body`, or massive view controllers. Fix: move to the existing model layer.
- **State ownership** (High): `@ObservedObject` for an object the view itself creates (recreated on re-render; use `@StateObject`, or `@State` with `@Observable`). Also two sources of truth, and `@State` initialized from a parameter that later changes (Medium).
- **Concurrency boundaries** (High): UI state mutated off the main actor; `@unchecked Sendable`, `nonisolated(unsafe)` silencing real shared mutable state. Trap: types guarded by a lock. Check `SWIFT_STRICT_CONCURRENCY` / language mode before calling warnings errors.
- **Global singletons** (Low): `.shared` used deep in logic, blocking replacement. Trap: system singletons.
- **Stringly typed wiring** (Low): `NotificationCenter` for one-to-one calls, string route or key literals repeated.
- **Persistence coupling** (Medium): `NSManagedObject` passed across threads (High) or persistence models used as API models.
- **God files** (Medium): as above.
- **Duplication** (Low): between app and extensions; move to a shared target or package.
