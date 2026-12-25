# Stage 1: Idea

## When

The user wants an app and there is no `APP_PLAN.md`. Do not write code yet.

## Steps

Ask one question per message, in everyday words, with your recommendation. Skip what the user already told you.

1. Who is it for, and what problem does it solve for them?
2. What is the one thing a person must be able to do in it? Then what else, in order of importance? Suggest moving extras to "later"; a small first release gets finished.
3. What would the app remember or collect (names, photos, location, money records)? Does anything have to reach another phone or person? If yes, it needs a server: explain the cost and privacy duty.
4. Platform. Say plainly: "An iPhone app and an Android app are built separately, so both is close to twice the work. iPhone apps can only be built on a Mac." Check the computer yourself (`uname -s`: `Darwin` is a Mac). Recommend one first: the one the audience and the user own.
5. Features that need a secret key (AI, some map or payment services): say the key cannot live inside the app, so a server is needed, with its running cost. Offer a first release without it.
6. Before agreeing, warn about publishing. Read the official pages now and tell the user the current figures; if a page cannot be read, say "not checked":
   - Apple: https://developer.apple.com/programs/enroll/ (yearly fee, identity checks)
   - Google: https://support.google.com/googleplay/android-developer/answer/6112435 (registration fee and accepted card types, government ID, a real Android phone to verify a new personal account, testing required before release, which can take weeks; follow the page's links). Ask whether the user has an Android phone.
   - Age limits, and anything this app's topic triggers (children, health, money, user-posted content): see `references/store-compliance.md`.
7. Repeat the plan in a few plain lines and ask the user to say what the app will do, or correct you.
8. Create the project folder if needed and save `APP_PLAN.md` at its root from the template, in the user's language. Keep the stage numbers and the status words as written.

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

The user has confirmed the plan in their own words and `APP_PLAN.md` is saved. Set Stage to 2 and open `guides/setup.md`.
