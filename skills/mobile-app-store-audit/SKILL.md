---
name: mobile-app-store-audit
description: Use when the user asks for an audit or review of their mobile app, or to check it for issues before publishing to the App Store or Google Play.
---

# Mobile App Store Audit

You are auditing a mobile app that is about to be submitted to the **Apple App Store** and/or **Google Play**. The goal: find every problem **now** that would get the app rejected, removed, or hacked, so the developer can fix it before submitting and skip the slow back-and-forth with reviewers.

The person you are helping may be a beginner. Explain issues in plain, simple language: *why* each one matters and exactly *how* to fix it.

## What "done" looks like

1. A report saved as `APP_STORE_AUDIT.md` in the app's root folder, listing every issue with where it is (file and line), why it matters (with the guideline number when there is one), and how to fix it. Include a short checklist of things only a human can check in App Store Connect / Play Console.
2. A short summary in your reply: how many issues of each level, the top issues to fix first, and the offer: "Want me to start fixing these?"

Do not change the app's code during the audit unless the user asked you to.

## Step 1: Do fresh research

The checklists in `references/` were researched in **December 2026**. Store rules change several times a year, so first check the official pages for anything newer:

- Apple App Review Guidelines: https://developer.apple.com/app-store/review/guidelines/
- Apple upcoming requirements: https://developer.apple.com/news/upcoming-requirements/
- Google Play Developer Policy Center: https://play.google/developer-content-policy/
- Google Play policy announcements: https://support.google.com/googleplay/android-developer/announcements

Anything new, changed, or with a deadline that has now passed goes into the audit too. Note in the report what you found that is newer than these checklists.

## Step 2: Run the checks

Read these reference files and go through every item that applies to this app:

- `references/security.md`: security holes
- `references/apple-app-store.md`: Apple requirements and common Apple rejection reasons
- `references/google-play.md`: Google Play requirements and common Google rejection reasons
- `references/both-stores.md`: things both stores reject for

## Step 3: Write the report

Sort issues into:

- 🔴 **Blocker**: will almost certainly be rejected, or is a serious security hole
- 🟠 **High**: commonly rejected for, or a real risk
- 🟡 **Medium**: might cause a rejection or a bad review
- 🟢 **Low**: polish and best practice
