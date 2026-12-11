# Google Play checklist

Researched December 2026. Policies live at the Google Play Developer Policy Center (https://play.google/developer-content-policy/). Always check the live pages for changes since this date (see SKILL.md Step 2). Google doesn't publish a ranked list of rejection reasons; the list below comes from Google's help pages plus many developer reports.

## Most common Google Play rejection reasons (fix these first)

1. **Production access denied for new personal accounts**: not enough real testing (see "Closed testing" below).
2. **Data safety form doesn't match the app**: the app or an SDK collects/shares data that the form doesn't declare.
3. **Privacy policy problems**: missing, broken, a PDF, behind a login, or not mentioning the app/developer.
4. **Permissions misuse**: asking for sensitive permissions (location in background, SMS, call log, all files, all photos, exact alarms, accessibility, installed-apps list) without a strong core reason and a matching declaration.
5. **App access**: the reviewer can't log in (no demo account given in Play Console → App content → App access).
6. **Broken functionality**: crashes, ANRs ("app not responding"), blank screens, features that don't work. The pre-launch report flags these.
7. **Misleading metadata**: title/description/screenshots don't match the app, keyword stuffing, "#1"/"best" claims, fake reviews or rankings.
8. **Account deletion** missing (in-app *and* web link).
9. **Minimum functionality / spam**: a website in a wrapper, or a copy of many similar apps.
10. **User-generated content and AI-generated content** without reporting and moderation.

## Build and technical gates

- **Target API level**: new apps and updates must target **Android 16 (API 36)** or higher since August 31, 2026 (Wear OS / Automotive: API 35; TV / XR: API 34). Check `targetSdkVersion` / `targetSdk` in `build.gradle`, `app.json` (`expo-build-properties`), Flutter `android/app/build.gradle`. Existing apps must target at least API 35 to stay visible to new users on newer Android versions.
- **16 KB memory page size**: apps targeting Android 15+ with native code (`.so` files from NDK, React Native, Flutter, game engines, some SDKs) must support 16 KB page sizes (required for new apps/updates since November 2025). Check that React Native / Flutter / NDK / native SDK versions are new enough.
- **Android App Bundle (`.aab`)** for upload; Play App Signing enrolled.
- `versionCode` increases with every upload.
- Release build is signed with the upload key, not debuggable, not using debug config.
- **Foreground services**: apps targeting API 34+ must declare a `foregroundServiceType` for each foreground service and fill in the Foreground service declaration in Play Console (often with a short video showing the feature).

## Closed testing (new personal developer accounts)

- Personal developer accounts created after **November 13, 2023** must run a **closed test with at least 12 testers who stay opted in for 14 days in a row** before they can apply for production.
- Internal testing doesn't count. Testers should actually open and use the app over the 14 days (not install once and forget). Push updates during the test based on feedback.
- The production access application asks how you tested, what feedback you got, and what you changed. Vague answers ("it works fine") are a common reason for "more testing required". Write specific answers.
- Organization accounts (with a D-U-N-S number) skip this rule. Developer identity verification must be complete for all accounts.

## Privacy and user data (User Data policy)

- **Privacy policy**: required for basically all apps. Link it in Play Console **and** inside the app. It must be a live, public, non-PDF web page that names the app/developer and explains what data is collected, how it's used and shared, retention, and deletion.
- **Data safety form**: must accurately list all data the app *and its SDKs* collect and share (analytics, crash reporting, ads, auth, AI providers), whether it's encrypted in transit, and whether users can request deletion. Check SDK docs for what they collect.
- **Account deletion**: if users can create an account, they must be able to request deletion of the account and its data **inside the app** and through a **web link** entered in Play Console (so people who uninstalled can still delete). Deleting must remove the data (not just deactivate), except what the law requires you to keep (say what's kept and why).
- **Prominent disclosure**: before collecting personal or sensitive data in ways users might not expect (especially location in the background, contacts, installed apps), show an in-app screen explaining what and why, *before* the system permission prompt, and get consent.
- **AI / third-party sharing**: if user data is sent to an outside AI provider, declare it in the Data safety form and privacy policy.

## Permissions (only ask for what's needed)

Look at every `<uses-permission>` in the merged `AndroidManifest.xml` (including ones added by libraries; check `android/app/build/intermediates/merged_manifests` after a build, or the library docs). For each one, confirm the app really uses it. Extra attention:

- `ACCESS_BACKGROUND_LOCATION`: needs a declaration form + video; only for a core feature.
- `READ_MEDIA_IMAGES` / `READ_MEDIA_VIDEO`: only allowed when broad photo access is core to the app (e.g. gallery app). Otherwise use the **Android photo picker** (no permission needed). A very common rejection since 2025.
- `READ_EXTERNAL_STORAGE` / `WRITE_EXTERNAL_STORAGE`: usually not needed on modern Android; `MANAGE_EXTERNAL_STORAGE` (all files) needs a declaration and is rarely approved.
- `READ_SMS`, `SEND_SMS`, `READ_CALL_LOG`, etc.: only for default SMS/phone apps or approved exceptions.
- `QUERY_ALL_PACKAGES`: needs a declaration; use `<queries>` for specific apps instead.
- `SCHEDULE_EXACT_ALARM` / `USE_EXACT_ALARM`: only for alarm/calendar-type core features.
- `REQUEST_INSTALL_PACKAGES`, accessibility services, VPN service, `SYSTEM_ALERT_WINDOW`: restricted.
- `com.google.android.gms.permission.AD_ID`: only if the app (or an ad SDK) uses the advertising ID; match the Advertising ID declaration in Play Console.

## Payments

- Digital goods and features sold in the app (premium, subscriptions, coins, AI credits) must use **Google Play Billing**, except where alternative billing programs or legal changes apply in a country (US rules changed in 2025–2026; check the live Payments policy).
- Subscriptions: clearly show price, billing period, free-trial terms, and how to cancel. Don't trick users into subscribing.
- Physical goods and real-world services must *not* use Play Billing.

## Content and design

- **App content section in Play Console** (all required before release): privacy policy, app access (demo login), ads declaration (does the app contain ads?), content rating questionnaire (IARC), target audience and content, data safety, government apps, financial features, health apps, news, and any other declarations listed.
- **Target audience includes children** → the Families policy applies: only Families-certified ad SDKs, no precise location, careful data collection, appropriate content.
- **User-generated content**: needs terms users agree to, in-app reporting of bad content and users, blocking, and active moderation.
- **AI-generated content** (chatbots, image generators): must prevent restricted content (sexual content involving minors, harmful content, deceptive deepfakes, etc.) and include an **in-app way to report or flag offensive AI output**.
- **Ads**: no ads that cover content unexpectedly, are hard to close, appear on lock screen, or interfere with normal use. Ads must match the app's content rating.
- **Minimum functionality / spam**: not just a WebView of a website, not a duplicate of many similar apps, must work offline gracefully or show a helpful message.
- **Impersonation / IP**: no using other companies' names, logos or icons in a way that suggests affiliation.

## Store listing (mostly manual checks)

- Title max 30 characters; no emojis, all caps (unless brand), "best", "#1", "free", prices or promos in the title or icon.
- Short description (80) and full description (4000) match real features; no keyword stuffing or lists of unrelated keywords; no fake testimonials.
- Icon 512×512 PNG; feature graphic 1024×500; at least 2 screenshots showing the actual app.
- Contact email (required) works; website and privacy policy links work.
- Pre-launch report in Play Console: review crashes, accessibility and security warnings before sending for review.
