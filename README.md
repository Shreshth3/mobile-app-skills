# Mobile App Skills

AI skills that check your mobile app **before** you submit it to the Apple App Store or Google Play, so you can fix problems now instead of getting rejected later.

Works with **Claude Code**, **Codex**, **Antigravity** and **Gemini CLI**. Every tool gets the exact same skill.

## What's inside

| Skill | What it does |
|---|---|
| `mobile-app-store-audit` | A full pre-submission audit: security holes, Apple and Google requirements, and the most common rejection reasons. It also searches the web for any new rules at the time you run it. It writes a report (`APP_STORE_AUDIT.md`) with every issue and how to fix it. |

## Setup (2 minutes)

### Easiest: let your AI do it

Open Claude Code, Codex, Antigravity or Gemini CLI and paste this:

> Clone https://github.com/Shreshth3/mobile-app-skills into a folder on my computer, then install its skills by following the "Setup" section of its README. Tell me when it's done.

Then **restart** the AI tool so it loads the new skill.

### Or do it yourself

**Mac / Linux** (in Terminal):

```bash
git clone https://github.com/Shreshth3/mobile-app-skills.git
cd mobile-app-skills
./install.sh
```

**Windows** (in PowerShell):

```powershell
git clone https://github.com/Shreshth3/mobile-app-skills.git
cd mobile-app-skills
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

The installer copies each skill folder from `skills/` into:

| Tool | Folder |
|---|---|
| Claude Code | `~/.claude/skills/` |
| Codex and Antigravity | `~/.agents/skills/` |
| Gemini CLI | `~/.gemini/skills/` |

(For AI agents doing the setup: if you can't run the script, just copy each folder in `skills/` into those folders yourself. Older Codex versions use `~/.codex/skills/` instead of `~/.agents/skills/`.)

## How to use it

1. Open your AI tool **in your app's project folder**.
2. Ask something like:
   - "Do a thorough audit of my app before I publish it."
   - "Review my app for any issues before I submit to the App Store and Google Play."
   - "Is my app ready to submit?"
3. The AI will research the latest rules, check your code, and write `APP_STORE_AUDIT.md` in your project.
4. Read the report, then say "Fix the issues" (or pick the ones you want fixed).

Tip: if the skill doesn't start on its own, say "use the mobile-app-store-audit skill".

## Updating

```bash
cd mobile-app-skills
git pull
./install.sh        # or .\install.ps1 on Windows
```

## Note

This skill helps you catch problems early, but it can't promise approval. Apple and Google make the final call, and their rules change often. The built-in checklists were last researched in **December 2026**. The skill also searches for newer rules every time it runs.
