# Stage 1: Idea

## When

The user wants an app and there is no `APP_PLAN.md`. Do not write code yet.

## Steps

Follow "How to talk" in `SKILL.md`: one question per message, plain words, options instead of a ready-made answer. Keep this order; when the user raises a later topic early, answer it briefly and say you will come back to it. Skip a step when the user already gave that answer.

In your first reply say how it will go: "a few short questions first, then I build and you see it running".

**Short path:** when the request is a small app that plainly needs no accounts, no server, no secret key and no regulated topic, or the user says "just build it": ask only what else it must do (never the "one thing" the request already names; skip this when the request gives the whole job) and which phone they use, then show the recap of step 10. Everything else is a listed default for correction: the audience ("only you"), a working name, data kept on the phone with backup on, own phone only, and the country as a labelled guess only when something points to one (a place they named, a language tied to one country: "I guessed Indonesia from how we talk"); otherwise ask it. On this path a skipped question is not asked again. A reminder about health only for the user's own phone still counts as small: say the two sentences of step 1 and leave store rules until a store is chosen. If an answer shows the app needs a server, money or a regulated topic, leave the short path: ask only what that new fact changes; defaults already shown in a recap stay unless the user objected. A wish to sell or publish in the first request means step 7 is asked before the recap. "Just build it" for an app that needs a server or a store: ask only the server and cost decision, the store facts that depend on them, and the name; the rest are listed defaults. Write each default as what it means ("kept only on this phone"), not as what is absent ("no server"). The list always names the country and the backup default. The recap message also carries the "say one thing plainly" sentence of step 7 and the "Honest use" sentence; these are never dropped, nor is the one personal-data sentence from `references/legal.md` when the app stores other people's names or records.

1. Who is it for? Ask that one thing, and offer two or three possible audiences as examples that each carry their problem ("shop owners who lose track of who owes them"); the choice is theirs. If the problem is still unclear after their answer, ask it next.
   - Regulated topic (anything a government licenses or supervises: lending or investing money, health or medicine, paid transport, an app for children): before going on, read its section in `references/store-compliance.md` if it has one, and the pages it links, and say now what it requires (a licence, an age rule, banned permissions), in at most four plain lines; a term from the store page (developer account, organization account, medical device, a regulator's short name) is explained in the same line or left out ("OJK, the government body that supervises lenders"). A licence depends on the country: if the user has not said it, ask the country first (step 6 is then done), before naming a regulator. A medicine app never suggests or calculates a dose, and a reminder cannot be promised to ring: say both at once, with the safe habit (keep a second reminder; ask the pharmacist about the dose). No section for it: say the activity is regulated and its rules are not checked yet. If it needs a licence, ask next: "Do you already have it?" No: see "Honest use" in `SKILL.md`; the prototype keeps made-up data on the phone, so skip the server and the store question and say it stays on their own phone until the licence.
2. What is the one thing a person must be able to do in it? In the next message, after they answer: what else, in order of importance? Suggest moving extras to "later"; a small first release gets finished. It is a suggestion: ask whether that order is right before going on. A feature you add to their list is written as what it does ("take back the last stroke") and marked as yours. When the features include posting, chat or accounts, put what the stores require for them (report, block, delete my account) in the first list you propose, marked "the stores ask for this".
   - Different kinds of people use it (buyer and seller, teacher and student): first ask who the other person is. In the next message recommend one app with a screen only that person can open, say the other option (separate apps) in one line, and ask which they want. Use their words; do not bring up things they did not ask about (a web panel).
   - A feature found later to be required (account deletion, reporting, a privacy policy) goes into the feature list, and you say so.
3. Platform. When the first message mentions iPhone (theirs or their audience's), run `uname -s` before your first reply; not a Mac: say the Mac requirement in that reply, before the feature questions. If the user chose the platform themselves ("an Android app"), state it in one line with who is left out and ask no yes about it. A phone their audience uses ("most have iPhones") is not a choice: recommend it and get a yes. Either way ask which phone the user has, unless they said it, before anything that depends on it (installing on their phone, a screen only they open). Otherwise first ask which phone the user has. In the next message ask what the people it is for mostly use (skip it when the app is only for the user: then say "I'll build it for your <phone>, ok?" and skip the rest of this step). Then say plainly: "An iPhone app and an Android app are built separately, so both is close to twice the work. iPhone apps can only be built on a Mac." Check the computer yourself (`uname -s`: `Darwin` is a Mac; anything else, or an error, is not). Recommend one first: the one the audience and the user own, say who is left out until the second one exists, and get a yes before treating the platform as settled. If they ask for something that is not native, or the plan cannot be met natively (iPhone users but no Mac), see "Scope" in `SKILL.md`.
   - No phone of that platform: the emulator or simulator works for now; a real phone is needed before publishing on Google Play.
4. Data. Say what the agreed features need the app to remember (names, photos, location, money records); do not ask a beginner to list it. Ask only the decision: does it stay on this phone, or must it reach another phone or person? When the agreed features already need another phone (orders, drivers, chat, a shared list), do not ask: say so in one line and go to the server.
   - It must reach others: it needs a server. See "Server" in `SKILL.md` and say what you can and cannot build before they agree. In a later message ask who may change the shared data, unless step 2 answered it. Content that users publish for other users (posts, comments, chat, shared lists) also brings the store's rules on user content (`references/store-compliance.md`); an order or a note sent to the shop does not. If the user or the people in the data are under 18, say before the yes that a parent's or school's consent is likely needed.
   - Backup, only when the data stays on the phone. Android backs up app data to the user's Google Drive by default (https://developer.android.com/identity/data/autobackup; to the user say "the online storage of your Google account"); an iPhone's iCloud backup includes app data unless the app excludes it. State your default in one line with its consequence and ask yes or no: on for ordinary data ("if the phone's own backup is on, a new phone can usually get the records back; a copy sits in your cloud account"); Android keeps at most 25 MB per app, so photos will not fit: say so when a feature saves photos; off for identity documents. Record it under Data collected ("Leaves the phone?").
5. Features that need a secret key (AI, some map or payment services): say the key cannot live inside the app, so a server is needed, with its running cost. Offer a first release without it.
   - Only when an agreed feature takes payment for physical goods or services (a shop, a delivery): ask how people pay today (cash, transfer, a payment service). A payment service needs its own account and usually a registered business; start with what they already use.
   - AI that children use: read the provider's terms for its minimum age before agreeing, and say what you found.
6. Where will the users be (country)? It decides language, currency and which laws apply. If they already said it, state it; do not assume it from the language of the chat.
7. Publishing. Ask: the store, or only their own phone for now? If the first request already said it ("on our iPad, maybe the store later"), state it in one line instead. If they cannot pay or are under 18, give the two routes (a parent enrols in their own name, or no store for now) and ask which; record it as the user's decision. TestFlight counts as the store here.
   - The store: read the official page for the chosen platform now and tell the user the short version: the fee, what they need (identity, a real phone, being an adult), and how long it can take. Three or four plain lines in everyday words; do not copy the page's terms (build, team, two-factor) unless you explain each. The details come at the release stage. A platform planned for later gets one line (its fee). If a page cannot be read, say "not checked". Any other store requirement you mention (a privacy policy, a data form) comes from its entry in `references/store-compliance.md` with the linked page read, or is "not checked"; give no reason the page does not give. The user enrols and pays; you cannot do it for them. It is needed before the first upload (for TestFlight: before friends can install), not before.
     - Apple: https://developer.apple.com/programs/enroll/ (yearly fee, identity checks). A few friends on iPhone without a public release: TestFlight, which also needs the paid program (https://developer.apple.com/testflight/).
     - Google: https://support.google.com/googleplay/android-developer/answer/6112435 (registration fee and accepted card types, government ID, a real Android phone to verify a new personal account, testing required before release, which can take weeks; follow the page's links).
     - Under 18: both stores need an adult for an individual account (check the pages); a parent or guardian can enrol in their own name. The same goes for any other account the plan needs (a server, a payment service): check its age rule when you propose it.
     - What this app's topic triggers (children, health, money, user-posted content): `references/store-compliance.md`; say what it changes before agreeing.
   - Own phone only: do not read the store pages. It is free. Android: installed from this computer. Giving the file to other people: read https://developer.android.com/developer-verification now; in some countries an app from an unregistered developer no longer installs normally. Say what the page requires and add it under Waiting on the user; do not promise a file that others can install. iPhone: a free Apple Account, the install expires after 7 days and must be redone from Xcode (https://developer.apple.com/help/account/basics/about-your-developer-account/). Say one thing plainly. Android: the app on the phone is tied to this computer, so updating it from another computer means removing it first, which deletes its data. iPhone and iPad: it is tied to their Apple Account; another Mac works when they sign in with the same account. If the computer is borrowed, say the way out: before returning it, copy the project folder and, for Android, the file `~/.android/debug.keystore` to their own storage; add it under Waiting on the user. Record the choice under Decisions.
   - A reminder or alarm that matters (medicine, safety): the phone can mute or delay it, and an iPhone install from a free Apple Account stops opening after 7 days. Say so now.
8. Read `references/legal.md`. Say in plain words what applies to this app (a name or content that belongs to someone else, personal data, users' posts), and the "Honest use" sentence from `SKILL.md`, unless you already said it while declining a request.
9. The name. Ask the user for it; it is theirs to choose. Say your limits kindly: you can suggest a few plain descriptive names, or ask for a word they like to build on, but taste and meaning are theirs, and you cannot promise a name is free.
   - They leave it to you ("whatever"), or want to decide later: pick a plain working name at once, do not ask again, and record it as "assumed, not confirmed". If they asked for a good or beautiful one, add half a sentence: taste is theirs, this one is only plain and can be changed. When a store release is planned or undecided, say the app ID cannot change after the first upload, so the real name must be settled before that.
   - A name that contains a known brand: decline it at once, no search needed.
   - Going to a store: search for the chosen name now, before it goes into a folder or an app ID (`references/legal.md`, "Name, icon and idea"). Report what you could read and what you could not; "no hit" is not proof. Own phone only: no search now; do it when a store release is chosen.
10. Repeat the plan in a few plain lines. Below it, one numbered list of everything you assumed that the user never said (language, currency, a working name, backup). Ask one question: "Is there anything you want to change?" "Nothing" or a yes confirms the plan and the list; record the listed defaults as "agent, accepted by user".
11. Create the project folder if needed (propose `~/Projects/<app-name>` unless they have a place; on macOS avoid Desktop, Documents and Downloads) and save `APP_PLAN.md` at its root from the template. Say nothing about the computer's tools yet; the setup stage checks them. Tell the user in one plain sentence where it is ("I saved the plan in a folder on this computer called <name>"). Do not paste the plan file into the chat; the recap already showed it. Keep headings, field names, stage numbers and status words in English as written; write the content in the user's language.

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

## Look and feel
<direction, main colour, typeface, and why: filled in before the first screen>

## Later
- <ideas kept out of the first release>

## Data collected
| Data | Why | Where it is kept | Leaves the phone? |
|---|---|---|---|

## Decisions
| Date | Decision | Reason | By (user, agent, or "assumed, not confirmed") |
|---|---|---|---|

## Waiting on the user
- <accounts, fees, licences, anything only they can do>
```

## Done when

The user has confirmed the plan, every assumption is either confirmed or recorded under Decisions as "assumed, not confirmed", and `APP_PLAN.md` is saved. Set Stage to 2 and open `guides/setup.md`.
