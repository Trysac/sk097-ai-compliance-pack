#!/bin/sh
# Runs the lite script on the fixtures, checks the skill frontmatter and the README length.
# Exit 0 only when every check passes.
set -eu
here=$(cd "$(dirname "$0")/.." && pwd)
cd "$here"
fails=0
script=skill/ai-compliance-pack/scripts/profile-check.sh
sh -n "$script" || fails=$((fails + 1))
expect() {
  want=$1
  fixture=$2
  got=0
  sh "$script" "tests/fixtures/$fixture" >/dev/null || got=$?
  if [ "$got" -eq "$want" ]; then
    echo "PASS $fixture exit $got"
  else
    echo "FAIL $fixture expected $want got $got"
    fails=$((fails + 1))
  fi
}
expect 0 complete.md
expect 1 empty-field.md
expect 1 contradiction-data.md
expect 1 contradiction-vendors.md
expect 1 empty-file.md
got=0
sh "$script" >/dev/null 2>&1 || got=$?
if [ "$got" -eq 2 ]; then echo "PASS usage exit 2"; else echo "FAIL usage expected 2 got $got"; fails=$((fails + 1)); fi
# contradiction fixture must name the contradiction
sh "$script" tests/fixtures/contradiction-data.md | grep -q contradiction || { echo "FAIL contradiction not reported"; fails=$((fails + 1)); }
skill=skill/ai-compliance-pack/SKILL.md
head -n 1 "$skill" | grep -qx -- '---' || { echo "FAIL frontmatter start"; fails=$((fails + 1)); }
grep -q '^name: ai-compliance-pack$' "$skill" || { echo "FAIL frontmatter name"; fails=$((fails + 1)); }
grep -q '^description: ".*"$' "$skill" || { echo "FAIL frontmatter description"; fails=$((fails + 1)); }
lines=$(wc -l < README.md | tr -d ' ')
if [ "$lines" -le 80 ]; then echo "PASS README $lines lines"; else echo "FAIL README $lines lines"; fails=$((fails + 1)); fi
if [ "$fails" -eq 0 ]; then echo "all checks passed"; else echo "$fails check(s) failed"; fi
[ "$fails" -eq 0 ]
