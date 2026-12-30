# Google Play Store Upload Checklist — Quickoo Mart

This Flutter project (`com.quickoomart.app`) is pre-configured to meet Google Play Store technical and policy requirements.

## 1. Pre-Configured Play Store Criteria
- **Target & Compile SDK**: `compileSdk = 35`, `targetSdk = 35` (Android 15, required for new Play Store submissions), `minSdk = 24`.
- **Release Optimization**: R8 code shrinking & resource shrinking enabled (`isMinifyEnabled = true`, `isShrinkResources = true`) with `proguard-rules.pro`.
- **Security & Privacy**:
  - `android:usesCleartextTraffic="false"` (HTTPS-only).
  - `android:allowBackup="false"` with explicit `data_extraction_rules.xml` & `backup_rules.xml`.
  - Minimal permissions (`INTERNET` only — no unused location, camera, or storage permissions).
  - In-app **Privacy Policy**, **Terms & Replacement Policy**, and **Delete Account & Local Data** option under **Account → Account & billing**.
- **Adaptive Launcher Icon & Edge-to-Edge**: Configured in `mipmap-anydpi-v26/ic_launcher.xml` + `SystemUiMode.edgeToEdge` + `enableOnBackInvokedCallback="true"`.

## 2. Generate Your Upload Keystore (One-Time)
Run in `quickoo_mart/android/app/`:
```bash
keytool -genkey -v -keystore upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```
Then copy `android/key.properties.example` to `android/key.properties` and enter your keystore passwords.
*(Never commit `key.properties` or `upload-keystore.jks` to Git.)*

## 3. Build & Verify the Release App Bundle (`.aab`)
From `quickoo_mart/`:
```bash
flutter pub get
flutter analyze
flutter test
flutter build appbundle --release
```
Your signed `.aab` will be generated at:
`build/app/outputs/bundle/release/app-release.aab`

## 4. Play Console Listing Assets Needed
- **App Icon**: `assets/icon/app_icon.png` (1024×1024 PNG included — resize/export 512×512 PNG for Play Console if prompted).
- **Feature Graphic**: 1024×500 PNG.
- **Phone Screenshots**: At least 2–6 screenshots (Home, Browse, Product Detail, Cart, Orders, Account).
- **Privacy Policy URL**: Host a public HTTPS page matching the in-app Privacy Policy text and paste its URL in **App content → Privacy policy**.
- **Data Safety Form**: Declare that user-entered profile/address/order info is encrypted in transit and deletable in-app.
- **Closed Testing (New Personal Developer Accounts)**: Google Play requires 12+ testers opted in for 14 continuous days before Production access is unlocked.
