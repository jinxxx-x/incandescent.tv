#!/usr/bin/env bash
# Publish the current branch to the live site by fast-forwarding `main`.
# GitHub Actions then deploys public/ to GitHub Pages.
# Fast-forward only: refuses rather than overwrite someone else's commits.
set -euo pipefail
cd "$(dirname "$0")/.."

if ! git diff --quiet || ! git diff --cached --quiet; then
  echo "Uncommitted changes. Run scripts/preview.sh first." >&2; exit 1
fi

git fetch -q origin main
if ! git merge-base --is-ancestor origin/main HEAD; then
  echo "main has commits this branch doesn't. Update first:" >&2
  echo "  git pull --rebase origin main   (then re-run this script)" >&2
  exit 1
fi
if [ "$(git rev-parse HEAD)" = "$(git rev-parse origin/main)" ]; then
  echo "Already live: nothing new to publish."; exit 0
fi

echo "Publishing these commits:"
git log --oneline origin/main..HEAD
git push -q origin HEAD:main
SHA="$(git rev-parse HEAD)"
echo "Pushed $(git rev-parse --short HEAD) to main."

if command -v gh >/dev/null 2>&1; then
  echo "Waiting for the deploy..."
  for _ in $(seq 1 30); do
    RUN="$(gh run list -b main -L 5 --json databaseId,headSha -q ".[] | select(.headSha==\"$SHA\") | .databaseId" 2>/dev/null | head -1 || true)"
    [ -n "$RUN" ] && break; sleep 5
  done
  if [ -n "${RUN:-}" ]; then
    gh run watch "$RUN" --exit-status && echo "Deploy succeeded. Live in about a minute (Cmd+Shift+R to refresh)."
  else
    echo "Couldn't find the deploy run; check the Actions tab on GitHub."
  fi
else
  echo "Deploy started. Check the Actions tab on GitHub for status."
fi
