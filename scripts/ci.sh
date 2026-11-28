#!/usr/bin/env bash
# This repo's own checks. The shared check workflow (rjstone/plugin-ci) runs it in CI; run it
# by hand before committing. Claude Code validation is separate (see CLAUDE.md).
set -euo pipefail
cd "$(dirname "$0")/.."
npm test
node scripts/build.ts --check
npm run typecheck
python3 -m unittest discover -s tests -v
if [ -n "${CI_BADGES:-}" ]; then echo 'python|python|3.x stdlib|blue' >> "$CI_BADGES"; fi
