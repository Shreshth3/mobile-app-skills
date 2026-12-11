#!/usr/bin/env bash
# Installs every skill in ./skills for Claude Code, Codex and Gemini CLI.
# Safe to run again: it replaces old copies with the latest version.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

# Where each tool looks for personal (all-project) skills:
#   Claude Code -> ~/.claude/skills
#   Codex + Antigravity -> ~/.agents/skills
#   Gemini CLI  -> ~/.gemini/skills
TARGETS=("$HOME/.claude/skills" "$HOME/.agents/skills" "$HOME/.gemini/skills")

for skill in "$REPO_DIR"/skills/*/; do
  name="$(basename "$skill")"
  for target in "${TARGETS[@]}"; do
    mkdir -p "$target"
    rm -rf "${target:?}/$name"
    cp -R "$skill" "$target/$name"
    echo "Installed $name -> $target/$name"
  done
done

echo
echo "Done! Restart Claude Code / Codex / Antigravity / Gemini so they pick up the new skill."
