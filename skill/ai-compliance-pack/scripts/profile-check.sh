#!/bin/sh
# Usage: sh profile-check.sh <profile.md>
# Checks that a system profile has no empty required field and no contradiction
# between data, personal_data, vendors and models.
# Exit codes: 0 clean, 1 findings, 2 usage or input error.
set -eu
[ $# -eq 1 ] || { echo "usage: profile-check.sh <profile.md>" >&2; exit 2; }
file=$1
[ -f "$file" ] && [ -r "$file" ] || { echo "cannot read: $file" >&2; exit 2; }
[ -s "$file" ] || { echo "empty file: $file"; exit 1; }
found=0
get() {
  sed -n "s/^$1:[[:space:]]*//p" "$file" | head -n 1
}
for key in name purpose users models data personal_data vendors country eu_market role owner review_date; do
  value=$(get "$key")
  if [ -z "$value" ]; then
    echo "$file: empty or missing field: $key"
    found=1
  fi
done
personal=$(get personal_data | tr 'A-Z' 'a-z')
data=$(get data | tr 'A-Z' 'a-z')
vendors=$(get vendors | tr 'A-Z' 'a-z')
models=$(get models | tr 'A-Z' 'a-z')
if [ "$personal" = "no" ]; then
  case $data in
    *personal*|*email*|*customer*|*patient*|*employee*)
      echo "$file: contradiction: personal_data is no but data mentions personal data"
      found=1 ;;
  esac
fi
if [ "$vendors" = "none" ]; then
  case $models in
    *api*|*hosted*|*saas*)
      echo "$file: contradiction: vendors is none but models are consumed through a hosted service"
      found=1 ;;
  esac
fi
if [ "$found" -eq 0 ]; then
  echo "$file: profile ok"
fi
exit "$found"
