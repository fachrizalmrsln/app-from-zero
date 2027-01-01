# Legal and copyright

Plain checks so the app does not use what the user has no right to use. This is not legal advice: say so, and for money, health, children or a dispute, tell the user to ask a lawyer. Read the linked official page before stating a rule; a page you cannot read means "not checked". Do not name a law by title or number in the chat before you have read its page in this conversation and know the users' country; until then describe the risk in general words. Laws differ by country: ask where the users are; for a country not listed here, find its law on an official page before stating a rule. Never guarantee that something is legal or that a store will approve it: say what you checked and what you did not.

## What this skill will not help with

Anything taken without the right to it: other people's images, icons, fonts, sounds, code or text; another app's name, icon or look; data about people that was scraped, bought, leaked or collected without consent; pirated content; leaked keys or accounts. Decline that part, say the risk in plain words (the store removes the app, the owner can make a legal claim, the people whose data it is can be harmed), and offer the legal route below. The user should hear this once at the idea stage and again when an asset or outside data is added.

## Name, icon and idea

- Do not copy another app's name, icon, screens or texts, or a brand, character or public figure. An idea can be similar; its expression and branding must be the user's own.
- Before settling a name, search both stores and a trademark database (Indonesia: https://pdki-indonesia.dgip.go.id/ ; international: https://branddb.wipo.int/). No hit is not proof that the name is free: say so, and that you cannot promise a name is safe to use. Stores: search the name on https://play.google.com/store/search?c=apps&q=<name> and https://itunes.apple.com/search?entity=software&country=<two-letter country>&term=<name> (both, so a later second platform does not collide). A store page that shows no readable titles is "not checked", not "not found". The trademark sites often show nothing to a fetch tool: then say "not checked", give the user the link and tell them what to type and what to tell you. Choosing a name with taste and meaning is the user's; you may suggest plain descriptive ones.
- Store rules: https://developer.apple.com/app-store/review/guidelines/ (4.1 Copycats, 5.2 Intellectual Property), https://support.google.com/googleplay/android-developer/answer/9888374 (impersonation), https://support.google.com/googleplay/android-developer/answer/9888072 (intellectual property).

## Images, fonts, sounds, code and text

- Use only what the user made, or what has a licence that allows use in an app. "Found on the internet" and "free to download" are not licences.
- Record each outside asset in `ASSETS.md` at the project root: file, source address, licence, attribution text. Unknown origin: do not add it.
- Platform icon sets have their own terms: read them before using one in the app icon or logo (https://developer.apple.com/sf-symbols/, https://developers.google.com/fonts/docs/material_symbols).
- Libraries: check the licence before adding one (`dependencies.md`, "Licences"). Where it requires attribution, add a licences screen in the app (Android: https://developers.google.com/android/guides/opensource).
- Do not paste code or text from a site or another app without a licence that allows it. Copied open-source code keeps its licence and notice; some licences (GPL, AGPL) require publishing your own source; no licence means do not copy (`dependencies.md`, "Licences"). Generated images and text can resemble protected work: tell the user, and check the tool's terms for commercial use.

## Personal data

- Data about people must come from those people, with their knowledge, or from a source that has the right to share it. A scraped, bought or leaked list is not such a source: do not import it.
- Applies when the app stores or sends data about people. Say in one sentence what it means: collect only what a feature needs, say why, allow deletion, protect it.
- Indonesia: UU 27/2022 Pelindungan Data Pribadi https://peraturan.bpk.go.id/Details/229798/uu-no-27-tahun-2022
- Users in the EU: GDPR https://eur-lex.europa.eu/eli/reg/2016/679/oj
- Users who are children, anywhere: expect a parent's or school's consent to be needed; check the country's law.
- Children in the US: COPPA https://www.ecfr.gov/current/title-16/chapter-I/subchapter-C/part-312
- The store forms and privacy policy are in `store-compliance.md` and `guides/release.md`.

## Users' content

An app where people post things needs terms of use, a way to report and remove content, including copyright complaints, and blocking (`store-compliance.md`, "Detect user-generated content").
