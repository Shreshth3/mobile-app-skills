# Things both stores reject for

Researched December 2026. These apply to the App Store *and* Google Play.

## The app must be finished and working

- **No crashes** on launch or on any main screen. If possible, do a release build and open every screen. Look for unhandled errors, force-unwraps (`!`) on data that can be missing, missing null checks on API responses, and startup code that crashes without internet.
- **No placeholder content**: search for `lorem ipsum`, `TODO`, `FIXME`, `coming soon`, `test`, `dummy`, `example.com`, `placeholder`, `asdf`, empty screens, buttons that do nothing, `alert("not implemented")`.
- **No dev / debug leftovers**: debug menus, "skip login", dev tools overlays, console spam, `__DEV__`-only code paths reachable in release, staging/localhost URLs, test API keys (e.g. Stripe `pk_test_`), Expo Go-only features.
- **All links work**: privacy policy, terms, support, social links, "rate us", help pages.
- **Works with bad or no internet**: show a friendly error, not a blank screen or endless spinner.
- **Works for a brand-new user**: first launch, sign-up, empty states (no data yet), onboarding. Reviewers start fresh.
- **Works on different screen sizes**: small phones, large phones, tablets if supported; dark mode if the system uses it (text still readable).

## Reviewers must be able to get in

- If the app needs a login, provide a **demo account** (username + password) in the review notes / App access section. The account must work, not need 2FA codes sent to your phone, have sample data, and unlock all features (including paid ones, or explain how to test them in sandbox).
- If features depend on location, special hardware, an invite code, or a QR code, explain how to test them (or provide a video).
- The backend must be **live during review** (days to weeks). Not a laptop server, free tier that sleeps, or staging that gets reset.

## Privacy basics

- Working privacy policy link in the app and in the store console.
- In-app account deletion if there are accounts.
- Only request permissions you use, with clear explanations, at the moment you need them.
- Store privacy forms (Apple App Privacy, Google Data safety) match what the app and *all SDKs* actually do.
- Tell users and ask permission before sending their personal data to AI providers or other third parties.

## Honest metadata

- Name, description, screenshots and preview videos show the real current app.
- No mentions of the *other* store/platform, no "beta"/"test" labels, no fake claims or reviews.
- Age / content rating answered truthfully (UGC, chat, AI features, gambling-like mechanics, and mature content all affect it).

## Content safety

- User-generated content (including AI-generated content): report, block, filter, moderation, and contact info.
- No hateful, violent, sexual (especially involving minors), dangerous or illegal content.
- Medical, financial, legal or safety claims must be accurate and appropriately disclaimed; some categories need extra documents (e.g. licenses, regulated finance/health).

## Legal and business

- You own or have rights to every name, logo, image, font, song and piece of content used.
- Terms of Service if the app has accounts, purchases or UGC.
- Digital purchases use the store's billing system (unless an allowed exception applies).
- Developer account info (name, address, contact) is correct; organization accounts need a D-U-N-S number.
