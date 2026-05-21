#!/usr/bin/env bash
# pr-autopilot.sh — Commit, push, and open a PR using Claude Code
# Usage: ./pr-autopilot.sh "short description of what you built"

set -euo pipefail

if ! command -v claude &>/dev/null; then
  echo "Error: claude is not installed. Run: npm install -g @anthropic-ai/claude-code"
  exit 1
fi

if ! git rev-parse --is-inside-work-tree &>/dev/null; then
  echo "Error: not inside a git repository"
  exit 1
fi

DESCRIPTION="${1:-}"

STAGED=$(git diff --cached --name-only 2>/dev/null || true)
UNSTAGED=$(git diff --name-only 2>/dev/null || true)
UNTRACKED=$(git ls-files --others --exclude-standard 2>/dev/null || true)

if [ -z "$STAGED" ] && [ -z "$UNSTAGED" ] && [ -z "$UNTRACKED" ]; then
  echo "No changes found. Nothing to commit."
  exit 0
fi

if [ -z "$STAGED" ]; then
  echo "No staged changes found. Staging all modified and new files..."
  git add -A
fi

echo "Changes to be committed:"
git diff --cached --stat
echo ""

PROMPT="commit, push, and open a PR"
if [ -n "$DESCRIPTION" ]; then
  PROMPT="${PROMPT}. Context about these changes: ${DESCRIPTION}"
fi

echo "Handing off to Claude Code..."
echo ""
claude "$PROMPT"
