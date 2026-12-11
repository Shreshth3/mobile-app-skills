# Apple App Store checklist

Researched December 2026. Numbers like "5.1.1" are sections of Apple's App Review Guidelines (https://developer.apple.com/app-store/review/guidelines/). Always check the live page for changes since this date (see SKILL.md Step 2).

## Most common Apple rejection reasons (fix these first)

Based on Apple's own published rejection numbers and developer reports, the top causes are:

1. **2.1 App Completeness**: crashes, broken links or buttons, placeholder content, a demo login that doesn't work, in-app purchases the reviewer can't find or that weren't submitted for review.
2. **5.1.1 Privacy / data collection**: no in-app account deletion, vague permission messages, missing or broken privacy policy link, asking for data the app doesn't need, forcing login for things that don't need an account.
3. **4.2 Minimum functionality**: the app is just a website in a wrapper, or too simple to be useful.
4. **2.3 Accurate metadata**: screenshots, description or name don't match the real app.
5. **4.3 Spam / copycat**: the app is very similar to many others (or to the developer's own other apps). Since mid-2026 Apple calls out crowded categories by name (e.g. dating, flashlight, wallpaper, fortune telling).
6. **3.1.1 In-app purchase**: selling digital content or features without Apple's in-app purchase, or no "Restore Purchases".
7. **4.8 Login services**: using Google/Facebook/etc. login without also offering an equally private option such as Sign in with Apple.
8. **5.1.2(i) Third-party AI**: sending personal data to an outside AI service (OpenAI, Anthropic, Google Gemini, etc.) without telling the user and getting their permission first.

## Build and technical gates (the upload fails or is rejected automatically)

- **Built with Xcode 26 or later and the iOS 26 SDK.** Required for all uploads since April 28, 2026. Check the Xcode / EAS / Flutter / CI build image version.
- **Privacy manifest (`PrivacyInfo.xcprivacy`)**: needed in the app and in the listed common third-party SDKs. Any use of "required reason" APIs (UserDefaults, file timestamps, system boot time, disk space, active keyboards) must be declared with a valid reason. Missing ones cause ITMS-91053 warnings/rejections. Make sure SDKs are recent enough to include their own manifest.
- **Permission purpose strings**: every permission used needs a clear, specific `NS…UsageDescription` in `Info.plist` (or `app.json` `ios.infoPlist`, or Expo plugin config) that says *why*, with an example. "This app needs camera access" is too vague; "Used to take a photo of your receipt so we can read the total" is good. Missing a string for an API the app or an SDK uses = crash and rejection.
- **Export compliance**: set `ITSAppUsesNonExemptEncryption` (usually `false` if the app only uses standard HTTPS), otherwise every build asks.
- **App icon** with no transparency/alpha, all required sizes; launch screen present.
- **iPad**: if the app runs on iPad (including "iPhone app on iPad"), reviewers often test on an iPad. Layout must not break and nothing may crash there. If iPad isn't supported, make sure the target is iPhone-only.
- **Minimum iOS version** is sensible and the app actually runs on it.
- **No private APIs** (2.5.1) and **no downloading new executable code** that changes what the app does (2.5.2). Over-the-air JS updates (Expo Updates, CodePush) are OK for bug fixes but must not add new features or change the app's purpose.
- **Background modes**: only declare `UIBackgroundModes` the app really uses (audio, location, etc.), or reviewers reject it (2.5.4).

## Privacy (Section 5.1)

- **Privacy policy**: a working link both inside the app (e.g. Settings / About / sign-up screen) and in App Store Connect. It must say what data is collected, how, why, who it's shared with (including AI providers and SDKs), how long it's kept, and how to delete it.
- **Account deletion (5.1.1(v))**: if users can create an account, they must be able to **start deleting it inside the app** (not just "email us"). Easy to find (e.g. Settings → Delete account). It must actually delete the account and data, not just log out or deactivate. If Sign in with Apple is used, revoke the Apple token on deletion.
- **Don't force login** for features that don't need an account (5.1.1(v)). E.g. let users browse before signing up when possible.
- **Only ask for data you need**; don't require permissions or personal info to use unrelated features. Never make the app unusable because a user said "no" to a permission (unless the feature truly can't work without it).
- **Ask for permissions at the right moment** (when the feature is used), not all at app launch. Pre-permission screens must not use words like "Allow" that trick users into thinking it's the system prompt.
- **App Tracking Transparency (5.1.2)**: if the app or an SDK tracks users across other companies' apps/sites (IDFA, ad attribution, Facebook SDK with tracking), it must show the ATT prompt and include `NSUserTrackingUsageDescription`. No tracking before the user says yes. Don't offer rewards for allowing tracking.
- **Third-party AI (5.1.2(i))**: if personal data (messages, photos, voice, documents, profile info) is sent to an outside AI model, the app must clearly say which provider gets what, and get the user's explicit consent **in the app** before the first send. A privacy-policy update alone has been rejected. Users who say no should still be able to use the rest of the app where possible.
- **App Privacy "nutrition label"** in App Store Connect must match what the app *and every SDK* (analytics, crash reporting, ads, auth) actually collect.
- **Health, kids, financial, location data** have extra rules (5.1.3, 1.3, 5.1.1(ix)); flag if any apply.

## Payments (Section 3)

- **Digital goods or features unlocked in the app** (premium plans, coins, AI credits, content) must use Apple in-app purchase (3.1.1). Physical goods/services used outside the app (food, rides, tickets) must *not* use in-app purchase. Rules for linking to outside payment differ by country (US external links are allowed under rules updated in 2025–2026; check the live guidelines).
- **Restore Purchases** button for non-consumables and subscriptions.
- **Subscriptions (3.1.2)**: the paywall must clearly show price, length of each period, what's included, free-trial terms, and working links to Terms of Use (EULA) and Privacy Policy. The App Store description must also link the Terms of Use. Subscriptions must give ongoing value.
- All in-app purchase products must be created in App Store Connect and **submitted with the build**.
- Don't show fake discounts or misleading prices (new 2.3.14 about discount claims in store creative, Oct 2026: verify on the live page).

## Content and design

- **4.2 Minimum functionality**: must feel like a real app with native value, not just a website in a WebView. Add features that use the phone (offline, notifications, camera, etc.) if it's mostly web.
- **4.3 Spam**: no near-duplicate apps; if similar to others, make the unique value obvious.
- **4.8 Login services**: if the app uses a third-party or social login (Google, Facebook, etc.) for the main account, it must also offer an equivalent option that limits data to name + email, lets users hide their email, and doesn't track them (Sign in with Apple meets this). Not needed if only the company's own email/password login is used.
- **1.2 User-generated content** (posts, chat, comments, profiles, and per 2026 updates, AI-generated content and random/anonymous chat): needs a way to filter bad content, report content, block users, and a published way to contact the developer. Must act on reports fast.
- **1.1 / 1.3 Kids & safety**: no offensive content; apps in the Kids category have strict rules (no third-party ads/analytics in most cases).
- **4.5.4 Push notifications** must not be required for the app to work and must not be used for marketing unless the user opted in (with a way to opt out).
- **5.2 Intellectual property**: no using other brands, logos, characters, Apple product images, or copyrighted music/media without permission.
- **2.3.10**: don't mention other platforms (e.g. "Android", "Google Play") in the app or metadata.

## Metadata (App Store Connect) (2.3) [mostly manual checks]

- App name (max 30 characters) and subtitle match the app; no keyword stuffing, no prices, no other brand names.
- Screenshots show the real app in use (not just a splash/login screen), for every required device size. No "beta", "test", "demo" anywhere.
- Description matches actual features; no hidden or unannounced features (Oct 2026 update made hidden features/obfuscation a standalone ban).
- **Age rating**: answer the updated age-rating questionnaire (new 13+, 16+, 18+ ratings, required since early 2026). Include questions about UGC, AI chat, messaging.
- Support URL and marketing URL load and have contact info.
- **Notes for Review**: a working demo account (username + password) that has data and access to all features including paid ones; explain anything non-obvious (special hardware, region-locked content, how to trigger features). Apple's Oct 2026 update made Notes for Review requirements more specific. If the app needs special hardware or setup, attach a demo video.
- Backend and all features must be **live and working during review** (not a staging server that might go down).
- EU: provide Digital Services Act trader status if distributing in the EU.
