# Store compliance

Open the linked official page for every item you report; rules, lists, limits and dates change, so none are fixed here. No web access: say the rules were **not checked**. Many rules differ by country or storefront (payments especially). This is not legal advice.

Console and App Store Connect answers are not in the repo. Report what the code implies and ask the developer to compare. Severity: **Critical** = near-certain rejection, **High** = likely rejection or removal, **Medium** = declaration may not match the code.

## Android

### Privacy and data
- **Data safety form** (Medium): list every SDK in `./gradlew :app:dependencies --configuration releaseRuntimeClasspath` and every network call that sends user data; hand the developer that list to compare with the form. Data processed only on device is not "collected". Trap: SDK data counts too; on-device transfer to another app can still be "sharing". https://support.google.com/googleplay/android-developer/answer/10787469
- **Privacy policy** (Critical if absent): needs a link in the app and on the listing, even with no sensitive data. Grep `privacy` in `res/`, Compose screens and settings. Trap: URL may come from remote config. https://support.google.com/googleplay/android-developer/answer/9859455
- **Prominent disclosure** (High): collection users would not expect (background, app list, contacts upload) needs an in-app disclosure and affirmative consent before the permission request. https://support.google.com/googleplay/android-developer/answer/10144311
- **Account deletion** (Critical): if the app or a linked flow creates accounts, it needs an in-app deletion path **and** a web link that works without reinstalling. Grep `createUserWith|signUp|register` then `deleteAccount|delete.*account`. Deactivation is not deletion. Ask for the web URL; it lives in Play Console. https://support.google.com/googleplay/android-developer/answer/13327111

### Permissions
Read the **merged** manifest (`apkanalyzer manifest print app.apk`, or the Merged Manifest tab in Android Studio): libraries add permissions. Remove one with `tools:node="remove"` only after checking the library works without it. Lint: `QueryAllPackagesPermission`, `BackgroundLocationPolicy`.
- **SMS / call log** (Critical): `_SMS`, `_CALL_LOG`, `_MMS`, `_WAP_PUSH`. Allowed for default handlers and listed exceptions. Fix: SMS Retriever or intents.
- **Background location** (High): `ACCESS_BACKGROUND_LOCATION` needs core-feature justification and a Console declaration.
- **All files access** (High): `MANAGE_EXTERNAL_STORAGE`. Fix: Storage Access Framework or MediaStore.
- **Also restricted** (High): `QUERY_ALL_PACKAGES`, `REQUEST_INSTALL_PACKAGES`, `READ_MEDIA_IMAGES`/`VIDEO` (fix: Photo Picker), broad contacts (fix: Contact Picker).
- Policy: https://support.google.com/googleplay/android-developer/answer/9888170 , https://support.google.com/googleplay/android-developer/answer/10208820 and https://support.google.com/googleplay/android-developer/answer/14115180
- Trap: a permission with `maxSdkVersion`, or in a `debug`/flavor manifest not shipped to Play.

### Technical requirements
- **Target API** (Critical): compare `targetSdk` (also in the version catalog or convention plugins) with the current page. Lint `ExpiredTargetSdkVersion`, `OldTargetApi`. Form factors differ. https://support.google.com/googleplay/android-developer/answer/11926878
- **Foreground services** (High): every FGS `<service>` needs `android:foregroundServiceType`, the matching `FOREGROUND_SERVICE_*` permission, its runtime prerequisites, and a Console declaration. Lint `ForegroundServiceType`, `ForegroundServicePermission`. `specialUse` also needs a `<property>` explaining it. https://developer.android.com/develop/background-work/services/fgs/service-types and https://support.google.com/googleplay/android-developer/answer/13392821
- **16 KB page size** (Critical when required): only apps with `.so` files, including from SDKs. Lint `Aligned16KB`. On a built APK: `zipalign -c -P 16 -v 4 app.apk`, and `llvm-objdump -p lib.so | grep LOAD` must show `align 2**14` or higher. Fix: recent AGP and NDK, updated SDKs (versions on the page). Trap: pure Kotlin/Java apps already comply. https://developer.android.com/guide/practices/page-sizes

### Payments
- **Play Billing** (Critical): digital goods, subscriptions and unlocks need Play Billing. Grep for payment SDKs (`stripe|midtrans|xendit|paypal|razorpay|braintree`) and external checkout URLs, then check **what is sold**. Trap: physical goods and services, peer-to-peer payments and bill payments are exempt; some countries offer alternative billing programs. https://support.google.com/googleplay/android-developer/answer/9858738

## iOS

Guideline numbers refer to https://developer.apple.com/app-store/review/guidelines/

### Privacy manifest and labels
- **Required reason APIs** (Critical): a `PrivacyInfo.xcprivacy` in the target must list, under `NSPrivacyAccessedAPITypes`, each category used with an approved reason code. Grep:
  - UserDefaults: `UserDefaults|@AppStorage`
  - FileTimestamp: `creationDate|modificationDate|fileModificationDate|contentModificationDateKey|creationDateKey|getattrlist|\bf?l?stat(at)?\(`
  - SystemBootTime: `systemUptime|mach_absolute_time`
  - DiskSpace: `volume(Available|Total)Capacity|systemFreeSize|systemSize|f?statv?fs\(`
  - ActiveKeyboards: `activeInputModes`
  Pick the reason code that matches the real use from https://developer.apple.com/documentation/bundleresources/describing-use-of-required-reason-api . Trap: check the file has target membership; a model property named `creationDate` is not the API; SDKs declare their own use in their own manifest.
- **Listed third-party SDKs** (Critical): compare `Package.resolved` / `Podfile.lock` with https://developer.apple.com/support/third-party-SDK-requirements/ ; listed SDKs need a manifest, and a signature when shipped as binaries.
- **App Privacy labels** (Medium): list SDKs and data sent off device for the developer to compare with App Store Connect, and check `NSPrivacyCollectedDataTypes` agrees. Trap: on-device-only data is not "collected". https://developer.apple.com/app-store/app-privacy-details/
- **App Tracking Transparency** (Critical): tracking across other companies' apps/sites (ad SDKs, `advertisingIdentifier`, data brokers) needs `NSUserTrackingUsageDescription` and `requestTrackingAuthorization` before tracking; `NSPrivacyTracking`/`NSPrivacyTrackingDomains` must match (5.1.2). Trap: first-party analytics alone is not tracking. https://developer.apple.com/documentation/apptrackingtransparency
- **Usage strings** (Critical): each protected API (camera, mic, photos, location, contacts, Bluetooth, Face ID, ...) needs its `NS*UsageDescription`. Look in `Info.plist`, `INFOPLIST_KEY_*` in `project.pbxproj`/`.xcconfig`, and `InfoPlist.xcstrings` before reporting one missing. Vague or empty text is High. https://developer.apple.com/documentation/uikit/requesting-access-to-protected-resources

### Accounts, login, payments
- **Account deletion** (Critical, 5.1.1(v)): account creation requires in-app initiation of full deletion; a direct link to a web page to finish is allowed, deactivation only is not. Sign in with Apple tokens must be revoked. https://developer.apple.com/support/offering-account-deletion-in-your-app/
- **Login services** (Critical, 4.8): a third-party or social login for the primary account requires an equivalent option that limits data to name and email, allows hiding the email, and does no ad tracking without consent (Sign in with Apple qualifies). Trap: exemptions include own-account-only, enterprise/education, government ID, and clients of that third-party service.
- **Login wall** (High, 5.1.1(v)): no forced account when the app has no significant account features. Review needs a demo account (2.1).
- **In-App Purchase** (Critical, 3.1.1): digital unlocks, subscriptions and currency use StoreKit; grep for payment SDKs, license codes and checkout URLs. Trap: physical goods/services and real-time one-to-one services must or may use other payment (3.1.3); external links are allowed on the US storefront and under entitlements in some regions (3.1.1(a)). Subscriptions must state what the price buys (3.1.2).
- **Privacy policy** (Critical if absent, 5.1.1(i)): linked in the app and in App Store Connect; it must cover retention and deletion.
- **User-generated content** (High, 1.2): needs filtering, reporting, blocking and published contact.
