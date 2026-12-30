#!/usr/bin/env bash
set -euo pipefail

# Installs the bundle globally (user-level), so every project sees these skills.
# Global dirs: ~/.claude/skills, ~/.codex/skills, ~/.cursor/skills, ~/.junie/skills,
# ~/.pi/agent/skills, ~/.config/opencode/skills. The lock is ~/.agents/.skill-lock.json.

source "$(cd "$(dirname "$0")" && pwd)/skills.sh"

install_skills() {
  local repo="$1"
  shift
  local name
  local skill_args=()
  for name in "$@"; do
    skill_args+=(--skill "$name")
  done
  npx --yes "$skills_cli" add "$repo" -g -y "${agents[@]}" "${skill_args[@]}"
}

install_skills "$dean_source" "${dean_skills[@]}"
install_skills "$huryn_source" "${huryn_skills[@]}"
install_skills "$anthropic_source" "${anthropic_skills[@]}"
install_skills vepanimas/skills "${repo_skills[@]}"

# The official YouTrack skill ships with the JetBrains youtrack CLI. It installs globally by default.
if command -v youtrack >/dev/null; then
  youtrack skill install youtrack-cli --agent claude-code
else
  echo "Skipped youtrack-cli: run 'brew install jetbrains/utils/youtrack' and 'youtrack auth login', then rerun." >&2
fi
