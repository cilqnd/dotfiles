#!/usr/bin/env sh
set -euo pipefail

windows="$(yabai -m query --windows --space)"
current="$(yabai -m query --windows --window | jq -r '.id')"

if [ -z "${current:-}" ] || [ "$current" = "null" ]; then
  exit 1
fi

ids=($(echo "$windows" | jq -r '.[].id'))

count="${#ids[@]}"
if [ "$count" -le 1 ]; then
  exit 0
fi

for i in "${!ids[@]}"; do
  if [ "${ids[$i]}" = "$current" ]; then
    prev_index=$(( (i - 1 + count) % count ))
    yabai -m window --focus "${ids[$prev_index]}"
    exit 0
  fi
done
