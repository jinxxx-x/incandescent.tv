#!/usr/bin/env bash
# Commit current changes to a review branch and push it. Does NOT touch the
# live site: only pushes to `main` deploy.
#   scripts/preview.sh "Short description of the change" [branch]
set -euo pipefail
cd "$(dirname "$0")/.."
MSG="${1:?Usage: scripts/preview.sh \"commit message\" [branch]}"
BRANCH="${2:-preview}"

if [ "$BRANCH" = "main" ]; then
  echo "Refusing: use scripts/push-live.sh to publish to main." >&2; exit 1
fi

git fetch -q origin main
if git show-ref --verify -q "refs/heads/$BRANCH"; then
  git checkout -q "$BRANCH"
else
  git checkout -q -b "$BRANCH" origin/main
fi

if git diff --name-only HEAD -- public/shared | grep -q .; then
  scripts/bump-cache.sh
fi

git add -A
if git diff --cached --quiet; then
  echo "Nothing to commit."
else
  git commit -q -m "$MSG"
fi
git push -q -u origin "$BRANCH"

REPO_URL="$(git remote get-url origin | sed -E 's#(git@github.com:|https://github.com/)#https://github.com/#; s#\.git$##')"
echo "Pushed to branch '$BRANCH' (not live)."
echo "Review the diff: $REPO_URL/compare/main...$BRANCH"
echo "Run locally:     scripts/serve.sh"
