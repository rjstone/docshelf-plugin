#!/usr/bin/env bash
# This repo's own checks. The marketplace's shared check workflow (rjstone/plugin-marketplace) runs it in CI; run it
# by hand before committing. Claude Code validation is separate (see CLAUDE.md).
set -euo pipefail
cd "$(dirname "$0")/.."
npm test
node scripts/build.ts --check
npm run typecheck
python3 -m unittest discover -s tests -v
# README badges: the number of skills, and the Python note (appended only in CI).
if [ -n "${CI_BADGES:-}" ]; then
  skills=$(find skills -mindepth 2 -maxdepth 2 -name SKILL.md | wc -l | tr -d ' ')
  echo "skills|skills|$skills|blue" >> "$CI_BADGES"
  echo 'python|python|3.x stdlib|blue|python' >> "$CI_BADGES"
fi
