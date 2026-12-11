# Apple App Store checklist

Researched December 2026. Numbers like "5.1.1" are sections of Apple's App Review Guidelines.

## Most common rejection reasons

1. **2.1 App Completeness**: crashes, broken links or buttons, placeholder content, a demo login that doesn't work, in-app purchases not submitted with the build.
2. **5.1.1 Privacy**: no in-app account deletion, vague permission messages, missing privacy policy link, asking for data the app doesn't need, forcing login where no account is needed.
3. **4.2 Minimum functionality**: a website in a wrapper, or too simple to be useful.
4. **2.3 Accurate metadata**: screenshots, name or description don't match the app.
5. **4.3 Spam**: too similar to other apps. Since mid-2026 Apple names crowded categories (dating, flashlight, wallpaper, fortune telling).
6. **3.1.1 In-app purchase**: digital content or features sold without Apple IAP, or no "Restore Purchases".
7. **4.8 Login services**: Google/Facebook login without an equally private option such as Sign in with Apple.
8. **5.1.2(i) Third-party AI**: sending personal data to an outside AI (OpenAI, Anthropic, Gemini, etc.) without telling the user which provider and getting in-app consent first. A privacy-policy update alone has been rejected.

## Technical requirements

- Built with **Xcode 26+ and the iOS 26 SDK** (required since April 28, 2026).
- **Privacy manifest** (`PrivacyInfo.xcprivacy`) declaring "required reason" APIs, plus SDKs recent enough to ship their own manifests.
- Every permission has a **specific purpose string** (`NS…UsageDescription`) saying why, with an example.
- `ITSAppUsesNonExemptEncryption` set.
- **iPad**: reviewers often test on iPad. Layout must not break, or the app must be iPhone-only.
- No private APIs (2.5.1). Over-the-air updates must not add features or change the app's purpose (2.5.2).
- Only the `UIBackgroundModes` the app really uses (2.5.4).

## Privacy

- Privacy policy link in the app **and** in App Store Connect, covering data collected, sharing (including SDKs and AI providers), retention and deletion.
- **In-app account deletion (5.1.1(v))** that actually deletes the account and data. Revoke Sign in with Apple tokens on deletion.
- Permissions asked when the feature is used, not all at launch. The app still works if the user says no.
- **App Tracking Transparency** prompt if the app or any SDK tracks users across apps; no tracking before consent.
- App Privacy labels match what the app **and every SDK** collect.

## Payments

- Subscription paywall shows price, period, trial terms, and links to Terms of Use (EULA) and Privacy Policy. Description also links the Terms.
- Physical goods and real-world services must not use IAP.
- No fake or misleading discounts (2.3.14, added Oct 2026).

## Content

- **1.2 User-generated content** (posts, chat, profiles, AI-generated content, random/anonymous chat): filtering, reporting, blocking, and published contact info.
- Push notifications not required to use the app; no marketing pushes without opt-in (4.5.4).
- No other brands' names, logos or content without permission (5.2). No mention of Android / Google Play (2.3.10).
- No hidden or undisclosed features (Oct 2026).
- Kids category apps have strict extra rules (1.3).

## App Store Connect (manual checks)

- Name ≤30 characters, no keyword stuffing. Screenshots show the real app for every required device size. No "beta"/"test".
- Updated **age rating questionnaire** answered (new 13+/16+/18+ ratings).
- Support URL works and has contact info.
- **Notes for Review**: working demo account with data and access to all features, plus explanations of anything non-obvious.
- Backend live during review.
- EU Digital Services Act trader status, if distributing in the EU.
