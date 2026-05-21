# awesome-claude-code [![Awesome](https://awesome.re/badge.svg)](https://awesome.re)

> A curated collection of templates, workflows, prompts and resources to get the most out of [Claude Code](https://claude.ai/code) — Anthropic's agentic CLI for developers.

**Claude Code** is not an autocomplete tool. It reads your entire codebase, navigates Git history, runs shell commands, and autonomously solves complex problems. This repository gives you everything to unlock that power from day one.

---

## Contents

- [Quick Start](#quick-start)
- [CLAUDE.md Templates](#claudemd-templates)
- [Prompts](#prompts)
- [Workflows](#workflows)
- [Keyboard Shortcuts](#keyboard-shortcuts)
- [MCP Servers](#mcp-servers)
- [Tips & Tricks](#tips--tricks)
- [Contributing](#contributing)

---

## Quick Start

```bash
npm install -g @anthropic-ai/claude-code
```

Run these once after installing:

| Command | What it does |
|---|---|
| `/terminal-setup` | Enables `Shift+Enter` for newlines in prompts |
| `/theme` | Switch between light, dark, and colorblind-friendly themes |
| `/install-github-app` | Lets you mention `@claudecode` in Issues and PRs |
| `/config` | Manage system notifications |

---

## CLAUDE.md Templates

A `CLAUDE.md` file at the root of your project is Claude Code's instruction manual — it tells Claude about your stack, conventions, and rules. Drop one in and Claude will instantly understand your project.

Pick the template that matches your stack and copy it to the root of your repo:

| Stack | Template | Includes |
|---|---|---|
| Next.js + TypeScript | [templates/nextjs/](templates/nextjs/CLAUDE.md) | App Router, Tailwind, Prisma |
| Python / FastAPI | [templates/python-fastapi/](templates/python-fastapi/CLAUDE.md) | Pydantic, SQLAlchemy, pytest |
| Python / Django | [templates/python-django/](templates/python-django/CLAUDE.md) | DRF, migrations, fixtures |
| React + Vite | [templates/react-vite/](templates/react-vite/CLAUDE.md) | TypeScript, React Query |
| Rust | [templates/rust/](templates/rust/CLAUDE.md) | Cargo, clippy, tokio |
| Go | [templates/golang/](templates/golang/CLAUDE.md) | Modules, testing, goroutines |
| Node.js / Express | [templates/node-express/](templates/node-express/CLAUDE.md) | TypeScript, Jest, Prisma |
| Monorepo (Turborepo) | [templates/monorepo-turbo/](templates/monorepo-turbo/CLAUDE.md) | pnpm workspaces, shared packages |

**How to use:**

```bash
# Copy a template to your project
cp templates/nextjs/CLAUDE.md /path/to/your/project/CLAUDE.md

# Then open Claude Code — it reads CLAUDE.md automatically
claude
```

> **Tip:** Use `#` inside Claude Code to add project-specific memories that persist across sessions.

---

## Prompts

Battle-tested prompts for common development tasks. Paste them directly into Claude Code.

### Codebase Understanding

```
Before touching any code, read the repo and tell me:
1. What is the main architecture pattern used?
2. Where is the entry point?
3. What are the 3 most important files I should know about?
4. Are there any unusual conventions I should follow?
```

```
Why does [functionName] take so many arguments? Check the git history and
explain the reasoning behind its current signature.
```

```
What did I change last week? List all my commits with a one-line summary each.
```

### Planning Before Coding

```
Before writing any code, create a step-by-step plan for [task].
Share the plan with me for approval. Do not write code until I say "go".
```

```
I need to add [feature]. Identify all files that will need to change,
list potential side effects, and propose a plan. Wait for my approval.
```

### Debugging

```
This test is failing: [paste test output]. 
Read the relevant source files and the git log for context.
Find the root cause and fix it. Explain what caused it.
```

```
Find all places where [functionName] is called and check if any caller
passes unexpected arguments or ignores the return value.
```

### Git Automation

```
commit, push, pr
```
> Claude reads the diff, writes a structured commit message following your project's convention, pushes the branch, and opens a Pull Request — all autonomously.

```
Create a commit for the staged changes. Follow the conventional commits format.
Then push and open a PR with a clear description of what changed and why.
```

### Refactoring

```
Refactor [file/function] to [goal]. 
Do not change behavior. Run tests after each change to confirm nothing breaks.
Stop and ask me if you encounter something ambiguous.
```

### Code Review

```
Review this PR diff as a senior engineer. Focus on:
- Logic errors or edge cases
- Security issues (injection, auth, data exposure)
- Performance concerns
- Things that will be hard to maintain
Be direct. Skip style nits.
```

---

## Workflows

### Multi-Agent Parallel Development

Run multiple Claude Code instances in parallel on independent branches using `tmux` and git worktrees. Each instance works on a separate feature without conflicts.

See [workflows/multi-agent/](workflows/multi-agent/README.md) for the full setup.

**Quick version:**

```bash
# Create an isolated worktree for a new feature
git worktree add ../my-project-feature-x feature/x

# Open Claude Code in that worktree
cd ../my-project-feature-x && claude
```

### PR Autopilot

From a dirty working directory to an open PR in one command:

```bash
# workflows/pr-autopilot.sh
./workflows/pr-autopilot.sh "add user authentication"
```

See [workflows/pr-autopilot/](workflows/pr-autopilot/README.md).

### GitHub Actions Integration

Use `@claudecode` directly in Issues and PRs after running `/install-github-app`:

```
@claudecode This test is flaky on CI. The error is [paste]. Can you find the root cause and open a fix PR?
```

---

## Keyboard Shortcuts

| Shortcut | Action |
|---|---|
| `Shift + Tab` | Toggle **Auto-Accept** mode — Claude edits files without confirmation (shell commands still require approval) |
| `#` | Add a persistent memory / rule for future sessions |
| `!` | Enter direct bash mode to run a shell command |
| `@` | Attach a file or folder to the current context |
| `Esc` | Safely cancel any running action without corrupting the session |
| `Esc Esc` | Navigate back through interaction history |
| `Ctrl + R` | Show full verbose output (what the model actually sees) |

---

## MCP Servers

Claude Code supports [MCP (Model Context Protocol)](https://modelcontextprotocol.io) servers to extend its capabilities with your team's tools.

```bash
# Add a local MCP server
claude mcp add my_server -- node path/to/server.js

# Add an npm-based MCP server
claude mcp add filesystem -- npx -y @modelcontextprotocol/server-filesystem /path/to/dir
```

**Useful community MCP servers:**

| Server | Install | What it adds |
|---|---|---|
| Filesystem | `npx @modelcontextprotocol/server-filesystem` | Read/write local files with granular permissions |
| Postgres | `npx @modelcontextprotocol/server-postgres` | Query your database in natural language |
| GitHub | `npx @modelcontextprotocol/server-github` | Read issues, PRs, and repo data |
| Brave Search | `npx @modelcontextprotocol/server-brave-search` | Web search from within Claude |
| Puppeteer | `npx @modelcontextprotocol/server-puppeteer` | Browser automation and screenshots |

---

## Tips & Tricks

**Multimodal input:** Drag and drop an image (mockup, screenshot, diagram) directly into the terminal. Claude will code from what it sees.

```bash
# Or pass an image path directly
claude "Build this UI" @/path/to/mockup.png
```

**Dictation on macOS:** Go to System Settings → Accessibility → Dictation. Press the dictation key twice to dictate prompts. Talk to Claude like you'd talk to another engineer.

**Give Claude space to plan:** Asking Claude to plan before coding produces dramatically better results than asking it to jump straight to implementation.

**Corporate policies:** Teams can pre-approve automated testing tools or block specific URLs at the infrastructure level via global policy files, so individuals don't get permission prompts for standard CI tools.

**Context without indexing:** Claude Code reads your codebase directly — no remote indexing, no vector DB, no setup. Your code never leaves your machine unless you're using Claude's API.

---

## Contributing

Contributions are welcome. Please read [CONTRIBUTING.md](CONTRIBUTING.md) before submitting a PR.

What we're looking for:
- New `CLAUDE.md` templates for popular stacks
- Useful prompts you use daily
- Workflow scripts that automate repetitive tasks
- MCP server recommendations with real-world use cases

---

## License

[Apache 2.0](LICENSE)
