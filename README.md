# Agentic Factory — Starter Kit

> Your job: write issues. The agents' job: write code. Your job again: verify on your phone and approve.

This is a reusable template for building software with AI agents — no coding required.
Two agents do the building. You do the approving.

| Agent | Role | How to trigger |
|-------|------|----------------|
| **Jules** (Google) | Silent contractor — picks up issues, writes code, opens PRs | Add the `jules` label to an issue |
| **Claude Code** (Anthropic) | On-call engineer — explains code, answers questions, reviews PRs | Type `@claude` in any comment |

---

## Quick Start (One-Time Setup — ~5 min)

```bash
git clone <your-repo-url>
cd agentic-factory
./setup.sh
```

Then follow the printed instructions to:
1. Rename the repo to `agentic-factory` (GitHub Settings)
2. Install the Jules GitHub App
3. Add your `ANTHROPIC_API_KEY` secret
4. Connect Vercel or Netlify for preview deployments (free)
5. Fill in `CLAUDE.md` with what you're building

**No local setup?** Open the repo in [GitHub Codespaces](https://github.com/features/codespaces) — everything is pre-configured, runs in your browser.

---

## Day-to-Day Workflow

### Writing a feature (from your phone)

1. GitHub → **Issues** → **New Issue** → choose **Feature Brief**
2. Answer the three questions in plain English — no jargon needed
3. Submit — Jules is automatically notified and starts building

**Tips for good issues:**
- Be specific about what "done" looks like ("I can click a button and see X")
- One feature per issue — Jules works best on focused, vertical slices
- If Jules asks clarifying questions before starting, answer them in the thread

### Asking Claude a question

Type `@claude` anywhere in a comment:

- `@claude what does this PR change?`
- `@claude is this safe to merge?`
- `@claude what would be the simplest way to add user login?`

### Reviewing a PR Jules opened

1. Open the PR — Claude has already posted a plain-English summary at the top
2. Read the summary: it tells you what changed and whether it's safe to merge
3. Click the **preview URL** (posted by Vercel or Netlify) to see the feature live on your phone
4. Happy? Click **Merge pull request**
5. Want changes? Leave a comment — Jules or Claude will handle it

### Cleaning something up

1. Issues → **New Issue** → choose **Clean Up / Tech Debt**
2. Describe what's messy and why it matters
3. Jules handles it and opens a PR

---

## If Something Breaks

Go to **Actions** → **Revert Last Merge** → click **Run workflow** → follow the prompts.
This creates a rollback PR automatically. You don't need to know git.

---

## What Happens Automatically

| Event | What fires |
|-------|-----------|
| New issue created | Welcome comment explaining how to use Jules and Claude |
| `jules` label added | Claude checks the issue is clear; Jules starts building |
| PR opened | CI (lint + tests) runs; Claude posts a plain-English summary |
| PR preview deployed | Vercel/Netlify posts a clickable preview URL |
| Something merges to main | Entry added to the `📦 Shipped` changelog issue |
| 1st of each month | Claude checks if `CLAUDE.md` is still accurate |

---

## Privacy Notice

> Jules sends your code and issues to **Google's API**.
> Claude Code sends your code and issues to **Anthropic's API**.
> Do not put passwords, customer personal data, or confidential business secrets in issues or code.

---

## Reusing This Template

1. Go to this repo on GitHub
2. Click **Use this template** → **Create a new repository**
3. Clone the new repo and run `./setup.sh`
4. Update `CLAUDE.md` with your new product description
5. Write your first issue

---

## File Map

```
├── CLAUDE.md                              ← Product brief (agents read this first — keep it updated)
├── index.html                             ← Starting point for your UI
├── package.json                           ← Project config
├── setup.sh                               ← One-time setup script
├── CONTRIBUTING.md                        ← Guide for human developers joining the project
├── tests/                                 ← Tests (agents add these alongside features)
├── .devcontainer/
│   └── devcontainer.json                  ← Codespaces config (open in browser, no install needed)
├── .github/
│   ├── dependabot.yml                     ← Weekly security scanning for dependencies
│   ├── ISSUE_TEMPLATE/
│   │   ├── feature.yml                    ← "I want to build X" form
│   │   ├── question.yml                   ← "Ask Claude" form
│   │   ├── refactor.yml                   ← "Clean this up" form
│   │   └── feedback.yml                   ← "This isn't right" form
│   └── workflows/
│       ├── ci.yml                         ← Lint + tests (required before any PR can merge)
│       ├── claude-code-action.yml         ← Powers @claude in comments
│       ├── ai-triage.yml                  ← Welcome message + clarification check
│       ├── pr-review.yml                  ← Auto plain-English PR summary
│       ├── shipped.yml                    ← Logs every merge to a changelog issue
│       ├── stale-claude-md.yml            ← Monthly CLAUDE.md freshness check
│       └── revert-last-merge.yml          ← One-click rollback from Actions UI
└── .claude/
    └── settings.json                      ← Claude Code permissions
```
