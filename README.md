# FAITH JJ BAKING SHOP

An offline Flutter catalogue and WhatsApp order enquiry app for Android.

## Business information

- **Business:** FAITH JJ BAKING SHOP
- **Slogan:** Sweetness in Every Bite
- **Address:** 411, Upper Sakponba Road, Benin City, Edo State, Nigeria.
- **Telephone and WhatsApp:** +2347017546994
- **Currency:** Nigerian naira (NGN, ₦)

The app has no customer accounts or backend. The catalogue is bundled locally. Cart contents and checkout instructions stay in memory and clear when the app closes.

## Flutter setup and running

Use the workspace SDK included at `.local-flutter-sdk`:

```powershell
Set-Location 'C:\Users\TOSHIBA\StudioProjects\faith_jj_baking_shop'
.\.local-flutter-sdk\bin\flutter.bat pub get
.\.local-flutter-sdk\bin\flutter.bat run
```

The installed Flutter version in this workspace is 3.50.1 stable with Dart 3.14.0. The app uses Flutter Material components and has no runtime pub dependencies beyond Flutter itself.

## Catalogue and artwork

Edit product names, descriptions, categories, local image paths, options, and proposed NGN prices in `lib/data/catalog.dart`. These prices are provisional suggestions and are not business-approved. Quote-only products should keep a null price. Business name and contact details are centralized in `lib/data/business_config.dart`.

Artwork lives in `assets/logo/`, `assets/banners/`, `assets/categories/`, `assets/products/`, and `assets/icons/clean/`. All catalogue artwork is illustrative AI-generated design artwork, not confirmed product photographs or stock. The sausage pastry image does not establish pie filling. See `assets/asset-usage.md` before changing image assignments. The collage in `assets/source_asset_board.png` is a reference sheet and must not be used as an individual product image.

## WhatsApp checkout

The cart is in memory. Checkout prepares a readable order enquiry with item names, quantities, proposed prices and subtotal when available. The native Android MethodChannel opens WhatsApp with the message prefilled; the customer reviews it and chooses Send. Opening WhatsApp does not place or confirm an order. The bakery must respond before an order is confirmed. If WhatsApp cannot open, the customer can copy the message.

## Privacy and Play preparation

The in-app policy is in `lib/screens/contact/contact_page.dart`; the standalone policy is `docs/privacy-policy.md`. The app shares no message automatically, but a customer who sends the prepared message shares it with WhatsApp and the bakery. Before Play submission, publish the policy at a publicly reachable business-controlled URL and provide that URL in Play Console. No public URL has been provided.

Use `docs/google-play-data-safety.md` as a release checklist and answer Play Console questions against the final artifact and current definitions. Play approval is not implied.

## Android release signing

The existing ignored `android/key.properties` and `android/app/upload-keystore.jks` are the configured upload signing files. Keep both private, preserve the existing alias and certificate, and back up signing credentials securely. The Gradle configuration refuses release packaging when the key configuration is absent and has no debug signing fallback. Do not replace or regenerate the existing key.

Application ID: `com.faithjj.bakingshop`. Android min SDK is 23; compile and target SDK are 36. App version and build number come from `pubspec.yaml` (`1.0.0+1` at this audit).

## Manual APK and AAB builds in PowerShell

After reviewing the release configuration and signing files, run these commands yourself from the project root:

```powershell
.\.local-flutter-sdk\bin\flutter.bat build apk --release
.\.local-flutter-sdk\bin\flutter.bat build appbundle --release
```

These commands have not been run as part of this project audit. Gradle 9.5 is present in the user cache and its direct `--version` check succeeds with a writable Gradle home. The wrapper could not open its cache lock from this restricted execution environment. A network probe to `services.gradle.org` also failed, and no proxy environment variables are configured. If the wrapper still fails in your normal PowerShell session, restore access to the Gradle user cache or use your approved network/proxy configuration for the official distribution.

## Project layout

- `lib/data/`: business configuration and the editable catalogue
- `lib/core/`: brand theme and currency formatter
- `lib/screens/`: splash, home, categories/search, product details, cart, checkout, contact, About, and privacy
- `lib/services/`: native Android WhatsApp and dialler handoff
- `lib/widgets/`: shared product art, cards, icons, and brand components
- `assets/`: locally bundled branding and catalogue artwork
- `docs/`: privacy policy, Data safety preparation checklist, and audit notes
- `android/`: Android configuration and Kotlin integration
