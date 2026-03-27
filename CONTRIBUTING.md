# Contributing

Welcome! This project is primarily built by AI agents (Jules and Claude Code),
but human developers are welcome too. Here's how things work.

## How the pipeline works

1. Issues are written in plain English and labeled
2. **Jules** (Google) picks up issues labeled `jules` and opens PRs autonomously
3. **Claude Code** (Anthropic) responds to `@claude` mentions in comments
4. The product lead approves PRs after CI passes and a preview URL is verified
5. Nothing merges to `main` without a PR — no direct pushes

## If you're writing code as a human

- **Never push directly to `main`** — branch protection will reject it
- Open a PR from a feature branch and get at least one approval
- Run `npm test` and `npm run lint` locally before pushing
- Follow conventional commits: `feat:`, `fix:`, `refactor:`, `chore:`, `docs:`
- Reference the issue your work closes: `closes #X` in the PR description

## Getting your environment running

```bash
# Option A: local setup
npm install
npm test        # run tests
npm run lint    # check code style
npm start       # start the app on port 3000

# Option B: open in GitHub Codespaces (no local install needed)
# Click the Code button on the repo → Codespaces → New codespace
```

## Using Claude for help

Type `@claude` in any PR or issue comment. Examples:

- `@claude explain what this function does`
- `@claude is there a simpler way to do this?`
- `@claude does this change have any security concerns?`

## Questions?

Open an issue using the "Ask Claude" template — Claude Code will respond in the thread.
