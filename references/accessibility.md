# Accessibility

Check what a screen reader user, a large-text user and a low-vision user meet on each main screen. Code reading misses focus order and announcements: ask for a TalkBack/VoiceOver pass. A control that cannot be used is **High**; a degraded one **Medium**; polish **Low**.

## Android

Run `./gradlew :app:lintDebug`; in existing UI tests, `enableAccessibilityChecks()` (Compose, needs `ui-test-junit4-accessibility`). Accessibility Scanner for a running app. Without Lint, read `res/layout*/*.xml` for `ImageButton`, clickable `ImageView` and unlabeled `EditText`, and find custom `View`s that override `onTouchEvent` with no semantics.

- **Unlabeled control** (High): Compose: first read the app's shared icon-button components (do they take and pass a label?), then grep `contentDescription[[:space:]]*=[[:space:]]*null` and report only hits inside an `IconButton` or clickable that gets no label or text from a parent. Views: Lint `ContentDescription`, `LabelFor` (XML layouts only, not Compose). Trap: `null` is correct for decoration and for icons beside a text label.
- **Custom clickables** (High): `pointerInput`/`onTouchListener` with no semantics or click action. Lint `ClickableViewAccessibility`, `KeyboardInaccessibleWidget`. Fix: `clickable`/`toggleable` with `role`.
- **Touch target** (Medium): under 48x48 dp. Compose expands small clickables' touch area automatically, so the risk is neighbors whose areas overlap. Fix: `minimumInteractiveComponentSize()` placed before size modifiers, or more spacing. Views: `minWidth`/`minHeight` or padding.
- **Text scaling** (Medium, High if text is cut off): Lint `SpUsage`, `SmallSp`; fixed `height()` around text, `maxLines = 1` on essential text, converting dp to text size.
- **Text scale overridden** (High at the app root, else Medium): grep `fontScale[[:space:]]*=([^=]|$)|LocalDensity provides ` replaces the user's font size. Fix: remove it, or cap only the layout that cannot grow. Trap: previews and screenshot tests set it on purpose; reading it (`val fontScale = LocalDensity.current.fontScale`) is not an override; `fontScale = 0f` in a `Configuration` built only to change the locale means unset. A documented deliberate pin is still reported: cite the decision.
- **Grouping and headings** (Low): list rows read as many fragments (`semantics(mergeDescendants = true)`), no `heading()`.
- **State not announced** (Medium): custom toggles, selection or errors shown only visually. Use `stateDescription`, `selected`, `liveRegion`, `error()`.
- **Contrast** (Medium): compute the ratio only for color pairs with a cited usage (`file:line`): `(L1+0.05)/(L2+0.05)`, lighter over darker, `L = 0.2126R+0.7152G+0.0722B`, each sRGB channel `c` (0-1) as `c/12.92` if `c <= 0.04045`, else `((c+0.055)/1.055)^2.4`. Need 4.5:1 for normal text, 3:1 for large text and for icons, control boundaries and focus indicators (WCAG AA). Include dark theme and disabled-looking active text.
- **Color only** (Medium): status shown by color without icon or text.
- **Timed content** (Medium): auto-dismissing actions too short to reach. `grep -rniE` `toast|snackbar|postDelayed|CountDownTimer|delay\([^)]*([0-9]{3}|dismiss|timeout|duration)`; custom timeouts should go through `calculateRecommendedTimeoutMillis` (Compose) or `AccessibilityManager.getRecommendedTimeoutMillis` (API 29+).
- **Motion** (Medium, High for large or looping motion): see animation.md.

## iOS

Run Accessibility Inspector's audit; in existing UI tests, `XCUIApplication().performAccessibilityAudit()` (iOS 17+).

- **Unlabeled control** (High): icon-only `Button` or tappable `Image` without `.accessibilityLabel`. Fix: `Label` or a label modifier; `Image(decorative:)` / `.accessibilityHidden(true)` for decoration. Trap: SF Symbols get default labels that may be wrong rather than missing.
- **UIKit** (High): image-only `UIButton` with no `accessibilityLabel`; custom tappable `UIView` or gesture recognizer without `isAccessibilityElement = true` and `.button` in `accessibilityTraits`.
- **`onTapGesture` as button** (High): no button trait, not reachable by some assistive input. Fix: `Button`, or `.accessibilityAddTraits(.isButton)`.
- **Touch target** (Medium): under 44x44 pt. Fix: frame plus `.contentShape`.
- **Dynamic Type** (Medium, High if content is cut off): `.font(.system(size:))` or `UIFont.systemFont(ofSize:)` without scaling. Fix: text styles, `UIFontMetrics`, `adjustsFontForContentSizeCategory`; `@ScaledMetric` for spacing. Also fixed row heights, `lineLimit(1)`, `.dynamicTypeSize` capped low.
- **Text scale overridden** (High at the app root, else Medium): grep `\.dynamicTypeSize\(\.|\.dynamicTypeSize\(DynamicTypeSize|environment\(\\\.(dynamicTypeSize|sizeCategory)|maximumContentSizeCategory[[:space:]]*=` pins or caps Dynamic Type for everything below it. Trap: previews; a cap on one dense component that still allows large sizes. A documented deliberate pin is still reported: cite the decision.
- **Grouping and headings** (Low): `.accessibilityElement(children: .combine)`, `.isHeader`.
- **State and custom controls** (Medium): missing `accessibilityValue`, selected trait, or adjustable actions; swipe-only actions without accessibility actions (High).
- **Timed content** (Medium): as Android; `grep -rniE` `toast|snackbar|banner|asyncAfter|Task\.sleep|scheduledTimer|Timer\.publish`; a dismissing action should stay or wait longer when `UIAccessibility.isVoiceOverRunning` or `isSwitchControlRunning` (SwiftUI: `accessibilityVoiceOverEnabled`).
- **Contrast and color only** (Medium): as Android; check asset colors for dark and high-contrast variants.
- **Motion** (Medium, High for large or looping motion): see animation.md.
