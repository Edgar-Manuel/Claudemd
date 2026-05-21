# Prompt Library

Ready-to-use prompts for Claude Code, organized by task. Copy and paste directly into your Claude Code session.

## Categories

- [Codebase Understanding](#codebase-understanding)
- [Planning](#planning)
- [Debugging](#debugging)
- [Refactoring](#refactoring)
- [Git & GitHub](#git--github)
- [Code Review](#code-review)
- [Testing](#testing)
- [Documentation](#documentation)
- [Security](#security)

---

## Codebase Understanding

**Orient yourself in a new repo:**
```
Read the codebase and give me:
1. The main architecture pattern (MVC, hexagonal, feature-based, etc.)
2. The entry point and how a request flows through the system
3. The 3 most important files to understand first
4. Any unusual conventions or things that might surprise me
```

**Understand a specific component:**
```
How is @<filename> used? Show me the main callers and explain
what it's responsible for. Check if there are related tests
that illustrate expected behavior.
```

**Understand historical decisions:**
```
Why does <functionName> have this signature / so many parameters?
Check the git history for context about why it was built this way.
```

**Find your own contributions:**
```
List all commits I made in the last 2 weeks with a one-line summary of each change.
```

---

## Planning

**Plan before coding (always recommended):**
```
Before writing any code, create a detailed step-by-step plan for:
[describe the feature or fix]

The plan should include:
- Files that will need to change
- New files to create
- Potential side effects or risks
- Anything you need clarified before starting

Share the plan for my approval. Do not write any code yet.
```

**Estimate scope:**
```
I want to [describe change]. Without writing code, tell me:
- How many files will change?
- What's the riskiest part?
- Is there anything that could break unexpectedly?
- Rough effort estimate (small / medium / large)?
```

---

## Debugging

**Failing test:**
```
This test is failing:

[paste test name and error output]

Read the test file and the relevant source. Check recent git history
for context. Find the root cause and fix it. Explain what caused it.
```

**Unexpected behavior in production:**
```
Users are reporting [describe symptom]. 
The relevant code path starts at [function/route/component].
Read through the full execution path and find where this could go wrong.
Propose a fix and explain your reasoning.
```

**Find all usages:**
```
Find all places where <functionName> is called.
Check that each caller handles the return value correctly
and passes valid arguments. Report anything suspicious.
```

---

## Refactoring

**Safe refactor:**
```
Refactor <file or function> to <goal — e.g., "extract the validation logic into a separate function">.

Rules:
- Do not change any observable behavior
- Run the tests after each change to verify nothing broke
- If you encounter ambiguity, stop and ask me
```

**Reduce complexity:**
```
This function is too complex:

@<filename>:<line range>

Break it down into smaller, well-named helpers. Keep the public interface identical.
Explain what each extracted piece does.
```

---

## Git & GitHub

**Full autopilot (most used):**
```
commit, push, pr
```

**Controlled commit:**
```
Write a commit message for the staged changes following
the Conventional Commits format. Show it to me before committing.
```

**Understand what changed:**
```
Summarize the diff between this branch and main.
Focus on what behavior changed, not just what lines changed.
```

**Find who to ask:**
```
I need to understand <area of code>. Who has written the most
code in this area recently? Show me their name and what they changed.
```

---

## Code Review

**Senior engineer review:**
```
Review this code as a senior engineer. Focus on:
- Logic errors and edge cases (especially around nulls, empty collections, concurrency)
- Security issues (injection, improper auth checks, data exposure)
- Performance problems (N+1 queries, unnecessary allocations)
- Things that will be hard to maintain or understand in 6 months

Be direct. Skip style nits and formatting — those are for the linter.
```

**Security-focused review:**
```
Review this code for security issues:
- Injection vulnerabilities (SQL, command, XSS)
- Authentication and authorization gaps
- Sensitive data exposure (logs, error messages, API responses)
- Insecure dependencies

For each issue found, explain the risk and suggest a fix.
```

---

## Testing

**Generate tests for existing code:**
```
Write comprehensive tests for @<filename>.

Cover:
- Happy paths
- Edge cases (empty input, null, max values)
- Error conditions

Follow the testing style already used in this project.
```

**Find untested code:**
```
Which functions in @<filename> have no test coverage?
List them and suggest what edge cases are worth testing for each.
```

---

## Documentation

**Document a module:**
```
Write clear documentation for @<filename>. 
Include: what it does, when to use it, parameters, return values, and one example.
Match the documentation style used elsewhere in the project.
```

**Generate a changelog entry:**
```
Based on the commits since [tag or date], write a changelog entry
in the style of Keep a Changelog. Group changes by type: Added, Changed, Fixed, Removed.
```

---

## Security

**Audit a file:**
```
Security audit @<filename>. Look for:
- Any place where user input reaches a shell, SQL query, or eval
- Missing input validation
- Hardcoded credentials or secrets
- Overly broad permissions

Report findings with severity (critical / high / medium / low) and a suggested fix for each.
```

**Check for secrets in history:**
```
Check the git history for any accidentally committed secrets, tokens, or passwords.
Search for common patterns: API keys, connection strings, private keys.
```
