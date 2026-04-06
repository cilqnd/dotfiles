#!/usr/bin/env bash
set -euo pipefail

current="$(yabai -m query --windows --window | jq -r '.id')"

if [ -z "${current:-}" ] || [ "$current" = "null" ]; then
  exit 1
fi

is_floating="$(yabai -m query --windows --window "$current" | jq -r '."is-floating" // false')"

if [ "$is_floating" = "false" ]; then
  # tile -> float
  yabai -m window "$current" --toggle float
  ~/.config/yabai/stack-floats-bottom-right.sh
else
  # float -> tile
  yabai -m window "$current" --layer normal >/dev/null 2>&1 || true
  yabai -m window "$current" --toggle float
  yabai -m space --balance
fi
