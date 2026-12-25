# App size

Measure the download size of a release artifact before and after. Report savings only from measurements; order findings by severity, then bytes. Without a release build, give source file sizes, labelled as such, and claim no download saving.

## Android

### Measure
- APK Analyzer in Android Studio, or `apkanalyzer apk download-size app.apk` and `apkanalyzer files list app.apk`.
- AAB: `bundletool build-apks --bundle=app.aab --output=/tmp/app.apks --overwrite` then `bundletool get-size total --apks=/tmp/app.apks`.

### Checks
- **R8 off** (High): release build type of an **application** module sets neither `isMinifyEnabled = true` (Groovy `minifyEnabled true`) nor, on AGP 9.3+, `optimization { enable = true }`. Never turn on minification in library modules. Fix, and test the release build: reflection can break. The AGP 9.3+ `optimization {}` block needs keep rules in `src/<variant>/keepRules/*.keep`: a fix that switches to it moves `proguard-rules.pro` (and other `proguardFiles`) rules there. When judging keep rules, read both places.
- **Resource shrinking off** (Medium): app module without `isShrinkResources = true` (Groovy `shrinkResources true`). AGP 9.3+ `optimization { enable = true }` already shrinks resources. On AGP 8.12/8.13 also `android.r8.optimizedResourceShrinking=true`. https://developer.android.com/topic/performance/app-optimization/enable-app-optimization
- **R8 weakened** (Medium): `getDefaultProguardFile("proguard-android.txt")` (includes `-dontoptimize`) or `android.enableR8.fullMode=false` in `gradle.properties`.
- **Broad keep rules** (Medium): `-keep class **`, `-dontshrink`, `-dontobfuscate`, `-dontoptimize`. A package-wide `-keep class com.yourpackage.** { *; }` that protects reflection targets is Low: narrow it to those classes, do not remove it. Trap: consumer rules from libraries; narrow gradually.
- **All languages shipped** (Low): no `androidResources { localeFilters += ... }` (AGP 8.8+; older: `resourceConfigurations`). Trap: list every language the app supports.
- **Images** (Medium): large PNG/JPG. Lint `VectorRaster`, `IconDuplicates`, and `ConvertToWebp` (disabled by default: run by name in Android Studio); density copies of art that could be a vector.
- **Unused weight** (Medium): before compressing a large asset, font or media file, or keeping a heavy dependency, grep its name or imports. If nothing references it, report it as possibly unused, with the traps in unused-code.md.
- **Bundled media and fonts** (Medium): big files in `assets/`, `raw/`, `font/`. Fix: compress, subset, download on demand, Play Asset Delivery.
- **Native libraries** (Medium): `lib/` ABIs in the APK. App Bundles already split by ABI; `abiFilters` matters for direct APKs. Trap: dropping an ABI drops devices.
- **Heavy dependencies** (Medium): `material-icons-extended`, two libraries for one job (two image loaders, two JSON parsers), debug tools (LeakCanary, Chucker) not on `debugImplementation`.
- **APK instead of AAB** for non-Play distribution: splits or one universal APK is a choice, not a finding.

## iOS

### Measure
- Export with app thinning and read `App Thinning Size Report.txt`: `xcodebuild -exportArchive -archivePath App.xcarchive -exportPath /tmp/out -exportOptionsPlist /tmp/opts.plist`. Write a new plist outside the project (never reuse the project's): `thinning` = `<thin-for-all-variants>` (XML-escaped), `method` = `release-testing` or `debugging` (older Xcode: `ad-hoc`/`development`), and never `destination` = `upload`. If signing fails, report it; do not add `-allowProvisioningUpdates`. https://developer.apple.com/documentation/xcode/reducing-your-app-s-size
- Never compare `.xcarchive` or dSYM size to download size.

### Checks
- **Assets outside catalogs** (Medium): loose PNG/JPG are not thinned per device. Fix: asset catalog; vectors (PDF/SVG) for simple art, HEIC or lossy compression for photos.
- **Unused weight** (Medium): before compressing a large asset, font or media file, or keeping a heavy dependency, grep its name or imports. If nothing references it, report it as possibly unused, with the traps in unused-code.md.
- **Large bundled media** (Medium): video, audio, ML models, fonts. Fix: recompress, subset, download on demand.
- **Build settings** (Medium): flag in the Release configuration (`.xcconfig`, project and target) an explicit `STRIP_INSTALLED_PRODUCT = NO`, `ENABLE_TESTABILITY = YES` or `-Onone`, and `DEAD_CODE_STRIPPING` set to `NO` or set nowhere (its build-system default is `NO`). A `DEAD_CODE_STRIPPING` finding with no measured size difference is Low. With XcodeGen/Tuist read the generator source; do not generate into the project.
- **Debug content shipped** (Medium): previews assets, mock JSON, test fixtures, README files in Copy Bundle Resources.
- **Dependencies** (Medium): SDKs used for one function, several libraries for one job, many dynamic frameworks; duplicated static code in app and extensions.
- **Duplicate resources** (Low): the same file in several targets or bundles.
