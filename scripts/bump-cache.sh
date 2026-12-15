#!/usr/bin/env bash
# Bump the ?v= number on every shared/*.css and shared/*.js reference in
# public/*.html so browsers fetch the new file instead of a cached one.
# Run after editing anything in public/shared/.
set -euo pipefail
cd "$(dirname "$0")/.."
python3 - <<'PY'
import re, glob
for path in glob.glob('public/*.html'):
    s = open(path, encoding='utf-8').read()
    def bump(m):
        return f'{m.group(1)}?v={int(m.group(2)) + 1}' if m.group(2) else f'{m.group(1)}?v=1'
    new = re.sub(r'(shared/[\w.-]+\.(?:css|js))(?:\?v=(\d+))?', bump, s)
    if new != s:
        open(path, 'w', encoding='utf-8').write(new)
        print('bumped', path)
PY
