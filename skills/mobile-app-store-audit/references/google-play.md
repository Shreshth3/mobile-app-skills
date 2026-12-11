# Google Play checklist

Researched December 2026. Google doesn't publish ranked rejection reasons; this list combines Google's help pages and many developer reports.

## Most common rejection reasons

1. **Production access denied** for new personal accounts: not enough real testing (see Closed testing).
2. **Data safety form doesn't match** what the app and its SDKs collect and share.
3. **Privacy policy problems**: missing, broken, a PDF, behind a login, or not naming the app/developer.
4. **Sensitive permissions** without a core reason and a matching declaration.
5. **App access**: no working demo login in Play Console → App content → App access.
6. **Broken functionality**: crashes, ANRs, blank screens (see the pre-launch report).
7. **Misleading metadata**: listing doesn't match the app, keyword stuffing, "#1"/"best" claims.
8. **Account deletion missing**, either in the app or as a web link.
9. **Minimum functionality / spam**: a website wrapper or a copy of many similar apps.
10. **User-generated and AI-generated content** without reporting and moderation.

## Technical requirements

- Target **Android 16 (API 36)** or higher for new apps and updates (since August 31, 2026).
- **16 KB page size** support if the app has native code, which includes React Native and Flutter (required since November 2025).
- Upload as `.aab` with Play App Signing; `versionCode` goes up every upload.
- A `foregroundServiceType` for each foreground service, plus the matching Play Console declaration.

## Closed testing (new personal accounts)

- Accounts created after November 13, 2023 need a **closed test with 12+ testers opted in for 14 days in a row** before applying for production. Internal testing doesn't count.
- Testers should really use the app. The production application needs specific answers about testing, feedback and changes made.
- Developer identity verification must be complete. Organization accounts need a D-U-N-S number.

## Privacy

- Privacy policy linked in Play Console **and** in the app.
- Data safety form matches the app and all SDKs, including AI providers.
- **Account deletion** both in the app **and** through a web link in Play Console. It must actually delete the data.
- **Prominent disclosure** screen before collecting sensitive data in unexpected ways (background location, contacts, installed apps).

## Permissions

Only request what's used, including permissions added by libraries. These need extra care:

- `ACCESS_BACKGROUND_LOCATION`: declaration + video.
- `READ_MEDIA_IMAGES` / `READ_MEDIA_VIDEO`: only if broad photo access is core. Otherwise use the photo picker (a very common rejection).
- `MANAGE_EXTERNAL_STORAGE`, `QUERY_ALL_PACKAGES`, SMS / call log, exact alarms, accessibility, `REQUEST_INSTALL_PACKAGES`: restricted, need declarations.
- `AD_ID`: must match the Advertising ID declaration.

## Payments

- Digital goods use **Google Play Billing** unless an alternative-billing exception applies (US rules changed in 2025–2026).
- Subscriptions clearly show price, period, trial terms and how to cancel.

## Content

- **App content declarations** all done: privacy policy, app access, ads, content rating, target audience, data safety, and any financial / health / government declarations.
- **Families policy** if the target audience includes children.
- **UGC**: terms, in-app reporting, blocking, moderation.
- **AI-generated content**: blocks restricted content and has an **in-app way to report offensive AI output**.
- Ads don't block content, aren't hard to close, and match the content rating.
- No impersonating other brands.

## Store listing (manual checks)

- Title ≤30 characters, no "best"/"#1"/"free"/emojis/prices. Descriptions match the app with no keyword stuffing.
- Icon 512×512, feature graphic 1024×500, real screenshots.
- Working contact email and privacy policy link.
