# Design: Android

Material Design 3 with Jetpack Compose. Used by `guides/build.md` before and while building screens. For an existing app, keep its toolkit and theme; do not rewrite them unasked.

## Principles

- Use Material 3 components from `androidx.compose.material3` before drawing your own. Take version numbers from the official release notes, not from memory.
- One theme: colors, type and shapes come from `MaterialTheme`, not from values typed into screens.
- The system owns Back, gestures, theme, font size and the system bars. Follow them.
- Design for Android. A screenshot of the iOS version is not the spec.
- Correct is not yet pleasant: the look, the flow and checking the screen yourself are in `guides/look-and-feel.md`.
- Sketch before code. Show each screen as text and get a yes, including the empty, loading, error and offline states that can happen:

```
[Top bar: Notes]                  Empty:   "No notes yet" [Add note]
  Milk, eggs                      Loading: spinner
  Call the bank                   Error:   "Couldn't load notes" [Try again]
                            (+)   Offline: saved list + "Offline"
[ Notes | Search | Settings ]
```

## Checklist

Accessibility (labels, touch targets, font scale, contrast): `references/accessibility.md`. Motion: `references/animation.md`. Translatable text: `references/localization.md`.

**Navigation and Back**
- [ ] 3 to 5 top-level destinations of equal weight: `NavigationBar` with `NavigationBarItem`. For tablets and resizable windows use `NavigationSuiteScaffold` (library `material3-adaptive-navigation-suite`), which switches to a navigation rail.
- [ ] One top-level screen: no bar. Tabs are for sibling content inside a destination, not for app sections.
- [ ] Back returns to the previous screen. No `KEYCODE_BACK` or `onBackPressed` interception.
- [ ] Custom Back behavior (for example unsaved changes) uses `BackHandler`, or `PredictiveBackHandler` to follow the gesture. Do not set `android:enableOnBackInvokedCallback="false"`.

**Layout**
- [ ] Screen is built on `Scaffold` with `topBar`, `bottomBar`, `floatingActionButton`, and the content applies its `innerPadding`.
- [ ] No orientation or resizability lock (ignored on large screens when targeting Android 16). Every screen scrolls, keeps its input and position through rotation and resize (`rememberSaveable`, `ViewModel`), and limits content width on large screens (`Modifier.widthIn(max = ...)`).
- [ ] Launch screen uses the `core-splashscreen` library (`installSplashScreen()`); no extra splash Activity.
- [ ] `enableEdgeToEdge()` in `onCreate`; nothing tappable hides under system bars or the cutout (`WindowInsets.safeDrawing`). No drag targets in system gesture areas (`WindowInsets.safeGestures`).

**Type, color, icons**
- [ ] Text uses `MaterialTheme.typography` (`titleLarge`, `bodyLarge`, ...).
- [ ] Colors use `MaterialTheme.colorScheme` roles. Theme switches on `isSystemInDarkTheme()`.
- [ ] Dynamic color (`dynamicLightColorScheme` / `dynamicDarkColorScheme`) is used on Android 12+ with a fixed light and dark scheme as fallback, unless the app has a chosen main colour (`guides/look-and-feel.md`) or the user wants brand colors only.
- [ ] Icons are Material Symbols (https://fonts.google.com/icons, Apache 2.0) saved as vector drawables, or simple vector drawings of your own, drawn with `Icon`. Do not add the unmaintained `material-icons` library.

**Actions and lists**
- [ ] One main action per screen: filled `Button`, or `FloatingActionButton` for the screen's key action. Lesser actions: `FilledTonalButton`, `OutlinedButton`, `TextButton`, or the top bar.
- [ ] Scrolling lists use `LazyColumn` with a stable `key`.

**Forms and keyboard**
- [ ] `TextField` or `OutlinedTextField` with a `label`; new code uses the state-based form (`rememberTextFieldState`).
- [ ] `KeyboardOptions` sets `keyboardType` and `imeAction`; `onKeyboardAction` submits on the last field. A one-line field sets `lineLimits = TextFieldLineLimits.SingleLine` (or `singleLine = true`); without it the keyboard's action button adds a new line.
- [ ] Login and profile fields set the `contentType` semantics for Autofill.
- [ ] Passwords use `SecureTextField` or `OutlinedSecureTextField`, never a plain `TextField`.
- [ ] Activity has `android:windowSoftInputMode="adjustResize"`, so the keyboard does not cover the field or the button. The form `Column` uses `Modifier.padding(innerPadding).consumeWindowInsets(innerPadding).imePadding().verticalScroll(rememberScrollState())`; without `consumeWindowInsets` the bottom padding counts twice.
- [ ] A field error sets `isError` and explains the fix in `supportingText`.

**Dialogs, sheets, feedback**
- [ ] Decision that must interrupt: `AlertDialog` with `confirmButton` and `dismissButton` labelled with verbs ("Delete", not "OK").
- [ ] Short extra choices or a small task: `ModalBottomSheet`.
- [ ] Passing result: `Snackbar` through `SnackbarHost`, with an Undo `actionLabel` where the action can be undone.

**States and wording**
- [ ] Empty: says what goes here and offers the action that adds it.
- [ ] Loading: `CircularProgressIndicator` or `LinearProgressIndicator`; determinate when progress is known. Pull to refresh: `PullToRefreshBox`.
- [ ] Error: what failed in plain words, next to the problem, with a retry. No codes or stack traces.
- [ ] Offline: saved data stays readable and the screen says it is offline.
- [ ] Permission is asked when the user taps the feature that needs it, not at launch. If `shouldShowRequestPermissionRationale` is true, explain why first.
- [ ] Permission denied: the app keeps working, says what is unavailable and offers Settings (`Settings.ACTION_APPLICATION_DETAILS_SETTINGS`).
- [ ] Text comes from `stringResource`; counts use plural resources.

**Local notifications and reminders**
- [ ] `POST_NOTIFICATIONS` (Android 13+) is asked at first use of the reminder; when denied, the screen shows that reminders are off and links to Settings.
- [ ] The user is told that Do Not Disturb, silent mode, channel and battery settings can mute or delay it. Never promise it will be heard.

**Do not copy from iOS**
- [ ] No back button in a bottom corner or "Back" text label, no iOS-style switches, wheel pickers, action sheets or translucent glass bars.

## Sources

Read when it matters; if a page cannot be read, report "not checked".

- Material Design 3: https://m3.material.io/
- Compose Material 3 theming: https://developer.android.com/develop/ui/compose/designsystems/material3
- Navigation patterns: https://developer.android.com/design/ui/mobile/guides/layout-and-content/layout-and-nav-patterns
- Adaptive navigation: https://developer.android.com/develop/ui/compose/layouts/adaptive/build-adaptive-navigation
- Orientation and resizability: https://developer.android.com/develop/ui/compose/layouts/adaptive/app-orientation-aspect-ratio-resizability
- Saving UI state: https://developer.android.com/develop/ui/compose/state-saving
- Permissions: https://developer.android.com/training/permissions/requesting
- Notification permission: https://developer.android.com/develop/ui/compose/notifications/notification-permission
- Splash screen: https://developer.android.com/develop/ui/views/launch/splash-screen
- Predictive back: https://developer.android.com/guide/navigation/custom-back/predictive-back-gesture
- Edge to edge: https://developer.android.com/develop/ui/compose/system/setup-e2e
- Window insets: https://developer.android.com/develop/ui/compose/system/insets
- Text fields: https://developer.android.com/develop/ui/compose/text/user-input
- Input validation: https://developer.android.com/develop/ui/compose/quick-guides/content/validate-input
- Autofill: https://developer.android.com/develop/ui/compose/text/autofill
- Buttons: https://developer.android.com/develop/ui/compose/components/button
- Dialogs: https://developer.android.com/develop/ui/compose/components/dialog
- Bottom sheets: https://developer.android.com/develop/ui/compose/components/bottom-sheets
- Snackbar: https://developer.android.com/develop/ui/compose/components/snackbar
- Icons: https://developer.android.com/develop/ui/compose/graphics/images/material
- Offline first: https://developer.android.com/topic/architecture/data-layer/offline-first
