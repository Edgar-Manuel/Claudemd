# Multi-Agent Parallel Development

Run multiple Claude Code instances in parallel — each working on an independent feature branch — without any conflicts.

## The problem

A single Claude Code session is sequential. For large features or multiple independent tasks, you want Claude running on all of them simultaneously.

## The solution: git worktrees + tmux

`git worktree` creates isolated checkouts of your repo — each with its own working directory and branch — without cloning the repo multiple times. Combine with `tmux` to run Claude in each one.

## Setup

```bash
# Install tmux if you don't have it
brew install tmux        # macOS
apt install tmux         # Ubuntu/Debian
```

## Quick usage

```bash
# From your repo root:

# 1. Create a worktree for a new feature
git worktree add ../my-project-feature-auth feature/auth

# 2. Open Claude Code in that worktree
cd ../my-project-feature-auth
claude

# 3. In another terminal, do the same for another feature
git worktree add ../my-project-feature-payments feature/payments
cd ../my-project-feature-payments
claude
```

Both Claude instances work independently. They share the same `.git` history but have separate working directories, so there are no conflicts.

## Automated setup with tmux

Use the script below to spawn N parallel sessions at once:

```bash
./multi-agent.sh "fix authentication bug" "refactor payment module" "write API docs"
```

## Script: multi-agent.sh

```bash
#!/usr/bin/env bash
# Usage: ./multi-agent.sh "task 1" "task 2" "task 3"
# Each task gets its own git worktree and tmux pane with Claude Code

set -e

REPO_ROOT=$(git rev-parse --show-toplevel)
REPO_NAME=$(basename "$REPO_ROOT")
SESSION="claude-parallel"
BASE_BRANCH=$(git rev-parse --abbrev-ref HEAD)

# Create tmux session
tmux new-session -d -s "$SESSION" -x 220 -y 50

PANE=0
for TASK in "$@"; do
  # Sanitize task name for branch
  BRANCH_SUFFIX=$(echo "$TASK" | tr ' ' '-' | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9-]//g' | cut -c1-40)
  BRANCH="claude/$(date +%s)-${BRANCH_SUFFIX}"
  WORKTREE_PATH="/tmp/${REPO_NAME}-${BRANCH_SUFFIX}"

  # Create worktree
  git worktree add "$WORKTREE_PATH" -b "$BRANCH" "$BASE_BRANCH"

  if [ $PANE -eq 0 ]; then
    tmux send-keys -t "$SESSION:0" "cd $WORKTREE_PATH && claude '$TASK'" Enter
  else
    tmux split-window -t "$SESSION" -h
    tmux send-keys -t "$SESSION" "cd $WORKTREE_PATH && claude '$TASK'" Enter
    tmux select-layout -t "$SESSION" tiled
  fi

  PANE=$((PANE + 1))
done

tmux attach -t "$SESSION"
```

Make it executable:
```bash
chmod +x multi-agent.sh
```

## Cleanup

```bash
# Remove a worktree when done
git worktree remove /tmp/my-project-feature-auth

# List all active worktrees
git worktree list

# Remove all tmp worktrees at once
git worktree list --porcelain | grep "worktree /tmp" | awk '{print $2}' | xargs -I{} git worktree remove {}
```

## Tips

- Each Claude instance operates fully independently — give them unrelated tasks
- Changes in one worktree don't affect others until you merge
- You can open VS Code or any editor in each worktree independently
- Commits from all worktrees show up in the same `git log` once branches are merged
