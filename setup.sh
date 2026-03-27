#!/usr/bin/env bash
# Agentic Factory — One-Time Setup
# Run this once after cloning the template. Takes about 5 minutes.
# Requires: Node.js, npm, and the GitHub CLI (gh) — both free to install.

set -e

echo ""
echo "========================================"
echo "  Agentic Factory — Setup"
echo "========================================"
echo ""

# ── 1. Install dependencies ──────────────────────────────────────────────────
echo "▶ Installing Node.js dependencies..."
npm install
echo "  Done."
echo ""

# ── 2. Create GitHub labels ──────────────────────────────────────────────────
echo "▶ Creating GitHub labels..."

create_label() {
  gh label create "$1" --color "$2" --description "$3" --force 2>/dev/null || true
}

create_label "jules"        "0075ca" "Jules implements this autonomously"
create_label "claude"       "6f42c1" "Claude Code answers or assists"
create_label "in-progress"  "e4e669" "An agent is actively working on this"
create_label "needs-review" "d93f0b" "Ready for product lead to review"
create_label "feedback"     "f9d0c4" "Change request on an existing feature"
create_label "urgent"       "b60205" "Needs immediate attention"
create_label "refactor"     "bfd4f2" "Code clean-up or restructuring"
create_label "dependencies" "0075ca" "Dependency update"
create_label "changelog"    "ededed" "Running shipped log"
create_label "chore"        "ededed" "Maintenance task"

echo "  Done."
echo ""

# ── 3. Set branch protection on main ─────────────────────────────────────────
echo "▶ Setting branch protection on main..."

gh api repos/:owner/:repo/branches/main/protection \
  --method PUT \
  --header "Accept: application/vnd.github+json" \
  --input - <<'EOF'
{
  "required_status_checks": {
    "strict": true,
    "contexts": ["test"]
  },
  "enforce_admins": false,
  "required_pull_request_reviews": {
    "required_approving_review_count": 1,
    "dismiss_stale_reviews": true
  },
  "restrictions": null,
  "allow_force_pushes": false,
  "allow_deletions": false
}
EOF

echo "  Done. Direct pushes to main are now blocked."
echo ""

# ── 4. Next steps (manual) ───────────────────────────────────────────────────
echo "========================================"
echo "  NEXT STEPS (manual, ~5 min)"
echo "========================================"
echo ""
echo "1. RENAME THIS REPO (if not done yet)"
echo "   GitHub → Settings → General → Repository name → agentic-factory → Rename"
echo ""
echo "2. INSTALL JULES"
echo "   Go to: https://github.com/apps/google-labs-jules"
echo "   Click Install → select THIS repo only"
echo ""
echo "3. ADD YOUR ANTHROPIC API KEY"
echo "   Go to: https://console.anthropic.com → API Keys → Create key"
echo "   Then: GitHub repo → Settings → Secrets and variables → Actions"
echo "   → New repository secret → Name: ANTHROPIC_API_KEY → paste your key"
echo ""
echo "4. CONNECT VERCEL OR NETLIFY (free — gets you preview URLs on every PR)"
echo "   Vercel: https://vercel.com → Add New Project → Import this repo"
echo "   Netlify: https://app.netlify.com → Add new site → Import from Git"
echo ""
echo "5. UPDATE CLAUDE.md"
echo "   Open CLAUDE.md and fill in:"
echo "   - 'What This Product Is' — describe your app in 1–2 sentences"
echo "   - 'Who It's For' — describe your target user in one sentence"
echo ""
echo "========================================"
echo "  YOU'RE READY."
echo "  Write your first issue. Jules will build it."
echo "========================================"
echo ""
