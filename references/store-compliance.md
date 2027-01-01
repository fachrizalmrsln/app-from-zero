# Store compliance

Open the linked official page for every item you report; rules, lists, limits and dates change, so none are fixed here. Items citing a guideline number use the Review Guidelines page. Long pages may need more than one fetch: read to the relevant section before judging. No web access, or a page that returns only a title or an answer from general knowledge: say those rules were **not checked**. `developer.apple.com/documentation/<path>` pages need script; fetch `https://developer.apple.com/tutorials/data/documentation/<path>.json` instead. Many rules differ by country or storefront (payments especially). This is not legal advice.

Console and App Store Connect answers are not in the repo. Report what the code implies and ask the developer to compare. Severity: **Critical** = near-certain rejection, **High** = likely rejection or removal, **Medium** = declaration may not match the code.

## Both platforms

- **Detect user-generated content**: any collection or endpoint that one user writes and another reads, private groups included (rules file, queries, shared screens). Then grep the rules file and UI with `-i` for a report and a block action (`report|abuse|flag|block`) and read the hits.

### Health and medicine apps
Applies to anything about symptoms, medicines, doses, measurements, fitness or mental health.

- iOS 1.4.1 (High): accuracy claims need disclosed data and method; sensor-only blood pressure, temperature, glucose, oxygen or x-ray claims are not permitted; remind users to check with a doctor.
- iOS 1.4.2 (Critical): drug dosage calculators only from the manufacturer, a hospital, university, insurer, pharmacy or other approved entity, or with regulator approval.
- iOS 5.1.3 (High): no advertising or data mining use of health data; no false data written to HealthKit; no personal health information in iCloud; human research needs consent and ethics approval.
- iOS regulated medical device status: apps available in the EU/EEA, UK or US, in Health & Fitness or Medical (or with frequent medical content in the age rating), declare it in App Store Connect. https://developer.apple.com/help/app-store-connect/manage-app-information/declare-regulated-medical-device-status/
- Play health policy (High): a non-regulated app states in its description that it is not a medical device and does not diagnose, treat, cure or prevent, and reminds users to consult a professional; a privacy policy link in Console and in the app. https://support.google.com/googleplay/android-developer/answer/16679511

### Finance apps
Applies to anything about money: bookkeeping, budgets, loans, investing, payments, crypto.

- Play financial features declaration (Medium): required for every app, with or without financial features (App content page). https://support.google.com/googleplay/android-developer/answer/13849271
- Play Financial Services policy (High): loans, investing, crypto and similar services have licence, disclosure and country rules; a bookkeeping or budget app that moves no money states that in the declaration. Read the page for the app's case. https://support.google.com/googleplay/android-developer/answer/9876821
- Personal loan apps (Critical): on that page, check the licence proof per country (Indonesia included), the permissions loan apps may not use (contacts, photos, location and others: banned now, not "upcoming"), the minimum repayment period, the cost disclosure, and whether an organization account is required. No licence means no release.
- iOS 3.2.1(viii) (High): trading, investing and money management apps come from the financial institution that performs the service. iOS 3.2.2(x) (High): loan apps disclose terms and respect the rate and repayment limits. Read both on the Review Guidelines page.
- Money records are sensitive: see `security.md` and `legal.md` ("Personal data").

## Android

### Privacy and data
- **Health apps declaration** (Medium): required for every published app, health features or not, including closed, open and production tracks (App content page). https://support.google.com/googleplay/android-developer/answer/14738291
- **SDK policy issues** (Critical if blocking): Lint `PlaySdkIndexNonCompliant`; see dependencies.md.
- **Data safety form** (Medium): list every SDK in `./gradlew :app:dependencies --configuration releaseRuntimeClasspath` and every network call that sends user data; hand the developer that list to compare with the form. Data processed only on device is not "collected". Trap: SDK data counts too; on-device transfer to another app can still be "sharing". https://support.google.com/googleplay/android-developer/answer/10787469
- **Privacy policy** (Critical if absent): needs a link in the app and on the listing, even with no sensitive data. Grep `privacy` in `res/`, Compose screens and settings. Trap: URL may come from remote config. https://support.google.com/googleplay/android-developer/answer/9859455
- **Prominent disclosure** (High): collection users would not expect (background, app list, contacts upload) needs an in-app disclosure and affirmative consent before the permission request. https://support.google.com/googleplay/android-developer/answer/10144311
- **Account deletion** (Critical): if the app or a linked flow creates accounts, it needs an in-app deletion path **and** a web link that works without reinstalling. Deactivation is not deletion. Ask for the web URL; it lives in Play Console. Find account creation with `grep -rniE` `createUserWith|createAccount|signUp|signInWithCredential|\bregister(User|Account)`. Find deletion with `deleteAccount|delete.*account|user(!!|[?!])?\.delete[[:space:]]*[({]`. https://support.google.com/googleplay/android-developer/answer/13327111
- **User-generated content** (High): needs terms accepted before posting, moderation, and in-app reporting and blocking of objectionable content and users. Blocking is explicit for public UGC and 1:1 interaction (messaging, tagging, mentioning); for apps identifying a specified set of users (verification or offline registration, such as a school or company) the policy names only reporting, unless they have 1:1 interaction. An invite code alone may not qualify: state which case you applied. https://support.google.com/googleplay/android-developer/answer/9876937
- **Advertising ID** (Medium): check the merged manifest for `com.google.android.gms.permission.AD_ID` (SDKs add it). Apps targeting Android 13+ need it to read the ID; remove it if unused, and the Console declaration must match. Families rules apply to child apps: apps solely for children do not request `AD_ID` or send the ID; mixed-audience apps do not send it for children or users of unknown age. https://support.google.com/googleplay/android-developer/answer/6048248 https://support.google.com/googleplay/android-developer/answer/9893335

### Permissions
Read the **merged** manifest (`apkanalyzer manifest print app.apk`, or the Merged Manifest tab in Android Studio): libraries add permissions. Remove one with `tools:node="remove"` only after checking the library works without it. Lint: `QueryAllPackagesPermission`, `BackgroundLocationPolicy` (only with the `com.google.play.policy.insights:insights-lint` dependency).
- **SMS / call log** (Critical): `_SMS`, `_CALL_LOG`, `_MMS`, `_WAP_PUSH`. Allowed for default handlers and listed exceptions. Fix: SMS Retriever or intents. https://support.google.com/googleplay/android-developer/answer/10208820
- **Background location** (High): `ACCESS_BACKGROUND_LOCATION` needs core-feature justification and a Console declaration. https://support.google.com/googleplay/android-developer/answer/9799150
- **All files access** (High): `MANAGE_EXTERNAL_STORAGE`. Fix: Storage Access Framework or MediaStore. https://support.google.com/googleplay/android-developer/answer/10467955
- **Also restricted** (High): `QUERY_ALL_PACKAGES`, `REQUEST_INSTALL_PACKAGES`, `READ_MEDIA_IMAGES`/`VIDEO` (fix: Photo Picker). https://support.google.com/googleplay/android-developer/answer/16558241 https://support.google.com/googleplay/android-developer/answer/10158779 https://support.google.com/googleplay/android-developer/answer/12085295
- **Upcoming restrictions** (Medium until in force): broad contacts (`READ_CONTACTS`, `MANAGE_CONTACTS`; fix: Contact Picker or contact intents) and local network (`ACCESS_LOCAL_NETWORK`; fix: device pickers), for apps targeting newer Android. Read the effective date and target on the page. https://support.google.com/googleplay/android-developer/answer/16935362
- **Declaration or core-use limits** (High): `BIND_ACCESSIBILITY_SERVICE` (disclosure and declaration), `USE_EXACT_ALARM` (alarm, timer, calendar apps only; otherwise `SCHEDULE_EXACT_ALARM`), `USE_FULL_SCREEN_INTENT`, `VpnService` (core VPN use, listed on the store), `android.permission.health.*` and `BODY_SENSORS` (approved health use cases). https://support.google.com/googleplay/android-developer/answer/16558241 https://support.google.com/googleplay/android-developer/answer/10964491 https://support.google.com/googleplay/android-developer/answer/13392821 https://support.google.com/googleplay/android-developer/answer/12564964 https://support.google.com/googleplay/android-developer/answer/12991134
- Overview policy (check for newer restrictions): https://support.google.com/googleplay/android-developer/answer/16558241
- Trap: a permission with `maxSdkVersion`, or in a `debug`/flavor manifest not shipped to Play.

### Technical requirements
- **Upload blockers** (Critical): no `android:icon` or `android:label` on `<application>`; `versionCode` missing, not higher than the last upload, or above the maximum. Ask for the last uploaded `versionCode`. https://developer.android.com/studio/publish/preparing https://developer.android.com/studio/publish/versioning
- **Target API** (Critical): compare `targetSdk` (also in the version catalog or convention plugins) with the current page. Lint `ExpiredTargetSdkVersion`, `OldTargetApi`. Form factors differ. https://support.google.com/googleplay/android-developer/answer/11926878
- **Foreground services** (High): every FGS `<service>` needs `android:foregroundServiceType` and the base `FOREGROUND_SERVICE` permission; each type also needs its `FOREGROUND_SERVICE_*` permission (`shortService` has none), runtime prerequisites and a Console declaration. Lint `ForegroundServiceType`, `ForegroundServicePermission`. `specialUse` also needs a `<property>` explaining it. https://developer.android.com/develop/background-work/services/fgs/service-types and https://support.google.com/googleplay/android-developer/answer/13392821
- **16 KB page size** (Critical when required): check only `lib/arm64-v8a` and `lib/x86_64` `.so` files, including SDK ones. Lint `Aligned16KB`. On a built APK: `zipalign -c -P 16 -v 4 app.apk`; `llvm-objdump -p lib.so | grep LOAD` must show `align 2**14` or higher; `llvm-readelf -Wl lib.so | grep -E 'LOAD|RELRO|Type'` must show no `GNU_RELRO`, or one ending on a 0x4000 boundary, or one with no writable data after it in its `LOAD` segment. Fix: recent AGP and NDK, updated SDKs (versions on the page). Trap: pure Kotlin/Java apps already comply; 32-bit ABIs are not checked. https://developer.android.com/guide/practices/page-sizes

### Payments
- **Play Billing** (Critical): digital goods, subscriptions and unlocks need Play Billing. Grep for payment SDKs (`stripe|midtrans|xendit|paypal|razorpay|braintree`) and external checkout URLs, then check **what is sold**. Trap: physical goods and services, peer-to-peer payments and bill payments are exempt; some countries offer alternative billing programs. https://support.google.com/googleplay/android-developer/answer/9858738

## iOS

Guideline numbers refer to https://developer.apple.com/app-store/review/guidelines/

### Privacy manifest and labels
- **Required reason APIs** (Critical): a `PrivacyInfo.xcprivacy` must list, under `NSPrivacyAccessedAPITypes`, each category used with an approved reason code. The app, each app extension and each dynamic framework needs its own manifest for its code. `grep -rniE` (`-i` catches Objective-C names):
  - UserDefaults: `UserDefaults|@AppStorage`
  - FileTimestamp: `creationDate|modificationDate|getattrlist|(^|[^A-Za-z0-9_.]|Darwin\.)(f|l)?stat(at)?\(`
  - SystemBootTime: `systemUptime|mach_absolute_time`
  - DiskSpace: `volume(Available|Total)Capacity|systemFreeSize|systemSize|getattrlist|(^|[^A-Za-z0-9_.]|Darwin\.)f?statv?fs\(`
  - ActiveKeyboards: `activeInputModes`
  Pick the reason code that matches the real use from https://developer.apple.com/tutorials/data/documentation/bundleresources/app-privacy-configuration/nsprivacyaccessedapitypes/nsprivacyaccessedapitype.json . Trap: check the file has target membership; own properties named `creationDate`, `systemSize...` or a `stat()` function over-match; SDKs declare their own use in their own manifest.
- **Listed third-party SDKs** (Critical): compare `Package.resolved` / `Podfile.lock` with https://developer.apple.com/support/third-party-SDK-requirements/ ; listed SDKs need a manifest, and a signature when shipped as binaries. Fix a missing one by updating the SDK, not by declaring its use in the app manifest.
- **App Privacy labels** (Medium): list SDKs and data sent off device for the developer to compare with App Store Connect, and check `NSPrivacyCollectedDataTypes` agrees. Trap: on-device-only data is not "collected". https://developer.apple.com/app-store/app-privacy-details/
- **App Tracking Transparency** (Critical): tracking across other companies' apps/sites (ad SDKs, `advertisingIdentifier`, data brokers) needs `NSUserTrackingUsageDescription` and `requestTrackingAuthorization` before tracking (5.1.2), and `NSPrivacyTracking` must be true if the app tracks. The prompt shows only while the app is active: a request at launch before that is silently skipped. `NSPrivacyTrackingDomains` lists only tracking domains, never the app's own API host: iOS 17+ blocks them without permission. Trap: first-party analytics alone is not tracking. https://developer.apple.com/documentation/apptrackingtransparency
- **Usage strings** (Critical): each protected API (camera, mic, photos, location, contacts, Bluetooth, Face ID, ...) used by the app **or an SDK** needs its `NS*UsageDescription` in `Info.plist` or as `INFOPLIST_KEY_*` (`project.pbxproj`, `.xcconfig`), or in the XcodeGen/Tuist source that generates them. Find the app's own use with `grep -rnE` `CNContactStore|AVCapture|CLLocationManager|PHPhotoLibrary|LAContext|CBCentralManager|AVAudioRecorder|EKEventStore|UIImagePickerController|AVAudioEngine|requestRecordPermission|SFSpeechRecognizer|HKHealthStore|CMMotion|CBPeripheralManager`. `InfoPlist.xcstrings` only translates. Vague or empty text is High. https://developer.apple.com/documentation/uikit/requesting-access-to-protected-resources

### Entitlements and capabilities
- **Missing entitlement key** (Critical): a capability used in code without its key in the entitlements file fails at runtime or in review. The file is the one named by `CODE_SIGN_ENTITLEMENTS` (`project.pbxproj`, `.xcconfig`; it can differ per target and configuration, so check Release) or, with XcodeGen/Tuist, the `entitlements` entry of the generator source. No file and no setting means no keys. Find the use with `grep -rnE` `ASAuthorizationAppleID|SignInWithAppleButton|registerForRemoteNotifications|forSecurityApplicationGroupIdentifier|ForSecurityApplicationGroupIdentifier|initWithSuiteName:|UserDefaults\(suiteName:|NSUserActivityTypeBrowsingWeb|applinks:|webcredentials:|HKHealthStore|NFC(Tag|NDEF)ReaderSession|CKContainer|NSPersistentCloudKitContainer|NSUbiquitousKeyValueStore|PKPaymentAuthorization|PayWithApplePayButton|WeatherService`, then map:
  - `ASAuthorizationAppleID`, `SignInWithAppleButton`: `com.apple.developer.applesignin`
  - `registerForRemoteNotifications` (or a push SDK): `aps-environment`
  - app group container or shared `UserDefaults` suite: `com.apple.security.application-groups` (in each target that shares it)
  - universal links, shared web credentials: `com.apple.developer.associated-domains`
  - `HKHealthStore`: `com.apple.developer.healthkit`
  - NFC reader sessions: `com.apple.developer.nfc.readersession.formats`
  - CloudKit: `com.apple.developer.icloud-services`; `NSUbiquitousKeyValueStore`: `com.apple.developer.ubiquity-kvstore-identifier`
  - Apple Pay: `com.apple.developer.in-app-payments`
  - WeatherKit: `com.apple.developer.weatherkit`
  Check the history with `git log -p -- <entitlements file or generator source>` (read-only): a key removed and never restored is a strong lead. Traps: developers strip keys so a free Personal Team can sign (https://developer.apple.com/help/account/reference/supported-capabilities-ios); keys or the whole file injected per configuration or by a build script; `applinks:` in a server file or a comment, and `suiteName` or `WeatherService` naming the app's own things; a plain web link handler needs no key. https://developer.apple.com/documentation/bundleresources/entitlements

### SDK and behaviour
- **Upload blockers** (Critical): no launch screen (`UILaunchScreen` key, `INFOPLIST_KEY_UILaunchScreen_Generation`, or a launch storyboard) https://developer.apple.com/documentation/xcode/specifying-your-apps-launch-screen ; no app icon set, or one without the App Store image https://developer.apple.com/documentation/xcode/configuring-your-app-icon ; no `CFBundleVersion`/`CURRENT_PROJECT_VERSION` or `CFBundleShortVersionString`/`MARKETING_VERSION` https://developer.apple.com/documentation/bundleresources/information-property-list/cfbundleversion https://developer.apple.com/documentation/bundleresources/information-property-list/cfbundleshortversionstring ; build string already used (ask for the last upload) https://developer.apple.com/help/app-store-connect/manage-builds/upload-builds/ . With XcodeGen/Tuist read the generator source.
- **Build SDK and deployment target** (Critical): compare the Xcode/SDK and `IPHONEOS_DEPLOYMENT_TARGET` with the current minimums at https://developer.apple.com/news/upcoming-requirements/
- **Private API** (Critical, 2.5.1): private frameworks, `dlopen` of private paths, or string-built selectors and class names that resolve to undocumented Apple APIs. Trap: `NSSelectorFromString` on own or public methods is fine.
- **Downloaded code** (Critical, 2.5.2): fetched code or scripts that add or change features (hot patching).
- **Third-party sharing** (High, 5.1.2(i)): personal data sent to third parties, including AI services, needs disclosure and explicit permission first.
- **Background modes** (High, 2.5.4): each `UIBackgroundModes` value used for its purpose.
- **Kids** (High, when in the Kids category or aimed at kids; 1.3, 5.1.4): no third-party ads or analytics (limited exceptions in 1.3), parental gate for links and purchases.
- **Marketing push** (Medium, 4.5.4): explicit opt-in in the app UI and an in-app opt-out.
- **Export compliance** (Low): no `ITSAppUsesNonExemptEncryption`. Do not set it to false without checking the app's and SDKs' encryption. https://developer.apple.com/documentation/security/complying-with-encryption-export-regulations

### Accounts, login, payments
- **Account deletion** (Critical, 5.1.1(v)): account creation requires in-app initiation of full deletion; a direct link to a web page to finish is allowed, deactivation only is not. Sign in with Apple tokens must be revoked. With auto-renewable subscriptions, warn that billing continues and link to manage subscriptions. https://developer.apple.com/support/offering-account-deletion-in-your-app/ Find account creation with `grep -rniE` `createUser|createAccount|signUp|\bregister(User|Account)|ASAuthorization|signIn\(with:`. Find deletion with `deleteAccount|delete.*account|user[?!]?\.delete[[:space:]]*[({]`.
- **Login services** (Critical, 4.8): a third-party or social login for the primary account requires an equivalent option that limits data to name and email, allows hiding the email, and does no ad tracking without consent (Sign in with Apple qualifies). Trap: exemptions include own-account-only, enterprise/education, government ID, and clients of that third-party service.
- **Login wall** (High, 5.1.1(v)): no forced account when the app has no significant account features. Review needs a demo account (2.1).
- **In-App Purchase** (Critical, 3.1.1): digital unlocks, subscriptions and currency use StoreKit; grep for payment SDKs, license codes and checkout URLs. Trap: physical goods/services and real-time one-to-one services must or may use other payment; reader apps, multiplatform services (content bought elsewhere, if also sold as IAP) and enterprise-only sales may unlock outside purchases (3.1.3); external links are allowed on the US storefront and under entitlements in some regions (3.1.1(a)).
- **Restore purchases** (High, 3.1.1): restorable purchases need a restore path (`AppStore.sync()` or `restoreCompletedTransactions`). Trap: SDK wrappers such as `restorePurchases` count.
- **Subscription paywall** (High, 3.1.2(c)): the screen states name, duration, content, full renewal price (most prominent) and offers restore or sign-in; Terms of Use and Privacy Policy links are in the app and store metadata. https://developer.apple.com/app-store/subscriptions/
- **Privacy policy** (Critical if absent, 5.1.1(i)): linked in the app and in App Store Connect; it must cover retention and deletion.
- **User-generated content** (High, 1.2): needs filtering, reporting, blocking and published contact.
