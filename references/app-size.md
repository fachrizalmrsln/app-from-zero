# App size

Measure the download size of a release artifact before and after. Report savings only from measurements; rank by bytes.

## Android

### Measure
- APK Analyzer in Android Studio, or `apkanalyzer apk download-size app.apk` and `apkanalyzer files list app.apk`.
- AAB: `bundletool build-apks --bundle=app.aab --output=/tmp/app.apks` then `bundletool get-size total --apks=/tmp/app.apks`.

### Checks
- **R8 off** (High): release build type lacks `isMinifyEnabled = true` (newer AGP: `optimization { enable = true }`). Fix, and test the release build: reflection can break.
- **Resource shrinking off** (Medium): no `isShrinkResources = true`. On AGP 8.12/8.13 also `android.r8.optimizedResourceShrinking=true`. https://developer.android.com/topic/performance/app-optimization/enable-app-optimization
- **Broad keep rules** (Medium): `-keep class **`, `-keep class com.yourpackage.** { *; }`, `-dontshrink`, `-dontobfuscate`, `-dontoptimize`. Trap: consumer rules from libraries; narrow gradually.
- **All languages shipped** (Low): no `androidResources { localeFilters += ... }`. Trap: list every language the app supports.
- **Images** (Medium): large PNG/JPG. Lint `ConvertToWebp`, `VectorRaster`, `IconDuplicates`; density copies of art that could be a vector.
- **Bundled media and fonts** (Medium): big files in `assets/`, `raw/`, `font/`. Fix: compress, subset, download on demand, Play Asset Delivery.
- **Native libraries** (Medium): `lib/` ABIs in the APK. App Bundles already split by ABI; `abiFilters` matters for direct APKs. Trap: dropping an ABI drops devices.
- **Heavy dependencies** (Medium): `material-icons-extended`, two libraries for one job (two image loaders, two JSON parsers), debug tools (LeakCanary, Chucker) not on `debugImplementation`.
- **APK instead of AAB** for non-Play distribution: splits or one universal APK is a choice, not a finding.

## iOS

### Measure
- Export with app thinning and read `App Thinning Size Report.txt`: `xcodebuild -exportArchive -archivePath App.xcarchive -exportPath /tmp/out -exportOptionsPlist opts.plist` with `thinning` set to `<thin-for-all-variants>`. Keep `opts.plist` outside the project. https://developer.apple.com/documentation/xcode/reducing-your-app-s-size
- Never compare `.xcarchive` or dSYM size to download size.

### Checks
- **Assets outside catalogs** (Medium): loose PNG/JPG are not thinned per device. Fix: asset catalog; vectors (PDF/SVG) for simple art, HEIC or lossy compression for photos.
- **Large bundled media** (Medium): video, audio, ML models, fonts. Fix: recompress, subset, download on demand.
- **Build settings** (Medium): release config without `DEAD_CODE_STRIPPING = YES`, `STRIP_INSTALLED_PRODUCT = YES`, `ENABLE_TESTABILITY = NO`; `SWIFT_OPTIMIZATION_LEVEL` should optimize (`-O` or `-Osize`). Check `.xcconfig` and target overrides.
- **Debug content shipped** (Medium): previews assets, mock JSON, test fixtures, README files in Copy Bundle Resources.
- **Dependencies** (Medium): SDKs used for one function, several libraries for one job, many dynamic frameworks; duplicated static code in app and extensions.
- **Duplicate resources** (Low): the same file in several targets or bundles.
