#!/usr/bin/env bash
# multi-agent.sh — Run multiple Claude Code instances in parallel
# Usage: ./multi-agent.sh "task 1" "task 2" "task 3"
# Each task gets its own git worktree and tmux pane with Claude Code running.

set -euo pipefail

if [ $# -eq 0 ]; then
  echo "Usage: $0 \"task 1\" \"task 2\" ..."
  echo "Example: $0 \"fix auth bug\" \"add payment endpoint\" \"update README\""
  exit 1
fi

if ! command -v tmux &>/dev/null; then
  echo "Error: tmux is required. Install with: brew install tmux (macOS) or apt install tmux (Linux)"
  exit 1
fi

if ! command -v claude &>/dev/null; then
  echo "Error: claude is not installed. Run: npm install -g @anthropic-ai/claude-code"
  exit 1
fi

REPO_ROOT=$(git rev-parse --show-toplevel 2>/dev/null || { echo "Error: not inside a git repository"; exit 1; })
REPO_NAME=$(basename "$REPO_ROOT")
SESSION="claude-parallel-$(date +%s)"
BASE_BRANCH=$(git rev-parse --abbrev-ref HEAD)

echo "Starting ${#} parallel Claude Code sessions..."
echo "Base branch: $BASE_BRANCH"
echo "tmux session: $SESSION"
echo ""

tmux new-session -d -s "$SESSION" -x 220 -y 50

PANE=0
WORKTREES=()

for TASK in "$@"; do
  BRANCH_SUFFIX=$(echo "$TASK" | tr ' ' '-' | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9-]//g' | cut -c1-40)
  BRANCH="claude/$(date +%s)-${BRANCH_SUFFIX}"
  WORKTREE_PATH="/tmp/${REPO_NAME}-${BRANCH_SUFFIX}"

  # Remove existing worktree at same path if leftover
  if [ -d "$WORKTREE_PATH" ]; then
    git worktree remove "$WORKTREE_PATH" --force 2>/dev/null || rm -rf "$WORKTREE_PATH"
  fi

  git worktree add "$WORKTREE_PATH" -b "$BRANCH" "$BASE_BRANCH" --quiet
  WORKTREES+=("$WORKTREE_PATH")

  echo "  [$((PANE+1))] Branch: $BRANCH"
  echo "      Task:   $TASK"

  if [ $PANE -eq 0 ]; then
    tmux send-keys -t "$SESSION:0" "cd '$WORKTREE_PATH' && claude '$TASK'" Enter
  else
    tmux split-window -t "$SESSION" -h
    tmux send-keys -t "$SESSION" "cd '$WORKTREE_PATH' && claude '$TASK'" Enter
    tmux select-layout -t "$SESSION" tiled
  fi

  PANE=$((PANE + 1))
done

echo ""
echo "All sessions started. Attaching to tmux..."
echo "Press Ctrl+B then arrow keys to switch panes. Ctrl+B D to detach."

tmux attach -t "$SESSION"
