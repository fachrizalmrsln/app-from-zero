# Stage 6: Maintain

## When

The app is released, or has real users on testing tracks, and needs a fix, an update, or a change forced by a store or OS rule.

## Steps

### 1. Find out what is wrong

- Ask what the user saw or was told: store reviews, tester messages, console emails.
- Crashes on Android: Play Console > Monitor and improve > Android vitals > Crashes and ANRs.
- Crashes on iOS: Xcode > Window > Organizer > Crashes (only users who share diagnostics appear). TestFlight feedback is there too.
- The user copies the report to you, or signs in and shows it. Remove personal data before quoting it anywhere. Empty reports do not prove there are no crashes.
- Keep what makes a report readable for each release: the R8 `mapping.txt` and the Xcode archive (dSYM). Keep them out of git, with the backups.
- A crash reporting SDK is a third-party service: ask first, then update the privacy policy and forms.

### 2. Fix or add

Start from the released code and make sure it builds before changing it. Reproduce the problem, or say you could not and that the fix is likely, not proven. Fix only what is needed. A new feature goes through `guides/build.md`; add it to `APP_PLAN.md` first. Without `APP_PLAN.md`, the approval gate applies.

### 3. Protect users' data

An update installs over the old version. Whatever that version saved (database, settings, files, login) must still open.

- Android, Room: raise the database version, export the schema, and use an auto or manual `Migration`. Never add any `fallbackToDestructiveMigration*` call: it deletes the data. If the code already has one, report it before releasing. https://developer.android.com/training/data-storage/room/migrating-db-versions
- iOS, SwiftData: keep each released model as a `VersionedSchema` and connect them with a `SchemaMigrationPlan`. https://developer.apple.com/documentation/swiftdata/schemamigrationplan
- Other storage (Core Data, DataStore, `UserDefaults`, files): read old keys and formats, or convert them once.
- Server data: old app versions stay installed, so server changes must not break them.
- **Never uninstall the app from the user's phone or clear its data to make an install work.** On a signature mismatch or downgrade error, stop and say why. Uninstall only after the user's yes, having said which data will be lost.
- Test the upgrade on an emulator, simulator or spare device: build the old release tag with the same debug key, install, enter sample data, install the new build over it, and check the data.
- The store-signed upgrade path is tested through Internal testing or TestFlight: install the released version, then update.
- If you could not test it, say "upgrade not checked" before the user ships.

### 4. Follow rule changes

At each update, and when a store email arrives, read the current requirements, including target or SDK levels and dates:

- Apple: https://developer.apple.com/news/upcoming-requirements/
- Google: https://support.google.com/googleplay/android-developer/answer/11926878 and messages in Play Console
- Everything else: `references/store-compliance.md`

A page you cannot read is "not checked". Say what must change, by when according to the page, and what happens to the app if it does not.

Update libraries and tools only for a reason (security, a store rule, a needed fix), one step at a time, with build and tests between. The user renews paid memberships and accepts new agreements; remind them, as an expired one can stop releases.

### 5. Release the update

Follow `guides/release.md` from step 4: same package name or bundle ID, same signing, higher build number, short honest release notes. Update screenshots, privacy policy and forms if behaviour or data changed.

For a risky change, suggest Google's staged rollout or Apple's phased release, then watch crashes before widening. A bad release is normally fixed by shipping a newer build, not by returning to the old one.

## Done when

The change builds, tests pass, the user has seen it work, the upgrade from the released version keeps their data, and the user has released it. Otherwise say which of these is missing. Update `APP_PLAN.md`, and commit. Only when the version is live, tag locally the commit recorded at upload (`guides/release.md`, step 4).
