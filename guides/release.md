# Stage 5: Release

## When

The first-release features are `done` and the check stage has no open Critical or High finding the user has not accepted. Also when the user asks to release or submit an existing app.

## Steps

You prepare everything. Only the user creates accounts, pays, types passwords, accepts agreements, uploads builds and presses submit, rollout or publish. Send their clicks one screen at a time; if a label does not match, ask for a screenshot.

### 1. Before anything else

If `APP_PLAN.md` lists anything as "blocks release" under Waiting on the user (a missing licence), stop and say so; do not prepare a release.

Open `references/store-compliance.md`, read the official pages now and fix or report what applies, under the approval gate. If the check stage was skipped, say security and stability were not audited, and offer it. No `APP_PLAN.md`: skip plan updates.

### 2. Developer account

The user enrols, using the pages in `guides/idea.md`. Identity checks take time, so start now. Note what is waiting under "Waiting on the user".

### 3. Signing key and backup

- First ask: has this app ever been uploaded to Google Play? If yes, use the existing keystore and never Create new. Keystore or password lost: with Play App Signing, the user requests an upload key reset (https://support.google.com/googleplay/android-developer/answer/9842756). Without it, the published app cannot be updated; say so plainly.
- Android, new app (https://developer.android.com/studio/publish/app-signing): Build > Generate Signed Bundle/APK > Android App Bundle > Create new. The user chooses and types the passwords. Keep the `.jks` file outside the project folder, and never put passwords in a tracked file or in chat.
- Without Android Studio: the user runs `keytool -genkeypair -v -keystore <outside project>/upload.jks -alias upload -keyalg RSA -keysize 2048 -validity 10000` and types the passwords. Before the user writes `keystore.properties` (path, alias, passwords), add it and `*.jks` to `.gitignore` and confirm with `git check-ignore -v keystore.properties`. Never read or print it. The `signingConfig` reads that file; `./gradlew bundleRelease` makes the bundle.
- The user backs up the `.jks` file and passwords in two places outside git (for example a password manager and an external drive). Explain: with Play App Signing this is the upload key; if lost, a reset can be requested and updates wait. An app signing key you manage yourself cannot be recovered.
- iOS: in Xcode the user picks their team under Signing & Capabilities, with automatic signing. Protect the Apple Account and its recovery methods. Any downloaded key or certificate file gets the same backup.

### 4. Version and release build

Set the version the user sees and a build number never uploaded before (`versionName`/`versionCode`, `MARKETING_VERSION`/`CURRENT_PROJECT_VERSION`). Run the tests, then try a release build: shrinking can break what debug builds never showed. Never uninstall an app or clear its data to make an install work (`guides/maintain.md`, step 3).

- Android: the signed bundle (`.aab`) from step 3 is for upload; it cannot be installed directly. To try the release build, generate a signed APK with the same key and install it on an emulator or a phone that does not have the app, or use Internal testing.
- iOS (https://developer.apple.com/documentation/xcode/distributing-your-app-for-beta-testing-and-releases): Product > Archive, then in the Organizer Validate App. The user clicks Distribute App to upload. Try the release build through TestFlight.
- Before each upload, check `git status --short` for secrets, commit and record the commit hash and build number under Decisions in `APP_PLAN.md` (no plan: tell the user both).
- Keep the R8 `mapping.txt` and the Xcode archive of every released build, outside git.

### 5. Assets and texts

- Icon in the project (iOS: 1024 px); screenshots taken from the real app, without personal data.
- iOS needs iPad screenshots if the app runs on iPad: provide them, or set the target to iPhone only. A Support URL with real contact information is required.
- Read current sizes and limits: https://support.google.com/googleplay/android-developer/answer/9866151 (icon, feature graphic, screenshots) and https://developer.apple.com/help/app-store-connect/reference/app-information/screenshot-specifications
- Draft name, descriptions, keywords, release notes and support contact for the user to correct. Claim only what the app does.

### 6. Privacy policy and forms

- Run `references/legal.md` on the app: name and icon, origin of every asset (`ASSETS.md`), library attribution, personal data law. List what is unknown as "not checked".
- Draft the policy from "Data collected" and from the SDKs and network calls in the code: what, why, who receives it, how long, how to delete, contact. The user checks it and publishes it at a public web address (a web page, not a PDF). Suggest a free static host (for example GitHub Pages); the user creates the account and publishes. Add the link in the app too.
- Google: Monitor and improve > Policy and programs > App content (privacy policy, Data safety, ads, sign-in details, target audience, content rating, permissions).
- Apple: App Privacy (policy URL and data answers) and App Information > Age Ratings.
- Every app on Google Play: the Health apps declaration, health features or not. Health or medicine apps: also Apple's regulated medical device status (`references/store-compliance.md`). The user answers.
- Give a suggested answer for every question, with one line of evidence from the code. The user confirms; it is their legal statement.
- If the app has a login, the user gives reviewers a working test account.
- Personal details can become public. Apple asks for EU Digital Services Act trader status; a trader's address, phone and email show in EU stores (https://developer.apple.com/help/app-store-connect/manage-compliance-information/manage-european-union-digital-services-act-trader-requirements). Only the user decides and answers. On Google, check what is shown (developer name, contact details, an address for paid apps): https://support.google.com/googleplay/android-developer/answer/13634081

### 7. Create the app and test

- Google: Play Console > Create app (the package name is permanent). Upload to Test and release > Testing > Internal testing first. New personal accounts must pass a closed test and then apply for production access; read the current tester count and duration and help the user recruit early: https://support.google.com/googleplay/android-developer/answer/14151465
- Apple: App Store Connect > Apps > + > New App, the user uploads the build, then TestFlight. External testers may need a beta review: https://developer.apple.com/help/app-store-connect/test-a-beta-version/testflight-overview

Fix what testers report, raise the build number, and the user uploads again.

### 8. The user submits

Hand over one checklist: what is prepared, what to click, what is "not checked".

Ask first: when should it become public?

- Google, first release: complete Grow users > Store presence > Store listings; choose countries under Test and release > Production > Countries / regions (https://support.google.com/googleplay/android-developer/answer/7550024); Create new release and add the bundle; Start rollout to production; then Publishing overview > Send for review: https://support.google.com/googleplay/android-developer/answer/9859348. Confirm each label on screen. A first release cannot be held by Managed publishing, so it goes public once approved.
- Google, updates: the user can turn on Managed publishing before sending, then press Publish changes when ready: https://support.google.com/googleplay/android-developer/answer/9859654
- Apple: under App Store Version Release choose manual or automatic (https://developer.apple.com/help/app-store-connect/manage-your-apps-availability/select-an-app-store-version-release-option), pick the build, Add for Review, then Submit for Review: https://developer.apple.com/help/app-store-connect/manage-submissions-to-app-review/submit-an-app

Review time varies; approval is never guaranteed.

### 9. If rejected

Ask for the exact message. Quote the rule from the official page and say in plain words what it means. Fix, raise the build number, resubmit, or draft a reply. If the reviewer seems wrong, draft an appeal; the user sends it. Apple: https://developer.apple.com/distribute/app-review/ Google: https://support.google.com/googleplay/android-developer/answer/9899142

## Done when

The user has submitted and the store shows the version. Before that, say "ready for you to submit", with the remaining clicks listed. While it is in review, keep Stage 5 and write "in review" in `APP_PLAN.md`; a rejection goes to step 9. Only when the version is live: tag the commit recorded in step 4 locally (not a later one), and set Stage to 6.
