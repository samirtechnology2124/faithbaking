# Project completion audit

Audit date: 9 December 2026

## Preserved project and application

- Existing Flutter project structure, artwork, Android configuration, Kotlin MethodChannel, test suite, upload keystore, and ignored signing properties were retained.
- Flutter SDK used for verification: workspace `.local-flutter-sdk`, Flutter 3.50.1 stable and Dart 3.14.0. The original `C:\flutter` SDK and `.local-appdata` were not modified.
- Screens include splash, home, menu with category filters and text search, product details, in-memory cart, checkout message review, Contact, About, and in-app privacy policy.
- Product browsing is offline with 12 catalogue entries across 10 categories, including birthday and wedding cakes, cupcakes, doughnuts, bread, pastries, meat pies, chicken pies, cookies, and special cakes.
- Images are referenced from the existing bundled artwork. Generated product images are illustrative and do not verify a final design, pie filling, stock, or availability. The collage is not used as a product image.
- Product options and prices in `lib/data/catalog.dart` are provisional suggestions, not approved business prices. Custom cakes and cookies are quotation-only; meat pie and chicken pie use the same generic pastry artwork, which does not verify their fillings.

## Business and privacy

Verified business name, slogan, address, phone, WhatsApp destination, and NGN formatting are centralized in `lib/data/business_config.dart` and `lib/core/utilities/currency.dart`.

The app does not have accounts, a backend, analytics, advertising, or a customer database. Cart and optional instructions remain in memory. A customer decides whether to send the WhatsApp message; sending shares it with WhatsApp and the bakery. The app does not claim that opening WhatsApp confirms an order.

The in-app policy and `docs/privacy-policy.md` describe the same behavior. A public business-controlled policy URL is still required for Play submission; none was supplied. The Data safety checklist remains a checklist for review against the final artifact and current Play Console questions, not a completed declaration.

## Android configuration and signing

- Application ID and namespace: `com.faithjj.bakingshop`.
- Minimum SDK: 23. Compile SDK: 36. Target SDK: 36.
- Target SDK 36 meets Google Play's current Android 16 target requirement for new apps and updates (effective 31 August 2026); reconfirm the requirement in Play Console at submission time.
- Version: `1.0.0+1` from `pubspec.yaml`.
- Main/debug/profile manifests declare no app permissions. Package visibility lists WhatsApp clients and Android process-text support.
- Adaptive launcher resources and legacy density icons are present. Release build configuration uses the existing upload signing configuration and contains no debug signing fallback. The configured `android/key.properties` and `android/app/upload-keystore.jks` exist; credentials are ignored and were not printed or modified.
- Gradle wrapper requests Gradle 9.5.0. Its ZIP and extracted distribution are present in the user Gradle cache; direct Gradle `--version` succeeds when given a writable temporary Gradle home. The wrapper could not open the cache lock under the protected user profile in this execution environment. A network probe to `services.gradle.org` failed, and no proxy environment variables are configured. Previous release attempts reported a denied network connection. No cache was deleted and no version/security setting was changed. Recheck the wrapper in the owner's normal PowerShell environment; if needed, restore Gradle cache access or use an approved network/proxy for the official distribution.
- Configured Android Gradle Plugin 9.3.1 requires Gradle 9.5.0; the configured Kotlin Gradle Plugin 2.4.20 supports Gradle 9.5.0; Java 17 was detected and Gradle reports it is using that JVM. These version requirements are compatible. Project-level Gradle configuration was not executed because of the wrapper cache access restriction.
- Android Studio/Gradle build compatibility and signing were inspected from configuration; no APK or AAB was generated in this audit.

## Verification

- `flutter test`: all 16 tests pass after adding menu search and home-category navigation coverage.
- `flutter analyze`: no issues found.
- `dart format --output=none --set-exit-if-changed lib test`: all 14 files are formatted; the Dart CLI then reports an access denied error updating the telemetry session file under the user profile, so this command exits nonzero despite reporting zero formatting changes. Use `dart --suppress-analytics format --output=none --set-exit-if-changed lib test` to avoid the unrelated telemetry write if needed.
- Image bundling is checked by the widget suite. The native WhatsApp and dialler success paths require an Android device and were not exercised in widget tests; the false/unavailable channel path is covered.
- Gradle release packaging, physical Android layout behavior, and Play Console submission were not tested. No Google Play approval is claimed.
