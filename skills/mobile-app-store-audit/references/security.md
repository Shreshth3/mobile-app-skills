# Security checklist

Researched December 2026. Security problems rarely cause a store rejection by themselves, but they can lead to stolen data, huge cloud bills, or the app being pulled later. Treat real leaks as 🔴 Blockers.

## 1. Secrets in the app (most common, most costly)

**Rule:** anything inside the app (JS bundle, `.ipa`, `.apk`/`.aab`, `Info.plist`, `strings.xml`, Dart code, `.env` that gets bundled) can be pulled out by anyone. There is no safe way to hide a secret key in a mobile app.

- Search for keys: `sk-` (OpenAI), `sk-ant-` (Anthropic), `AIza` (Google; fine for Firebase client config, a problem for paid Google APIs without restrictions), `sk_live_` / `rk_live_` (Stripe secret), `AKIA` (AWS), `ghp_` / `github_pat_` (GitHub), `xox` (Slack), `service_role` (Supabase admin key), `-----BEGIN` (private keys), `password`, `secret`, `token`, `apiKey`.
- Check `.env*`, `app.json` / `app.config.*` `extra`, `eas.json`, `EXPO_PUBLIC_*` / `NEXT_PUBLIC_*` / `REACT_APP_*` variables (all of these end up in the app), `GoogleService-Info.plist`, `google-services.json`, `local.properties`, `gradle.properties`, `Secrets.swift`, `Config.xcconfig`.
- Check that secret files are in `.gitignore` and were never committed (`git log --all --oneline -- .env` and similar). A key that was ever pushed to a public repo must be rotated.
- **Fix:** move paid/secret API calls (AI models, Stripe secret, email/SMS sending, admin actions) to a server or serverless function the app calls. Rotate any key that was exposed.

## 2. Backend / database rules

- **Firebase:** look at `firestore.rules`, `database.rules.json`, `storage.rules`. Red flags: `allow read, write: if true;`, `if request.auth != null` on data that should be per-user (any logged-in user can read everyone's data), test-mode rules with an expiry date.
- **Supabase:** every table the app touches needs Row Level Security turned on with sensible policies. Look for `enable row level security` in migrations; the `anon` key is public, so without RLS anyone can read/write the tables. The `service_role` key must never be in the app.
- **Own API:** every endpoint must check who the user is on the server (never trust a `userId` sent from the app). Check for admin/debug endpoints left open, missing rate limits on expensive endpoints (AI calls, SMS, email), and missing input validation.
- **Paid features:** purchases and subscriptions must be verified on the server (or by a trusted service like RevenueCat), not just with a flag in the app (`isPremium = true` in local storage can be flipped).

## 3. Storing data on the phone

- Login tokens and sensitive data must go in secure storage: iOS Keychain, Android Keystore / EncryptedSharedPreferences, `expo-secure-store`, `flutter_secure_storage`, `react-native-keychain`. Not in `AsyncStorage`, `UserDefaults`, `SharedPreferences`, or plain files.
- Android: `android:allowBackup="true"` can copy app data to backups; set to `false` or use backup rules if sensitive data is stored.
- Don't log passwords, tokens, or personal data (`console.log`, `print`, `Log.d`, `NSLog`). Make sure debug logging is off in release builds.

## 4. Network

- All traffic over HTTPS.
- iOS: flag `NSAllowsArbitraryLoads = true` in `Info.plist` (App Transport Security turned off). Apple may ask for a reason; only allow specific domains if truly needed.
- Android: flag `android:usesCleartextTraffic="true"` and permissive `network_security_config.xml`.
- No `localhost`, `10.0.2.2`, `192.168.*`, ngrok, or staging URLs in the release build.
- Don't disable SSL certificate checks (`trustAllCerts`, `badCertificateCallback` returning true, `NSURLSession` delegate that accepts any cert).

## 5. Android-specific

- Release build is not debuggable (`android:debuggable` not set to true, `debuggable false` in release buildType).
- `android:exported="true"` activities / services / receivers / providers: each must be intended to be public, and must check its inputs.
- Code shrinking/obfuscation (R8/ProGuard `minifyEnabled true`) is recommended for release.
- Don't request permissions the app doesn't use (see google-play.md).

## 6. WebViews and deep links

- WebViews that load remote content with JavaScript enabled and a native bridge (`addJavascriptInterface`, `postMessage` handlers, `react-native-webview` `onMessage`) must only load trusted URLs.
- Deep links / universal links / app links must validate their parameters; never perform actions (payments, deletes, logins) just because a link was opened.

## 7. Authentication

- Password reset, email verification and login flows go through a proper auth provider or are implemented server-side.
- Sessions expire / can be revoked; logout actually clears the token.
- No hardcoded test accounts or "skip login" backdoors left in the release build (a reviewer demo account in the database is fine).

## 8. Dependencies

- Run the package manager's audit (`npm audit --omit=dev`, `yarn npm audit`, `pnpm audit`, `flutter pub outdated`, Gradle dependency check) and report high/critical issues in packages the app actually ships.
- Flag abandoned or very old SDKs, especially ads/analytics SDKs (they are also a common cause of privacy-label mismatches and Apple privacy-manifest warnings).
