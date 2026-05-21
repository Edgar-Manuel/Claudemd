# PR Autopilot

From a working directory with changes to an open Pull Request — in one command.

Claude reads your diff, writes a structured commit message following your project's conventions, pushes the branch, and creates a PR with a meaningful description.

## Usage

```bash
# Stage your changes first (or let the script do it)
git add .

# Then run:
claude "commit, push, pr"
```

That's it. Claude will:
1. Read the diff to understand what changed
2. Inspect recent commits to learn your project's commit message style
3. Write a commit message that follows that style
4. Push the branch to origin
5. Create a Pull Request with a summary, what changed, and why

## With the shell script

The script adds a few conveniences: it stages all changes, passes a description hint, and prints the PR URL when done.

```bash
./pr-autopilot.sh "add user avatar upload feature"
```

## Script: pr-autopilot.sh

```bash
#!/usr/bin/env bash
# pr-autopilot.sh — Commit, push, and open a PR using Claude Code
# Usage: ./pr-autopilot.sh "short description of what you built"

set -euo pipefail

DESCRIPTION="${1:-}"

if [ -z "$(git diff --cached --name-only)$(git diff --name-only)" ]; then
  echo "No changes to commit."
  exit 0
fi

# Stage everything if nothing is staged yet
if [ -z "$(git diff --cached --name-only)" ]; then
  echo "Staging all changes..."
  git add -A
fi

PROMPT="commit, push, pr"
if [ -n "$DESCRIPTION" ]; then
  PROMPT="commit, push, and open a PR. Context for the PR description: $DESCRIPTION"
fi

echo "Handing off to Claude Code..."
claude "$PROMPT"
```

## Tips

- Run `git add -p` before the script to stage only specific chunks
- Claude follows your project's commit convention — if you use Conventional Commits, it will too
- You can customize the prompt: `claude "commit with message 'fix: resolve race condition in auth', push, and open a draft PR"`
- Works best after `/install-github-app` which gives Claude access to your GitHub repo context
