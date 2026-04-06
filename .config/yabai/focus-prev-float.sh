#!/usr/bin/env bash
set -euo pipefail

windows="$(yabai -m query --windows --space)"
current="$(yabai -m query --windows --window | jq -r '.id')"

ids="$(echo "$windows" | jq -r '.[] | select((."is-floating" // false) == true) | .id')"

if [ -z "${ids:-}" ]; then
  exit 0
fi

prev_id="$(echo "$ids" | awk -v current="$current" '
  BEGIN { prev=""; first=""; last="" }
  {
    if (first == "") first = $0
    if ($0 == current) {
      if (prev == "") print last
      else print prev
      exit
    }
    prev = $0
    last = $0
  }
  END {
    if (last != "" && current == first) print last
  }
')"

if [ -z "${prev_id:-}" ]; then
  prev_id="$(echo "$ids" | tail -n1)"
fi

if [ -n "${prev_id:-}" ]; then
  yabai -m window --focus "$prev_id"
fi
