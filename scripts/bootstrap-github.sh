#!/usr/bin/env bash
# Creates the GitHub repository and sets it up like a work project:
# initial commit, labels, milestone, 8 issues from docs/plan/issues, squash merge, protected main.
# Создает репозиторий на GitHub и настраивает его как рабочий проект.
#
# Requirements / Требования: git, gh (after `gh auth login`).
# Run from the root of this folder / Запуск из корня этой папки:
#   ./scripts/bootstrap-github.sh                 # repo task-service, public
#   ./scripts/bootstrap-github.sh my-repo public
set -euo pipefail

REPO_NAME="${1:-task-service}"
VISIBILITY="${2:-public}"   # public | private
MILESTONE="Part 1: async task service"

cd "$(dirname "$0")/.."

command -v gh >/dev/null || { echo "GitHub CLI is required: https://cli.github.com"; exit 1; }
gh auth status >/dev/null 2>&1 || { echo "Run first: gh auth login"; exit 1; }

OWNER="$(gh api user -q .login)"
REPO="$OWNER/$REPO_NAME"
echo "==> Repository: $REPO ($VISIBILITY)"

# 1. Local git and initial commit
if [ ! -d .git ]; then
  git init -b main
fi
git add .
git commit -m "chore: repository setup (CI, templates, workflow, plan)" || echo "Nothing to commit"

# 2. GitHub repository + push
gh repo create "$REPO" "--$VISIBILITY" --source=. --remote=origin --push \
  --description "Distributed async task execution service: Kafka -> PostgreSQL -> worker pool -> REST"

# 3. Settings: squash only, delete branches after merge
gh repo edit "$REPO" \
  --enable-squash-merge \
  --enable-merge-commit=false \
  --enable-rebase-merge=false \
  --delete-branch-on-merge \
  --enable-issues

# 4. Labels
while IFS='|' read -r name color desc; do
  [ -z "$name" ] && continue
  gh label create "$name" --color "$color" --description "$desc" --force -R "$REPO" >/dev/null
done <<'EOF'
type:feature|1d76db|New functionality
type:bug|d73a4a|Bug
type:test|0e8a16|Tests and verification
type:docs|c5def5|Documentation
area:infra|5319e7|Build, Docker, CI
area:db|fbca04|PostgreSQL, migrations, transactions
area:kafka|f9a03f|Kafka
area:worker|0052cc|Worker pool, execution
area:api|bfd4f2|REST API
area:observability|006b75|Metrics, logs, health
EOF
echo "==> Labels created"

# 5. Milestone
gh api "repos/$REPO/milestones" -f title="$MILESTONE" \
  -f description="Async task execution service - part 1 / Сервис асинхронного выполнения задач - часть 1" >/dev/null
echo "==> Milestone created"

# 6. Issues (in order - they get numbers #1..#8)
for f in docs/plan/issues/*.md; do
  title="$(sed -n '1s/^# //p' "$f")"
  labels="$(sed -n '2s/^labels: //p' "$f")"
  body="$(mktemp)"
  tail -n +4 "$f" > "$body"
  url="$(gh issue create -R "$REPO" --title "$title" --label "$labels" --milestone "$MILESTONE" --body-file "$body")"
  rm -f "$body"
  echo "    $url"
done
echo "==> Issues created"

# 7. Protect main: PRs only, green CI required (job "build")
if gh api -X PUT "repos/$REPO/branches/main/protection" --input - >/dev/null 2>&1 <<'EOF'
{
  "required_status_checks": { "strict": true, "contexts": ["build"] },
  "enforce_admins": true,
  "required_pull_request_reviews": { "required_approving_review_count": 0 },
  "restrictions": null,
  "required_linear_history": true,
  "allow_force_pushes": false,
  "allow_deletions": false
}
EOF
then
  echo "==> main is protected: PRs only + green CI"
else
  echo "!!  Could not protect main (not available for private repos on the free plan)."
  echo "    Make the repo public or follow the PR-only rule manually."
fi

echo
echo "Done: https://github.com/$REPO"
echo "Next: git switch -c feature/1-project-skeleton"
