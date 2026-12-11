# Report template

Use this format for `APP_STORE_AUDIT.md`. Keep the language simple. Someone new to app publishing should understand every line.

```markdown
# App Store Readiness Audit: <App name>

**Date:** <today>  ·  **Stores:** <App Store / Google Play / both>  ·  **Tech stack:** <e.g. Expo (React Native) + Supabase>

## Summary

<2–4 sentences: is the app ready? What are the biggest problems?>

| Level | Count |
|---|---|
| 🔴 Blocker | N |
| 🟠 High | N |
| 🟡 Medium | N |
| 🟢 Low | N |

**Fix these first:**
1. <most important issue>
2. <second>
3. <third>

## New things found in today's research

<Rules or deadlines found online that are newer than the skill's built-in checklists, with links. Or "Nothing new found" / "No internet access: used built-in checklists only".>

## Issues

### 🔴 Blockers

#### 1. <Short title>
- **Store:** Apple / Google / Both / Security
- **Where:** `path/to/file.ext:123`
- **Problem:** <what is wrong, in plain words>
- **Why it matters:** <the rule (e.g. Apple 5.1.1(v)) or the risk>
- **How to fix:** <clear steps>

<repeat for each issue, then the 🟠 High, 🟡 Medium, 🟢 Low sections>

## Manual checklist (check these yourself in the store consoles)

These can't be checked from the code. Tick each one before submitting.

### Apple App Store Connect
- [ ] App Privacy answers match what the app and its SDKs collect
- [ ] Age rating questionnaire answered (including UGC / AI / chat questions)
- [ ] Screenshots show the real app, for every required device size
- [ ] Privacy policy URL and support URL work
- [ ] Notes for Review include a working demo account and explain anything tricky
- [ ] All in-app purchases / subscriptions are attached to this version
- [ ] <anything app-specific>

### Google Play Console
- [ ] Closed test done (12+ testers, 14 days) if this is a new personal account
- [ ] Data safety form matches the app and its SDKs
- [ ] App access: demo login provided
- [ ] Content rating, target audience, ads, and other App content declarations done
- [ ] Account deletion web link added
- [ ] Permission declarations done (background location, photos, foreground services…) if used
- [ ] Pre-launch report checked for crashes
- [ ] <anything app-specific>

## What was checked

<Short list: which folders/files were reviewed, which commands were run, and anything that could not be checked and why.>
```
