#!/usr/bin/env bash
set -euo pipefail

# 現在のフォーカスを保存
current="$(yabai -m query --windows --window | jq -r '.id')"
windows="$(yabai -m query --windows --space)"

echo "$windows" | jq -r '.[].id' | while read -r id; do
  is_floating="$(yabai -m query --windows --window "$id" | jq -r '."is-floating" // false')"
  if [ "$is_floating" = "false" ]; then
    yabai -m window "$id" --toggle float
  fi
done

~/.config/yabai/stack-floats-bottom-right.sh

# フォーカス戻す
if [ -n "${current:-}" ] && [ "$current" != "null" ]; then
  yabai -m window --focus "$current"
fi
