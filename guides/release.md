# Stage 5: Release

## When

The first-release features are `done` and the check stage has no open Critical or High finding the user has not accepted. Also when the user asks to release or submit an existing app.

## Steps

You prepare everything. Only the user creates accounts, pays, types passwords, accepts agreements and presses submit, rollout or publish. Send their clicks one screen at a time; if a label does not match, ask for a screenshot.

### 1. Before anything else

Open `references/store-compliance.md`, read the official pages now and fix or report what applies, under the approval gate. If the check stage was skipped, say security and stability were not audited, and offer it. No `APP_PLAN.md`: skip plan updates.

### 2. Developer account

The user enrols, using the pages in `guides/idea.md`. Identity checks take time, so start now. Note what is waiting under "Waiting on the user".

### 3. Signing key and backup

- Android (https://developer.android.com/studio/publish/app-signing): Build > Generate Signed Bundle/APK > Android App Bundle > Create new. The user chooses and types the passwords. Keep the `.jks` file outside the project folder, and never put passwords in a tracked file or in chat.
- The user backs up the `.jks` file and passwords in two places outside git (for example a password manager and an external drive). Explain: with Play App Signing this is the upload key; if lost, a reset can be requested and updates wait. An app signing key you manage yourself cannot be recovered.
- iOS: in Xcode the user picks their team under Signing & Capabilities, with automatic signing. Protect the Apple Account and its recovery methods. Any downloaded key or certificate file gets the same backup.

### 4. Version and release build

Set the version the user sees and a build number never uploaded before (`versionName`/`versionCode`, `MARKETING_VERSION`/`CURRENT_PROJECT_VERSION`). Run the tests, then try the release build on a real phone: shrinking can break what debug builds never showed.

- Android: the signed bundle from step 3.
- iOS (https://developer.apple.com/documentation/xcode/distributing-your-app-for-beta-testing-and-releases): Product > Archive, then in the Organizer Validate App and Distribute App.

### 5. Assets and texts

- Icon in the project; screenshots taken from the real app, without personal data.
- Read current sizes and limits: https://support.google.com/googleplay/android-developer/answer/9866151 (icon, feature graphic, screenshots) and https://developer.apple.com/help/app-store-connect/reference/app-information/screenshot-specifications
- Draft name, descriptions, keywords, release notes and support contact for the user to correct. Claim only what the app does.

### 6. Privacy policy and forms

- Draft the policy from "Data collected" and from the SDKs and network calls in the code: what, why, who receives it, how long, how to delete, contact. The user checks it and hosts it at a public web address (a web page, not a PDF). Add the link in the app too.
- Google: Monitor and improve > Policy and programs > App content (privacy policy, Data safety, ads, sign-in details, target audience, content rating, permissions).
- Apple: App Privacy (policy URL and data answers) and App Information > Age Ratings.
- Give a suggested answer for every question, with one line of evidence from the code. The user confirms; it is their legal statement.
- If the app has a login, the user gives reviewers a working test account.

### 7. Create the app and test

- Google: Play Console > Create app (the package name is permanent). Upload to Test and release > Testing > Internal testing first. New personal accounts must pass a closed test and then apply for production access; read the current tester count and duration and help the user recruit early: https://support.google.com/googleplay/android-developer/answer/14151465
- Apple: App Store Connect > Apps > + > New App, upload the build, then TestFlight. External testers may need a beta review: https://developer.apple.com/help/app-store-connect/test-a-beta-version/testflight-overview

Fix what testers report, raise the build number, upload again.

### 8. The user submits

Hand over one checklist: what is prepared, what to click, what is "not checked".

- Google: the Production release, then Publishing overview > Send for review: https://support.google.com/googleplay/android-developer/answer/9859348
- Apple: pick the build, Add for Review, then Submit for Review: https://developer.apple.com/help/app-store-connect/manage-submissions-to-app-review/submit-an-app

Review time varies; approval is never guaranteed.

### 9. If rejected

Ask for the exact message. Quote the rule from the official page and say in plain words what it means. Fix, raise the build number, resubmit, or draft a reply. If the reviewer seems wrong, draft an appeal; the user sends it. Apple: https://developer.apple.com/distribute/app-review/ Google: https://support.google.com/googleplay/android-developer/answer/9899142

## Done when

The user has submitted and the store shows the version in review or live. Before that, say "ready for you to submit", with the remaining clicks listed. Commit, tag the released version locally, and set Stage to 6.
