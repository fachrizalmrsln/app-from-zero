# Security

Static audit of storage, transport, secrets and exposed surface. Mask secret values. A secret already committed or shipped must be rotated, not only deleted: check `git log` if history matters. Run `gitleaks` only if installed or approved.

## Android

- **Secrets in the app** (Critical): `grep -rniE` for `(api[_-]?key|secret|token|passw(or)?d)[A-Za-z0-9_]*["']?\]?[[:space:]]*(:[[:space:]]*String\??[[:space:]]*)?[=:][[:space:]]*@?"[^"]+`, `(Bearer|Basic) [A-Za-z0-9._+/=-]{8,}` (without `-i`), `<string name="[^"]*(key|secret|token|passw)[^"]*"[^>]*>[^<]+<`, `buildConfigField.*(key|secret|token|passw)`, `BEGIN [A-Z ]*PRIVATE KEY`; also `assets/`, committed keystores and `signingConfigs` passwords. Read each value: labels and names like `tokenType` also match. Fix: keep server secrets on a server. Trap: Firebase `google-services.json` and Maps keys are public identifiers; check that they are restricted.
- **Sensitive data in plain storage**: tokens or passwords in `SharedPreferences`, DataStore, Room or files (High); PII in app-private storage (Medium); secrets or PII on shared storage (Critical, except exports the user asked for). Fix: encrypt with a Keystore key, migrate existing values and delete the old ones. Keystore keys are not restored on a new device. Tokens and re-obtainable secrets: exclude from backup and sign in again on decrypt failure. Device-only user data: never exclude it from backup or discard it without the developer's decision. `EncryptedSharedPreferences` is deprecated: do not recommend it.
- **Backup** (Medium): `allowBackup` defaults to true; flag tokens with no `dataExtractionRules`/`fullBackupContent` exclusions. Lint `DataExtractionRules`.
- **Cleartext** (High): `cleartextTrafficPermitted="true"`, `usesCleartextTraffic="true"`, `http://` endpoints. A `networkSecurityConfig` overrides `usesCleartextTraffic` (API 24+): read it first. Lint `InsecureBaseConfiguration`. Trap: debug-only config, localhost.
- **TLS bypass** (Critical): Lint `TrustAllX509TrustManager`, `CustomX509TrustManager`, `BadHostnameVerifier`, `AllowAllHostnameVerifier` (a custom trust manager may be certificate pinning: read it first); WebView `onReceivedSslError` calling `proceed()`; user CAs trusted in release.
- **Exported components** (High): `android:exported="true"` without permission or input validation; Lint `ExportedReceiver`, `ExportedService`, `ExportedContentProvider`, `UnsafeIntentLaunch`. Trap: launcher, deep-link and system-bound components must be exported: check what they accept.
- **Intents** (High): Lint `UnspecifiedImmutableFlag`; mutable `PendingIntent` with implicit intent; secrets in implicit broadcasts. Trap: inline reply (`RemoteInput`) and bubbles need `FLAG_MUTABLE`, with an explicit intent.
- **Deep links** (High): `VIEW` intent filters whose parameters drive actions, WebView URLs or auth without validation; `https` links without `android:autoVerify="true"`; secrets sent through custom schemes.
- **Injection** (High): string-built `rawQuery`/`execSQL`/selection (use `?` args), exported `ContentProvider` passing caller input to SQL or file paths, zip entries extracted without a canonical-path check.
- **Dynamic code** (Critical): `DexClassLoader`, `PathClassLoader`, `System.load(` on downloaded or shared-storage files. Lint `UnsafeDynamicallyLoadedCode`.
- **Runtime receivers** (Medium): `registerReceiver` without `RECEIVER_NOT_EXPORTED` for app-only broadcasts. Lint `UnspecifiedRegisterReceiverFlag`.
- **FileProvider** (High): `root-path` or `path="."` in the paths XML.
- **WebView** (High): Lint `SetJavaScriptEnabled`, `AddJavascriptInterface`; loading untrusted or deep-link URLs, `setAllow(FileAccess|UniversalAccess)FromFileURLs`, `setWebContentsDebuggingEnabled(true)` in release.
- **Crypto** (High): Lint `GetInstance` (ECB), `SecureRandom`; `Random()` for tokens, hardcoded keys/IVs, MD5/SHA1 for passwords.
- **Release debuggable** (Critical): `android:debuggable="true"` or `isDebuggable = true` / `debuggable true` on release. Lint `HardcodedDebugMode` also fires on a hardcoded `false`: that is not Critical.
- **Logging** (High): tokens or PII in `Log.`/`println`; `HttpLoggingInterceptor` `BODY` or `HEADERS` in release (`HEADERS` logs `Authorization`: `redactHeader`).
- **Screens** (Low): banking-grade data without `FLAG_SECURE`. Permissions beyond need (Medium).

## iOS

- **Secrets in the app** (Critical): `grep -rniE` for `(api[_-]?key|secret|token|passw(or)?d)[A-Za-z0-9_]*["']?\]?[[:space:]]*(:[[:space:]]*String\??[[:space:]]*)?[=:][[:space:]]*@?"[^"]+`, `#define[[:space:]]+[A-Za-z0-9_]*(key|secret|token|passw)[A-Za-z0-9_]*[[:space:]]+@?"[^"]+"`, `(Bearer|Basic) [A-Za-z0-9._+/=-]{8,}` (without `-i`; prose such as "Basic Information" also matches) and `BEGIN [A-Z ]*PRIVATE KEY` in code. `.xcconfig` and plist values are unquoted or on the next line: grep `(api[_-]?key|secret|token|passw(or)?d)` with `-i` in `*.xcconfig`, `*.plist`, `project.pbxproj` and read the values. Also `.p8`/`.p12` files. Same public-identifier trap for `GoogleService-Info.plist`.
- **Sensitive data in plain storage** (High): tokens or passwords in `UserDefaults`, `@AppStorage`, plists, files. Fix: Keychain; read the old value, write it to the Keychain, then delete the old copy. Use `AfterFirstUnlock` if background code reads it. Keychain items can survive uninstall: if stale sessions matter, clear them only on a true fresh install: a missing first-launch flag also matches an app update, so also require that no other app data exists.
- **Keychain accessibility** (Medium): `kSecAttrAccessibleAlways*`. Fix: `WhenUnlocked` or `AfterFirstUnlock`, `ThisDeviceOnly` if it must not migrate.
- **File protection** (Medium): sensitive files written without a protection class such as `.completeFileProtection`. Trap: background access may need a weaker class.
- **ATS off** (High): `NSAllowsArbitraryLoads` true, or `NSExceptionAllowsInsecureHTTPLoads` in `NSExceptionDomains`. If `NSAllowsArbitraryLoadsInWebContent`, `...ForMedia` or `NSAllowsLocalNetworking` is present, `NSAllowsArbitraryLoads` is ignored (iOS 10+): judge those keys. Trap: a scoped local-network exception.
- **Biometric gate only** (Medium; High for money or health): `LAContext.evaluatePolicy` whose Boolean alone unlocks data. Fix: Keychain item with `SecAccessControlCreateWithFlags` (user presence or biometry).
- **TLS bypass** (Critical): `URLAuthenticationChallenge` answered `.useCredential` with `serverTrust` and no evaluation; Alamofire `DisabledTrustEvaluator`.
- **Deep links** (High): `onOpenURL`, `application(_:open:`, universal links performing actions or loading URLs without validation. Custom schemes can be claimed by other apps: no secrets through them.
- **WebView** (High): `WKScriptMessageHandler` exposed to remote content; `isInspectable = true` outside `#if DEBUG`.
- **Leaks of data** (Medium): `print`/`NSLog` of secrets (High), `privacy: .public` on sensitive `Logger` values, secrets on `UIPasteboard`, sensitive screen visible in the app switcher snapshot.
- **Weak crypto** (High): `Insecure.MD5`, `Insecure.SHA1`, `CC_MD5`, hardcoded keys for CryptoKit/CommonCrypto. Trap: MD5 as a cache file name is not security.
