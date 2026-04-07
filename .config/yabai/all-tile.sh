#!/usr/bin/env bash
set -euo pipefail

windows="$(yabai -m query --windows --space)"

echo "$windows" | jq -r '.[] | select((."is-floating" // false) == true) | .id' | while read -r id; do
  [ -n "$id" ] || continue
  yabai -m window "$id" --toggle float >/dev/null 2>&1 || true
done

yabai -m space --balance
