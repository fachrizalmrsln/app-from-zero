# Security

Static audit of storage, transport, secrets and exposed surface. Mask secret values. A secret already committed or shipped must be rotated, not only deleted: check `git log` if history matters. Run `gitleaks` only if installed or approved.

## Android

- **Secrets in the app** (Critical): grep `(api[_-]?key|secret|token|password)\s*[=:]\s*"`, `BEGIN [A-Z ]*PRIVATE KEY`, `buildConfigField`, `res/values`, `assets/`, committed keystores and `signingConfigs` passwords. Fix: keep server secrets on a server. Trap: Firebase `google-services.json` and Maps keys are public identifiers; check that they are restricted.
- **Sensitive data in plain storage** (High): tokens or PII in `SharedPreferences`, DataStore, Room, files; anything on external storage (Critical). Fix: encrypt with a Keystore key. `EncryptedSharedPreferences` is deprecated: do not recommend it.
- **Backup** (Medium): `allowBackup` with tokens and no `dataExtractionRules`/`fullBackupContent` exclusions. Lint `DataExtractionRules`.
- **Cleartext** (High): `usesCleartextTraffic="true"`, `cleartextTrafficPermitted="true"`, `http://` endpoints. Lint `InsecureBaseConfiguration`. Trap: debug-only config, localhost.
- **TLS bypass** (Critical): Lint `TrustAllX509TrustManager`, `CustomX509TrustManager`, `BadHostnameVerifier`, `AllowAllHostnameVerifier`; WebView `onReceivedSslError` calling `proceed()`; user CAs trusted in release.
- **Exported components** (High): `android:exported="true"` without permission or input validation; Lint `ExportedReceiver`, `ExportedService`, `ExportedContentProvider`, `UnsafeIntentLaunch`. Trap: launcher, deep-link and system-bound components must be exported: check what they accept.
- **Intents** (High): Lint `UnspecifiedImmutableFlag`; mutable `PendingIntent` with implicit intent; secrets in implicit broadcasts.
- **FileProvider** (High): `root-path` or `path="."` in the paths XML.
- **WebView** (High): Lint `SetJavaScriptEnabled`, `AddJavascriptInterface`; loading untrusted or deep-link URLs, `setAllow(FileAccess|UniversalAccess)FromFileURLs`, `setWebContentsDebuggingEnabled(true)` in release.
- **Crypto** (High): Lint `GetInstance` (ECB), `SecureRandom`; `Random()` for tokens, hardcoded keys/IVs, MD5/SHA1 for passwords.
- **Release debuggable** (Critical): `android:debuggable="true"` (`HardcodedDebugMode`) or `isDebuggable = true` on release.
- **Logging** (High): tokens or PII in `Log.`/`println`, HTTP body logging in release.
- **Screens** (Low): banking-grade data without `FLAG_SECURE`. Permissions beyond need (Medium).

## iOS

- **Secrets in the app** (Critical): grep `(api[_-]?key|secret|token|password)\s*[=:]\s*"`, `BEGIN [A-Z ]*PRIVATE KEY`, `Info.plist`, `.xcconfig`, `.plist`, `.p8`/`.p12` files. Same public-identifier trap for `GoogleService-Info.plist`.
- **Sensitive data in plain storage** (High): tokens or passwords in `UserDefaults`, `@AppStorage`, plists, files. Fix: Keychain.
- **Keychain accessibility** (Medium): `kSecAttrAccessibleAlways*`. Fix: `WhenUnlocked` or `AfterFirstUnlock`, `ThisDeviceOnly` if it must not migrate.
- **File protection** (Medium): sensitive files written without a protection class such as `.completeFileProtection`. Trap: background access may need a weaker class.
- **ATS off** (High): `NSAllowsArbitraryLoads` true or broad `NSExceptionDomains` allowing insecure HTTP. Trap: a scoped local-network exception.
- **TLS bypass** (Critical): `URLAuthenticationChallenge` answered `.useCredential` with `serverTrust` and no evaluation; Alamofire `DisabledTrustEvaluator`.
- **Deep links** (High): `onOpenURL`, `application(_:open:`, universal links performing actions or loading URLs without validation. Custom schemes can be claimed by other apps: no secrets through them.
- **WebView** (High): `WKScriptMessageHandler` exposed to remote content; `isInspectable = true` outside `#if DEBUG`.
- **Leaks of data** (Medium): `print`/`NSLog` of secrets (High), `privacy: .public` on sensitive `Logger` values, secrets on `UIPasteboard`, sensitive screen visible in the app switcher snapshot.
- **Weak crypto** (High): `Insecure.MD5`, `Insecure.SHA1`, `CC_MD5`, hardcoded keys for CryptoKit/CommonCrypto. Trap: MD5 as a cache file name is not security.
