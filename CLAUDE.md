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

## Tech Stack

- **Frontend:** Plain HTML + vanilla JavaScript (keep it simple unless told otherwise)
- **Backend:** Node.js with no heavy frameworks unless the feature requires it
- **Tests:** Jest for unit tests
- **Deployment:** Designed to run as a static site or on a simple Node server

> Agents: always match this stack unless the issue explicitly requests something different.

## Coding Standards

- Write clean, readable code with short functions
- Add a comment for anything non-obvious
- Every new feature should have at least one test in `tests/`
- Never hardcode secrets or API keys — use environment variables
- Keep the codebase small and simple; avoid heavy dependencies

## How to Run the Project

```bash
# Install dependencies
npm install

# Run tests
npm test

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

## Tone

All agent responses and PR descriptions should be written in plain English,
avoiding jargon. The product lead is non-technical.
