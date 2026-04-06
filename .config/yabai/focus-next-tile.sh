#!/usr/bin/env sh
set -euo pipefail

windows="$(yabai -m query --windows --space)"
current="$(yabai -m query --windows --window | jq -r '.id')"

if [ -z "${current:-}" ] || [ "$current" = "null" ]; then
  exit 1
fi

ids="$(echo "$windows" | jq -r '.[] | select((."is-floating" // false) == false) | .id')"

if [ -z "${ids:-}" ]; then
  exit 0
fi

next_id="$(echo "$ids" | awk -v current="$current" '
  BEGIN { first=""; found=0 }
  {
    if (first == "") first = $0
    if (found == 1) { print $0; exit }
    if ($0 == current) found = 1
  }
  END {
    if (found == 1) print first
  }
')"

if [ -z "${next_id:-}" ]; then
  next_id="$(echo "$ids" | head -n1)"
fi

if [ -n "${next_id:-}" ] && [ "$next_id" != "$current" ]; then
  yabai -m window --focus "$next_id"
fi
