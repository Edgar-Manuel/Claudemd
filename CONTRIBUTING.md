# Contributing

Contributions are what make this resource valuable. Here's how to add yours.

## What we're looking for

- **CLAUDE.md templates** for popular stacks not yet covered
- **Prompts** you use regularly and have found reliable
- **Workflow scripts** that automate repetitive tasks
- **Corrections** to anything that's inaccurate or outdated

## How to contribute

1. Fork the repo and create a branch: `git checkout -b add-laravel-template`
2. Make your changes following the guidelines below
3. Open a Pull Request with a clear description of what you're adding and why it's useful

## Guidelines

### CLAUDE.md templates

A good template:
- Is specific to the stack, not generic
- Lists the actual commands someone would run in that project (`npm run dev`, not `start the app`)
- Explains conventions that Claude wouldn't infer from reading code alone
- Has a "What NOT to do" section with at least 2-3 real gotchas
- Uses relative paths that match the actual project structure

Name the folder after the stack: `templates/laravel/`, `templates/svelte-kit/`, etc.

### Prompts

A good prompt:
- Has been used in real work and produced good results
- Is specific enough to be actionable, not a vague instruction
- Includes placeholders in `[square brackets]` where the user fills in context
- Is placed in the right section of `prompts/README.md`

### Workflow scripts

A good script:
- Has a README explaining the problem it solves and how to use it
- Handles missing dependencies gracefully (check for `tmux`, `claude`, etc.)
- Uses `set -euo pipefail` for safety
- Works on both macOS and Linux when possible

## Template for a new CLAUDE.md

```markdown
# Project: [Your App Name]

## Stack
- [List main technologies]

## Project Structure
[Directory tree showing key folders]

## Development Commands
[The commands someone runs daily]

## Coding Conventions
[Rules Claude wouldn't infer from code]

## Testing
[How to run tests, test file naming, test patterns used]

## What NOT to do
[Real gotchas specific to this stack]
```
