#!/usr/bin/env bash
# Rebuild every version of ResCycler used in the study, side by side.
# Usage: scripts/reproduce.sh [output-folder]   (default: ./versions)
set -euo pipefail
HERE="$(cd "$(dirname "$0")/.." && pwd)"
OUT="${1:-versions}"
BASE=821d8e3
mkdir -p "$OUT"
if [ ! -d "$OUT/.rescycler" ]; then
  git clone --quiet https://github.com/yurykoretskiy/rescycler.git "$OUT/.rescycler"
fi
make_version () {   # name, then patches to apply, then optional AGENTS.md source
  local name="$1"; shift
  rm -rf "$OUT/$name"; mkdir -p "$OUT/$name"
  git -C "$OUT/.rescycler" archive "$BASE" | tar -x -C "$OUT/$name"
  for p in "$@"; do (cd "$OUT/$name" && git apply "$HERE/conditions/$p"); done
  echo "built $OUT/$name"
}
make_version 1-original
make_version 2-improved-docs 2-improved-docs/diff.patch
make_version 3-agents-md 3-agents-md/diff.patch
make_version rule-in-docs rule-test/rule-in-docs.patch
make_version rule-in-agents-md
cp "$HERE/conditions/rule-test/AGENTS.md" "$OUT/rule-in-agents-md/AGENTS.md"
echo "Done. Give each folder to your agent with the prompts in tasks/."
