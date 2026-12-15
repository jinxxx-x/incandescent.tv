#!/usr/bin/env bash
# Serve the site locally at http://localhost:8788 (no Node needed).
set -euo pipefail
cd "$(dirname "$0")/.."
PORT="${1:-8788}"
echo "Serving public/ at http://localhost:$PORT  (Ctrl+C to stop)"
exec python3 -m http.server "$PORT" --directory public
