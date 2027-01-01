# Look, feel and flow

The platform design guides (`guides/design-android.md`, `guides/design-ios.md`) make an app correct. This file makes it pleasant: it has a look of its own, the main task is quick, and you have seen every screen before the user does. Used by `guides/build.md`. For an existing app, keep its look; use only "Flow" and "Look at it yourself", and only for screens you were asked to change.

## 1. Agree on the look, once

Before the first screen of a new app, not at the idea stage. One question:

Offer three directions that fit this app and its audience, each in one line: a mood, a main colour and where it shows, and what it resembles ("Calm and clear: white with one deep green for money coming in, big numbers, like a bank statement you can read at a glance"). Ask which they want, or for an app whose look they like. You may not copy that app (`references/legal.md`); take only the qualities they name (calm, dense, playful).

- "Whatever" or "just build it": pick the direction that suits the audience, say it in one line, and go on.
- An app made with this skill whose plan has no Look and feel yet: ask this once, the next time a screen is built or changed.
- Record the answer in `APP_PLAN.md` under Look and feel: direction, main colour, typeface, and the one-line reason. Every later screen follows it; do not ask again.

## 2. Show the look before building the rest

A text sketch shows layout, not looks. For the first feature:

1. Sketch the screens as text for layout and flow (the platform guide), and get a yes.
2. Build the main screen first as a picture of itself: real components, the agreed look, filled with sample content, no saving yet. Run it and look at it yourself (section 5).
3. Show the user the running screen and ask one question: "Is this the look you want?" Change it until yes. Only then build what is behind it.

Sample content is realistic and in the user's language (real-sounding names, plausible amounts and dates), enough rows to scroll. It lives only in debug builds (Android: the `debug` source set; iOS: `#if DEBUG`), never in a release, and never as records saved into the user's data.

## 3. Quality bar

Check each screen against this before you show it.

**Identity**
- [ ] One main colour, chosen in section 1, turned into full light and dark schemes by the platform's colour roles. It wins over Android's dynamic colour. Contrast: `references/accessibility.md`.
- [ ] A type scale chosen on purpose: the most important number or title is clearly the largest thing on the screen. At most one added typeface, with its licence recorded (`references/legal.md`); otherwise the system font.
- [ ] One corner shape and one spacing step (8, 16, 24) used everywhere; the same distance from the screen edge on every screen.
- [ ] Nothing left from the template: its sample colours, commented-out type styles, placeholder texts and launcher icon are gone. The app has its own icon before the first release.

**Each screen**
- [ ] One thing the eye lands on first (a number, a list, a button). Name it in the sketch. If two things compete, one loses size or colour.
- [ ] One main action, within thumb reach, worded with a verb and the object ("Save expense", not "OK").
- [ ] Rows carry only what is needed to tell them apart; the detail lives one tap away.
- [ ] Colour has meaning and keeps it (one colour for money in, one for money out), and is never the only signal: add a sign, an icon or a word.
- [ ] The empty state is friendly: a small drawing or icon, one sentence on what goes here, and the button that adds the first one.
- [ ] Words are the user's, not the developer's: "Money in", not "Income transaction"; no "data", "item", "entry" where a real noun exists.

**Feel**
- [ ] Every tap answers at once: a pressed state, then the result. A save confirms itself ("Saved" with Undo).
- [ ] One or two motions with a purpose (a new row slides in, the total counts to its new value): `references/animation.md`. No decoration that delays the user.
- [ ] Light and dark both look intended, and large text does not break the layout.

## 4. Flow

- [ ] Count the taps for the main task, from opening the app to done, and say the number to the user. Remove every step a default can replace.
- [ ] Defaults do the typing: today's date, the last choice used, the most common option first.
- [ ] The right keyboard opens by itself, on the first field, when a form opens (number pad for amounts).
- [ ] A choice among a few options is one tap on visible buttons or chips, not a drop-down menu.
- [ ] Undo replaces "Are you sure?" for anything that can be undone. A dialog is only for what cannot.
- [ ] The app opens on the screen the user needs most, with what changed since last time visible without a tap.
- [ ] First run needs no tour: the empty state teaches the first action.
- [ ] After saving, the user lands where they can see the result of what they did.

## 5. Look at it yourself

Your screenshot is not the user seeing the app, but you must see it before they do. For every screen you build or change:

1. Run it with sample content, and take a picture in three conditions: light, dark, and large text.
   - Android: `adb shell "cmd uimode night yes"` / `no`; `adb shell settings put system font_scale 1.3` (back to `1.0`); `adb exec-out screencap -p > screen.png`.
   - iOS: `xcrun simctl ui booted appearance dark` / `light`; `xcrun simctl ui booted content_size extra-extra-large` (back to `large`); `xcrun simctl io booted screenshot screen.png`.
2. Open each picture and check sections 3 and 4 line by line. Fix what fails, then look again.
3. Put the device back as it was (light, normal text), and delete the pictures; do not commit them.
4. Tell the user what you looked at and what you could not ("I saw the list and the form in light and dark; I did not try it with a very long name"). A screen you did not look at is "built, not seen", whatever the tests say.

If the user is using the emulator or simulator at the same time, stop tapping and say so; two hands on one device give false results.

## When the user says it looks plain

Do not restyle at random. Ask which of these it is, as one question with the three as options: the colours and type (identity), too many steps (flow), or it feels lifeless (feel). Then fix that section's failed lines and show the screen again.
