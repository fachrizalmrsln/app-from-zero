# Stage 1: Idea

## When

The user wants an app and there is no `APP_PLAN.md`. Do not write code yet.

## Steps

Follow "How to talk" in `SKILL.md`: one question per message, plain words, options instead of a ready-made answer. Keep this order. Skip a step only when the user already gave that answer; if they skip one, say why you need it and ask once more.

1. Who is it for, and what problem does it solve for them? Offer two or three possible audiences as examples; the choice is theirs.
2. What is the one thing a person must be able to do in it? Then what else, in order of importance? Suggest moving extras to "later"; a small first release gets finished.
3. Platform. Say plainly: "An iPhone app and an Android app are built separately, so both is close to twice the work. iPhone apps can only be built on a Mac." Check the computer yourself (`uname -s`: `Darwin` is a Mac). Recommend one first: the one the audience and the user own. If they ask for something that is not native, see "Scope" in `SKILL.md`.
4. Does the user have a phone of that platform to try the app on? Ask it on its own. No phone: the emulator or simulator works for now; a real phone is needed before publishing on Google Play.
5. What would the app remember or collect (names, photos, location, money records)? Does anything have to reach another phone or person? If yes, it needs a server: explain the cost and privacy duty.
   - Android only: by default the system backs up app data to the user's Google Drive (https://developer.android.com/identity/data/autobackup). Ask whether this app's data should be backed up, and record the answer under Data collected ("Leaves the phone?"). iPhone: say that the phone's iCloud backup includes app data unless the app excludes it, and ask the same.
6. Features that need a secret key (AI, some map or payment services): say the key cannot live inside the app, so a server is needed, with its running cost. Offer a first release without it.
7. Where will the users be (country)? It decides language, currency and which laws apply. Ask; do not assume from the language of the chat.
8. Publishing. Ask first: the store, or only their own phone for now? Then read the official page for the chosen platform only, now, and tell the user the short version: the fee, what they need (identity, a real phone), and how long it can take. Three or four plain lines, not the full list; the details come at the release stage. If a page cannot be read, say "not checked".
   - Apple: https://developer.apple.com/programs/enroll/ (yearly fee, identity checks)
   - Google: https://support.google.com/googleplay/android-developer/answer/6112435 (registration fee and accepted card types, government ID, a real Android phone to verify a new personal account, testing required before release, which can take weeks; follow the page's links).
   - Age limits (Apple individual enrolment needs the legal age of majority; a parent or guardian can enrol instead: check the enrolment page), and anything this app's topic triggers (children, health, money, user-posted content): see `references/store-compliance.md`.
   - Health or medicine app: read "Health and medicine apps" in `references/store-compliance.md` and say what it changes before agreeing. Money app: read "Finance apps" there.
   - A reminder or alarm that matters (medicine, safety): the phone can mute or delay it, and an iPhone install from a free Apple Account stops opening after 7 days. Say so now.
   - The user will not pay, or wants their own phone only: publishing in a store is not possible without the fee. The free option is the app on their own phone. Android: installed from this computer; to give it to others, check https://developer.android.com/developer-verification. iPhone: a free Apple Account, the install expires after 7 days and must be redone from Xcode (https://developer.apple.com/help/account/basics/about-your-developer-account/). Record the choice under Decisions.
9. Read `references/legal.md`. Say in plain words what applies to this app (a name or content that belongs to someone else, personal data, users' posts), and say the "Honest use" sentence from `SKILL.md`.
10. The name. Ask the user for it; it is theirs to choose. Say your limits kindly: you can suggest a few plain descriptive names, but taste and meaning are theirs, and you cannot promise a name is free. For the name they pick, search both stores and a trademark database now (`references/legal.md`) and report what you found; "no hit" is not proof. Do this before the name goes into a folder or an app ID. They want to decide later: use a working name, say so in the plan, and say the app ID cannot change after the first upload to a store, so the real name must be settled before that.
11. Repeat the plan in a few plain lines. List separately everything you assumed that the user never said (language, currency, a working name), and ask them to confirm or correct each. A bare "yes" to a plan that contains unconfirmed assumptions is not confirmation of those: ask about them.
12. Create the project folder if needed and save `APP_PLAN.md` at its root from the template. Keep headings, field names, stage numbers and status words in English as written; write the content in the user's language.

### `APP_PLAN.md` template

```markdown
# <App name>

- Platform: Android | iOS | Android first, iOS later | iOS first, Android later
- Stage: 1 Idea | 2 Setup | 3 Build | 4 Check | 5 Release | 6 Maintain
- Current feature: <number and name, or none>

## Audience and purpose
<who, and the problem, in two sentences>

## Features (first release, in order)
| # | Feature | Status | Note |
|---|---|---|---|
| 1 | <what the person can do> | todo | |

Status: todo, building, built-not-seen, done.

## Later
- <ideas kept out of the first release>

## Data collected
| Data | Why | Where it is kept | Leaves the phone? |
|---|---|---|---|

## Decisions
| Date | Decision | Reason | By (user or agent) |
|---|---|---|---|

## Waiting on the user
- <accounts, fees, licences, anything only they can do>
```

## Done when

The user has confirmed the plan, every assumption is either confirmed or recorded under Decisions as "assumed, not confirmed", and `APP_PLAN.md` is saved. Set Stage to 2 and open `guides/setup.md`.
