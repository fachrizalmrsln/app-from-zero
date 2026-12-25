# Animation and transitions

Use for auditing and for building. When building: pick the highest-level API that fits, keep motion short and interruptible, and handle reduce motion in the same change. Follow the project's existing UI toolkit and motion values.

## Android

### Build: pick the API
| Need | Compose | View |
|---|---|---|
| One value follows state | `animate*AsState` | `view.animate()` |
| Show / hide | `AnimatedVisibility` | `TransitionManager.beginDelayedTransition` |
| Swap content | `AnimatedContent`, `Crossfade` | `TransitionManager` |
| Size change | `Modifier.animateContentSize()` | `TransitionManager` |
| Several values together | `updateTransition` | `AnimatorSet` |
| Gesture-driven, interruptible | `Animatable` | `SpringAnimation` (needs `androidx.dynamicanimation`, first party: name it in your report) |
| Loop | `rememberInfiniteTransition` | `ObjectAnimator` with repeat |
| Screen to screen | Navigation Compose `NavHost` `enterTransition` / `exitTransition` / `popEnterTransition` / `popExitTransition` | `FragmentTransaction.setCustomAnimations`, Navigation `enterAnim` |
| List changes | `Modifier.animateItem()` with stable `key` | `ListAdapter` + `DiffUtil` |
| Element shared between screens | `SharedTransitionLayout`, `sharedElement` / `sharedBounds` | Activity/Fragment shared element transitions |
| Predictive back | `PredictiveBackHandler`, navigation library support | framework transitions |

Prefer `spring` for interruptible motion, `tween` when duration matters.

Shared elements: on return, the source must exist on the first frame, so hoist list data and scroll state above the destination. Use `sharedBounds` for `Text` whose style differs. Add `@OptIn(ExperimentalSharedTransitionApi::class)` if the project's Compose version requires it. Predictive back with Navigation Compose needs `navigation-compose` 2.8.0+. https://developer.android.com/develop/ui/compose/animation/shared-elements/navigation

### Audit
- **Recomposition per frame** (High): an animated value read in composition, e.g. `Modifier.offset(x.dp)`, `.alpha(a)`, `.background(color)` fed by `animate*AsState`. Fix: `val x by ...` read inside `offset { }`, `graphicsLayer { }`, `drawBehind { }`. Lint `UseOfNonLambdaOffsetOverload`, `FrequentlyChangingValue`. Trap: a one-off change on a tiny subtree is harmless.
- **Animating layout** (Medium): animating `height`/`padding`/`layoutParams` relayouts every frame. Fix: scale, translation, alpha in a graphics layer. Trap: real size changes (`animateContentSize`) are intentional.
- **State not remembered** (High): grep `Animatable\(`; a finding only inside a `@Composable` without `remember` (check the line above too). Lint `UnrememberedMutableState`. Missing labels/targets: `UnusedTransitionTargetStateParameter`, `UnusedContentLambdaTargetStateParameter`.
- **Wrong effect scope** (Medium): `Animatable.animateTo` started from composition instead of `LaunchedEffect` or an event coroutine.
- **Animations that never stop** (Medium): `rememberInfiniteTransition` or repeating animators on off-screen or invisible UI; `ObjectAnimator` not cancelled in `onDetachedFromWindow`/`onDestroyView` (High if it leaks the view).
- **Broken property animation** (High): Lint `ObjectAnimatorBinding` (wrong property name or type), `AnimatorKeep` (property removed or renamed by R8).
- **Reduce motion** (Medium, High for large or looping motion): Compose animations and animators follow the system animator duration scale. Custom `withFrameNanos` loops, Lottie, GIFs, video and `Handler` loops may not. Check `ValueAnimator.areAnimatorsEnabled()` (API 26+) or read `MotionDurationScale`. The final state must still be reached at scale 0: no logic that depends on an animation taking time.
- **Delays as sync** (Medium): grep `delay\(|postDelayed` next to animation calls. Fix: await `animateTo`, or use end listeners.

## iOS

### Build: pick the API
| Need | SwiftUI | UIKit |
|---|---|---|
| State change | `withAnimation`, `.animation(_:value:)` | `UIView.animate` |
| Insert / remove | `.transition(...)` | animate alpha/transform, remove in completion |
| Text or number change | `.contentTransition(...)` | `UIView.transition` |
| Interruptible, gesture-driven | spring + gesture state | `UIViewPropertyAnimator` |
| Multi-step | `phaseAnimator`, `keyframeAnimator` | keyframe animations |
| Screen to screen | `NavigationStack` push is already animated | `UINavigationController` push is already animated |
| Matched elements in one hierarchy | `matchedGeometryEffect` | custom transition |
| Zoom between screens | `matchedTransitionSource` + `.navigationTransition(.zoom)` | `preferredTransition = .zoom { _ in sourceView }` (iOS 18+), else custom `UIViewControllerAnimatedTransitioning` |
| Run after animation | `withAnimation(_:completionCriteria:_:completion:)` | completion block |

Check each API's minimum iOS against the deployment target and add `if #available` with a plain fallback.

### Audit
- **Reduce motion ignored** (Medium, High for large zoom, parallax or looping motion): UI that moves or scales should read `@Environment(\.accessibilityReduceMotion)` or `UIAccessibility.isReduceMotionEnabled` (observe `reduceMotionStatusDidChangeNotification`). Fix: cross-fade or no motion. Do not assume the system zoom transition honours Reduce Motion. Trap: opacity and color fades are fine; a shared wrapper may already handle it.
- **Implicit animation too broad** (Medium): `.animation(x)` without `value:`, or `withAnimation` around unrelated state. Fix: scope with `value:` on the smallest view. Trap: `$binding.animation()`, `.animation(_:body:)` and `AnyTransition.animation` are already scoped.
- **Transition never runs** (Medium): `.transition` without `withAnimation` or `.animation(_:value:)` driving the insert or removal.
- **Unstable identity** (High when visible): `.id(UUID())`, `ForEach(..., id: \.self)` on changing values, or `if/else` duplicating one view makes transitions jump or restart.
- **Work per frame** (Medium): formatting, image decoding or allocation inside `keyframeAnimator` content, `TimelineView` or `Animatable.animatableData`. Heavy layered effects may benefit from `.drawingGroup()`; verify in Instruments. Never on UIKit-backed, web or media views: they render as placeholders.
- **Timers as animation** (Medium): `Timer` or `asyncAfter` stepping UI. Fix: animation APIs or `CADisplayLink`, invalidated on disappear (a retained display link leaks its target: High).
- **Layout not flushed** (Low): UIKit constraint changes without `layoutIfNeeded()` inside the animation block do not animate.
- **Never-ending loops** (Medium): `repeatForever` or `repeatCount = .infinity` still running off screen.
