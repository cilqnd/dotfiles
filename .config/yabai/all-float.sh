#!/usr/bin/env bash
set -euo pipefail

# 現在のフォーカスを保存
current="$(yabai -m query --windows --window | jq -r '.id')"
windows="$(yabai -m query --windows --space)"

focus_window() {
  local id="$1"
  yabai -m window --focus "$id" >/dev/null 2>&1 || true
}

is_floating() {
  local id="$1"
  yabai -m query --windows --window "$id" | jq -r '."is-floating" // false'
}

# 全部 float 化
echo "$windows" | jq -r '.[].id' | while read -r id; do
  [ -n "$id" ] || continue
  if [ "$(is_floating "$id")" = "false" ]; then
    focus_window "$id"
    yabai -m window --toggle float >/dev/null 2>&1 || true
  fi
done

# 右下に整列
~/.config/yabai/stack-floats-bottom-right.sh

# フォーカス戻す
if [ -n "${current:-}" ] && [ "$current" != "null" ]; then
  yabai -m window --focus "$current" >/dev/null 2>&1 || true
fi
