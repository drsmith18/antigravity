# Product Brief — Agentic Factory

> This file is read by every AI agent (Claude Code, Jules) at the start of every session.
> Keep it updated — it is your standing brief to your AI development team.

## What This Product Is

<!-- TODO: Replace this section with your own product description -->
This is a starter template for an agentic development factory.
The product owner (you) writes GitHub Issues in plain English.
AI agents (Jules + Claude Code) implement the code, open PRs, and iterate on your feedback.

## Who It's For

<!-- TODO: Describe your target user -->
Example: "Small business owners who want a simple dashboard to track their inventory."

## Current Stack

- **Frontend:** Plain HTML + vanilla JavaScript (keep it simple unless told otherwise)
- **Backend:** Node.js with no heavy frameworks unless the feature requires it
- **Tests:** Jest for unit tests
- **Linting:** ESLint
- **Deployment:** Designed to run as a static site or on a simple Node server

> Agents: always match this stack unless the issue explicitly requests something different.
> If a different stack is needed, update this section before proceeding.

## Coding Standards

- Write clean, readable code with short functions — one job per function
- Add a comment for anything non-obvious
- Every new feature should have at least one test in `tests/`
- Never hardcode secrets or API keys — use environment variables
- Keep the codebase small and simple; avoid heavy dependencies
- Use **conventional commits**: `feat:`, `fix:`, `refactor:`, `chore:`, `docs:`
- Always reference the issue in every PR description: "closes #X"
- Prefer small, reversible changes over large rewrites — vertical slices, not big bangs

## How to Run the Project

```bash
# Install dependencies
npm install

# Run tests
npm test

# Check code style
npm run lint

# Start the app locally
npm start
```

## Label & Workflow Conventions

| Label | Meaning | Who picks it up |
|-------|---------|----------------|
| `jules` | Full implementation task — build this feature | Jules (Google) |
| `claude` | Question, analysis, or targeted help | Claude Code |
| `feedback` | Change request on an existing PR or feature | Jules |
| `needs-review` | PR is ready for human eyes | You (the product lead) |
| `in-progress` | An agent is actively working — do not assign a second agent | — |

## Agent Coordination

- When you begin work on an issue, apply the `in-progress` label
- When you open a PR, remove `in-progress` and add `needs-review`
- If you see `in-progress` already set, do not start — comment instead
- Every PR description must include "closes #X" linking back to the originating issue

## Tone

All agent responses and PR descriptions should be written in plain English,
avoiding jargon. The product lead is non-technical.

## Note on AI Code Quality

Research (Dec 2025) shows AI-generated code has ~2.7x more security vulnerabilities than
human-written code. The CI pipeline, preview deployments, and Claude's automated PR review
are the safety net. Always verify the preview URL before merging.
