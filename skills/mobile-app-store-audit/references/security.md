# Security checklist

Researched December 2026. Real leaks are 🔴 Blockers.

- **Secret keys in the app.** Anything shipped in the app can be extracted, including `EXPO_PUBLIC_*` / `REACT_APP_*` env vars, `Info.plist`, `strings.xml` and the JS bundle. Paid or admin keys (OpenAI, Anthropic, Stripe secret, AWS, Supabase `service_role`, email/SMS providers) must live on a server. Rotate any key that was ever committed or shipped.
- **Secret files committed to git** (`.env`, keystores, private keys, service account JSON).
- **Open database rules.** Firebase rules like `allow read, write: if true` or any-logged-in-user access to other users' data. Supabase tables without Row Level Security.
- **Server trusts the app.** Endpoints that take a `userId` from the client instead of checking auth, open admin/debug endpoints, no rate limits on expensive calls (AI, SMS, email).
- **Purchases checked only in the app** (e.g. a local `isPremium` flag) instead of verified on a server or by a service like RevenueCat.
- **Tokens stored insecurely** (AsyncStorage, UserDefaults, SharedPreferences) instead of Keychain / Keystore / secure storage.
- **Sensitive data in logs** or debug logging left on in release.
- **Insecure network.** HTTP instead of HTTPS, `NSAllowsArbitraryLoads`, `usesCleartextTraffic`, disabled certificate checks, localhost/staging URLs in release.
- **Android release build** that is debuggable, has unintended `exported="true"` components, or `allowBackup="true"` with sensitive data.
- **WebViews and deep links** that load untrusted content into a native bridge, or perform actions just because a link was opened.
- **Backdoors** like "skip login" or hardcoded test accounts in the release build.
- **Dependencies** with known high/critical vulnerabilities, or very old ads/analytics SDKs.
