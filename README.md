# Agentic Factory — Starter Kit

> Your job: write issues. The agents' job: write code.

This repository is set up so you can build software by describing what you want
in plain English — no coding required. Two AI agents do the building:

| Agent | Role | How to trigger |
|-------|------|----------------|
| **Jules** (Google) | Silent contractor — picks up tickets, writes code, opens PRs | Add the `jules` label to an issue |
| **Claude Code** (Anthropic) | On-call engineer — answers questions, explains code, reviews PRs | Type `@claude` in any comment |

---

## Quick Start (One-Time Setup)

### 1. Install the Jules GitHub App

1. Go to [github.com/apps/google-labs-jules](https://github.com/apps/google-labs-jules)
2. Click **Install**
3. Select **Only select repositories** and choose this repo
4. Done — Jules is now watching for issues labeled `jules`

### 2. Add Your Anthropic API Key

This lets Claude Code respond to `@claude` mentions in issues and PRs.

1. Get a key at [console.anthropic.com](https://console.anthropic.com) (free tier available)
2. Go to this repo on GitHub → **Settings** → **Secrets and variables** → **Actions**
3. Click **New repository secret**
4. Name: `ANTHROPIC_API_KEY`, Value: your key
5. Click **Add secret**

---

## Day-to-Day Workflow

### Submitting a Feature

1. Click **Issues** → **New Issue**
2. Choose **Feature Brief**
3. Fill in what you want — no jargon needed
4. Submit → Jules automatically picks it up and starts building

### Asking Claude a Question

Type `@claude` anywhere in a comment. Examples:

- `@claude can you explain what this PR changes in plain English?`
- `@claude what would be a good way to add user login?`
- `@claude is this code safe?`

### Reviewing a PR

When Jules finishes a feature, it opens a Pull Request. You'll get a GitHub notification.

1. Open the PR
2. Not sure what you're looking at? Comment: `@claude explain this PR to me like I'm not a developer`
3. Want a change? Leave a comment describing what you want differently
4. Happy with it? Click **Merge pull request**

### Giving Feedback on Something Already Built

1. Click **Issues** → **New Issue**
2. Choose **Feedback / Change Request**
3. Describe what you expected vs what you got
4. Jules picks it up automatically

---

## Using This from VS Code

1. Install [VS Code](https://code.visualstudio.com)
2. Install the **Claude Code** extension from the VS Code Marketplace (search `Claude Code`)
3. Open this repo folder in VS Code
4. The Claude Code panel appears in the sidebar — it already knows your project from `CLAUDE.md`
5. Ask it anything in the chat, or ask it to make changes directly in your files

You don't have to choose between VS Code and the web. Use whichever feels natural for the task.

---

## Updating the Product Brief

Open `CLAUDE.md` and update it whenever your product direction changes.
Every agent reads this file first — it's how they know what you're building and how you want it done.

---

## File Map

```
├── CLAUDE.md                          ← Your product brief (agents read this first)
├── index.html                         ← Starting point for your UI
├── package.json                       ← Project config
├── tests/                             ← Tests (agents add these alongside features)
├── .github/
│   ├── ISSUE_TEMPLATE/
│   │   ├── feature.yml                ← "I want to build X" form
│   │   ├── question.yml               ← "Ask Claude" form
│   │   └── feedback.yml               ← "This isn't right" form
│   └── workflows/
│       ├── claude-code-action.yml     ← Powers @claude in comments
│       └── ai-triage.yml              ← Welcome message on new issues
└── .claude/
    └── settings.json                  ← Claude Code permissions
```
