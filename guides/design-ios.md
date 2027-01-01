# Design: iOS

Apple Human Interface Guidelines with SwiftUI. Used by `guides/build.md` before and while building screens. For an existing app, keep its toolkit; do not rewrite it unasked.

## Principles

- Use standard SwiftUI components before drawing your own. Built with the latest SDK, they pick up the current system look, including Liquid Glass on recent iOS, without extra code.
- Liquid Glass is the layer for controls and navigation (bars, sheets, buttons), not for content.
- The system owns Back, gestures, appearance, text size and safe areas. Follow them.
- Design for iOS. A screenshot of the Android version is not the spec.
- Check each API's minimum iOS against the deployment target; guard newer ones with `if #available` and a plain fallback.
- Correct is not yet pleasant: the look, the flow and checking the screen yourself are in `guides/look-and-feel.md`.
- Sketch before code. Show each screen as text and get a yes, including the empty, loading, error and offline states that can happen:

```
Notes (large title)         (+)   Empty:   "No Notes" [Add Note]
  Milk, eggs                  >   Loading: spinner
  Call the bank               >   Error:   "Unable to load notes" [Try Again]
                                  Offline: saved list + "Offline"
[ Notes | Settings | Search ]
```

## Checklist

Accessibility (labels, hit targets, Dynamic Type, contrast): `references/accessibility.md`. Motion: `references/animation.md`. Translatable text: `references/localization.md`.

**Navigation and gestures**
- [ ] Top-level sections: `TabView` with `Tab` (iOS 18+; `.tabItem` in a fallback for older versions). Few tabs, single-word labels, no overflow "More" tab.
- [ ] Tabs only navigate, never perform an action, and are never hidden or disabled. An empty tab explains itself.
- [ ] Drill-down: `NavigationStack` with `NavigationLink`. Wide layouts with a list and detail: `NavigationSplitView`.
- [ ] The standard Back button and swipe back are kept. No custom gesture conflicts with system edge gestures or is the only way to do something.
- [ ] Each screen has a short `navigationTitle` that is not the app name.

**Layout and Liquid Glass**
- [ ] Controls stay inside the safe area. `ignoresSafeArea` only for backgrounds and media.
- [ ] The iPhone layout also works on iPad and in resized windows: it scrolls, nothing is stretched or cut off, and input survives a size change.
- [ ] The launch screen looks nearly the same as the first screen, in both appearances, with no text or branding.
- [ ] A custom bottom control uses `safeAreaInset` (`safeAreaBar` on iOS 26+), not a fixed padding.
- [ ] Bars and sheets have no custom background that fights the system material.
- [ ] Custom glass (`glassEffect`, `GlassEffectContainer`, iOS 26+) is rare, only on important controls, never on rows or page content.
- [ ] Checked with Reduce Transparency and Increase Contrast on.

**Type, color, icons**
- [ ] Text uses built-in styles such as `.font(.body)`, not fixed sizes.
- [ ] Colors are system colors (`Color(.systemBackground)`, `Color(.label)`) or asset catalog colors with light and dark variants.
- [ ] Works in light and dark. No in-app appearance switch.
- [ ] Icons are SF Symbols (`Image(systemName:)`, `Label`), never used in the app icon or logo.

**Actions and lists**
- [ ] One prominent action per view, two at most: `.borderedProminent` (or `.glassProminent`, iOS 26+). Bar actions use `.toolbar` with `ToolbarItem`.
- [ ] Rows of data use `List`; row actions use `swipeActions`. Search uses `.searchable`.

**Forms and keyboard**
- [ ] Input screens use `Form` with `Section`; offer a picker or toggle before asking people to type.
- [ ] Fields set `keyboardType`, `textContentType` and `submitLabel`; `@FocusState` moves to the next field. Secrets use `SecureField`.
- [ ] The keyboard never hides the focused field; long forms use `scrollDismissesKeyboard`.
- [ ] Errors appear beside the field as soon as possible and say how to fix them.

**Dialogs and sheets**
- [ ] A focused task: `sheet`, with `presentationDetents` if half height is enough. One sheet at a time.
- [ ] Sheet buttons use `.cancellationAction` and `.confirmationAction`; Done never appears without Cancel or Back.
- [ ] Unsaved changes: `interactiveDismissDisabled` plus a `confirmationDialog` before discarding.
- [ ] Choices about something the user just did: `confirmationDialog`. Unexpected critical information: `alert`, used sparingly and not at launch.
- [ ] `role: .destructive` marks a destructive action the person did not deliberately choose, and destructive choices in a `confirmationDialog`. A destructive button is never the primary one. Verb titles, plus Cancel.

**States and wording**
- [ ] Empty: `ContentUnavailableView` (iOS 17+) with the next step.
- [ ] Loading: show the screen at once, then `ProgressView`; determinate when progress is known. Refresh: `.refreshable`.
- [ ] Error: plain words and a retry, no "Oops", no codes.
- [ ] Offline: show saved data with a quiet label rather than an alert.
- [ ] Permission is asked when the person uses the feature that needs it, not at launch. The usage description string states the specific use.
- [ ] Permission denied: the app keeps working, says what is unavailable and links to Settings (`UIApplication.openSettingsURLString`).
- [ ] Buttons are verbs ("Send"); say "tap", not "click"; one capitalization style per element type.

**Local notifications and reminders**
- [ ] Permission is asked at first use of the reminder; when denied, the screen shows that reminders are off and links to Settings.
- [ ] The user is told that Focus, silent mode and settings can mute it. Never promise it will be heard.
- [ ] No more than 64 pending: Apple documents that only the 64 soonest are kept (for the older `UILocalNotification`), so schedule the nearest ones and top up when the app opens.

**Do not copy from Android**
- [ ] No floating action button, Material snackbar, navigation drawer, system-wide Back assumption, ripple effect or Material icons.

## Sources

Read when it matters; if a page cannot be read, report "not checked". Base for guideline pages: https://developer.apple.com/design/human-interface-guidelines/

- Navigation and layout: [tab bars](https://developer.apple.com/design/human-interface-guidelines/tab-bars), [sidebars](https://developer.apple.com/design/human-interface-guidelines/sidebars), [toolbars](https://developer.apple.com/design/human-interface-guidelines/toolbars), [gestures](https://developer.apple.com/design/human-interface-guidelines/gestures), [layout](https://developer.apple.com/design/human-interface-guidelines/layout)
- Look: [materials](https://developer.apple.com/design/human-interface-guidelines/materials), [typography](https://developer.apple.com/design/human-interface-guidelines/typography), [color](https://developer.apple.com/design/human-interface-guidelines/color), [dark mode](https://developer.apple.com/design/human-interface-guidelines/dark-mode), [SF Symbols](https://developer.apple.com/design/human-interface-guidelines/sf-symbols), [buttons](https://developer.apple.com/design/human-interface-guidelines/buttons)
- Input and dialogs: [entering data](https://developer.apple.com/design/human-interface-guidelines/entering-data), [virtual keyboards](https://developer.apple.com/design/human-interface-guidelines/virtual-keyboards), [sheets](https://developer.apple.com/design/human-interface-guidelines/sheets), [alerts](https://developer.apple.com/design/human-interface-guidelines/alerts), [action sheets](https://developer.apple.com/design/human-interface-guidelines/action-sheets)
- States and words: [loading](https://developer.apple.com/design/human-interface-guidelines/loading), [feedback](https://developer.apple.com/design/human-interface-guidelines/feedback), [writing](https://developer.apple.com/design/human-interface-guidelines/writing)
- Launch and permissions: [launching](https://developer.apple.com/design/human-interface-guidelines/launching), [privacy](https://developer.apple.com/design/human-interface-guidelines/privacy), [protected resources](https://developer.apple.com/documentation/uikit/requesting-access-to-protected-resources), [Settings link](https://developer.apple.com/documentation/uikit/uiapplication/opensettingsurlstring)
- Liquid Glass adoption: https://developer.apple.com/documentation/technologyoverviews/adopting-liquid-glass
- Notifications: [asking permission](https://developer.apple.com/documentation/usernotifications/asking-permission-to-use-notifications), [64 limit](https://developer.apple.com/documentation/uikit/uilocalnotification)
- SwiftUI API and minimum iOS: https://developer.apple.com/documentation/swiftui
