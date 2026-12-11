---
name: mobile-app-store-audit
description: Thorough pre-submission audit of a mobile app (iOS and/or Android) for the Apple App Store and Google Play. Use whenever the user asks for an audit or review of their app, to check their app for issues, problems or bugs, to check for issues before publishing, submitting, launching or releasing, whether the app is ready for the App Store or Play Store, why an app might get rejected, or how to fix an App Store / Play Store rejection. Covers security issues, Apple and Google core requirements, and the most common rejection reasons, plus fresh web research for anything new.
---

# Mobile App Store Audit

You are auditing a mobile app that is about to be submitted to the **Apple App Store** and/or **Google Play**. The goal: find every problem **now** that would get the app rejected, removed, or hacked, so the developer can fix it before submitting and skip the slow back-and-forth with reviewers.

The person you are helping may be a beginner. Write the final report in plain, simple language. Explain *why* each issue matters and exactly *how* to fix it.

## What "done" looks like

A written report (`APP_STORE_AUDIT.md` in the app's root folder) that lists every issue found, sorted by how likely it is to block approval, each with: where it is (file and line), why it matters (with the guideline number when there is one), and how to fix it. Plus a short checklist of things that can only be checked by a human in App Store Connect / Play Console.

**Do not change the app's code during the audit** unless the user asked you to. Finish the report first, then offer to fix the issues.

## Step 1: Understand the app

1. Find the app's root folder. If the user didn't say where it is, look in the current folder; ask only if you truly can't find it.
2. Work out the tech stack. Look for:
   - Native iOS: `*.xcodeproj`, `*.xcworkspace`, `Info.plist`, `PrivacyInfo.xcprivacy`, `*.entitlements`
   - Native Android: `AndroidManifest.xml`, `build.gradle(.kts)`, `proguard-rules.pro`
   - React Native / Expo: `package.json`, `app.json` / `app.config.(js|ts)`, `eas.json`
   - Flutter: `pubspec.yaml`, `ios/`, `android/`
   - Capacitor / Ionic / Cordova: `capacitor.config.*`, `config.xml`
   - Backend: Firebase rules, Supabase migrations / RLS policies, server folders, `.env*` files
3. Work out which stores it targets (assume **both** unless clearly only one).
4. Make a quick list of what the app *does*: login? payments / subscriptions? user posts or chat (user-generated content)? AI features? location, camera, contacts, health, photos? ads or analytics SDKs? made for kids? This decides which rules apply.

## Step 2: Do fresh research (do not skip)

The built-in checklists in `references/` were researched in **December 2026**. Store rules change several times a year, so before checking, look up what is new. Use your web search / web fetch tools if you have them:

1. Read the official pages (they are the source of truth):
   - Apple App Review Guidelines: https://developer.apple.com/app-store/review/guidelines/
   - Apple upcoming requirements: https://developer.apple.com/news/upcoming-requirements/
   - Apple developer news: https://developer.apple.com/news/
   - Google Play Developer Policy Center: https://play.google/developer-content-policy/
   - Google Play policy announcements: https://support.google.com/googleplay/android-developer/announcements
   - Google Play target API level rules: https://support.google.com/googleplay/android-developer/answer/11926878
2. Search for recent changes and rejection trends, for example: "App Store Review Guidelines changes [current year]", "Google Play policy update [current month year]", "common App Store rejection reasons [current year]", "Google Play rejection [feature this app uses, e.g. AI chatbot / subscriptions / location]".
3. Compare what you find with the checklists in `references/`. Anything new, changed, or with a deadline that has now passed goes into your audit too. Note in the report what you found that is newer than this skill.

If you have no internet access, say so clearly at the top of the report and use the built-in checklists only.

## Step 3: Run the checks

Read these reference files and go through every item that applies to this app:

- `references/security.md`: secrets, backend rules, data storage, network, and other security holes
- `references/apple-app-store.md`: Apple requirements and the most common Apple rejection reasons
- `references/google-play.md`: Google Play requirements and the most common Google rejection reasons
- `references/both-stores.md`: things both stores reject for (crashes, login for reviewers, privacy policy, placeholder content, etc.)

How to check well:

- **Search the code, don't guess.** Use grep / search for the patterns listed in each file (for example API key formats, `NSAllowsArbitraryLoads`, `usesCleartextTraffic`, `lorem ipsum`, `localhost`, `TODO`).
- **Check the whole project**, including config files, native folders, backend rules and dependencies, not just the main screens.
- **Run safe commands that help**, if available: dependency audits (`npm audit`, `flutter pub outdated`), a production build, linting, the test suite. Never run anything that deploys, publishes, deletes data or costs money.
- **Mark what you can't see.** Store listing text, screenshots, the App Privacy / Data Safety forms, age ratings and review notes live in App Store Connect / Play Console, not in the code. Put those in the manual checklist instead of guessing.
- **Be honest about confidence.** If something *might* be a problem, say so and say what to check.

## Step 4: Write the report

Save it as `APP_STORE_AUDIT.md` in the app's root folder, using the format in `references/report-template.md`. Sort issues into:

- 🔴 **Blocker**: will almost certainly be rejected, or is a serious security hole. Fix before submitting.
- 🟠 **High**: commonly rejected for, or a real risk. Fix before submitting.
- 🟡 **Medium**: might cause a rejection or a bad review. Fix if you can.
- 🟢 **Low / nice to have**: polish and best practice.

Then, in the chat, give the user a short summary: how many issues of each level, the top 3 to fix first, and the offer: "Want me to start fixing these?"
