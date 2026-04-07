#!/usr/bin/env bash
set -euo pipefail

focus_window() {
  local id="$1"
  yabai -m window --focus "$id" >/dev/null 2>&1 || true
  sleep 0.03
}

space_windows() {
  yabai -m query --windows --space
}

is_floating_by_id() {
  local id="$1"
  space_windows | jq -r --argjson id "$id" '
    map(select(.id == $id))[0]."is-floating" // false
  '
}

set_float_state() {
  local id="$1"
  local want="$2" # float or tile
  local now
  now="$(is_floating_by_id "$id")"

  if [ "$want" = "float" ] && [ "$now" = "false" ]; then
    focus_window "$id"
    yabai -m window --toggle float >/dev/null 2>&1 || true
    sleep 0.03
  fi

  if [ "$want" = "tile" ] && [ "$now" = "true" ]; then
    focus_window "$id"
    yabai -m window --toggle float >/dev/null 2>&1 || true
    sleep 0.03
  fi
}

float_others() {
  local keep1="$1"
  local keep2="${2:-}"

  space_windows | jq -r \
    --argjson keep1 "$keep1" \
    --arg keep2 "$keep2" '
    .[]
    | select(.id != $keep1)
    | select(($keep2 == "") or (.id != ($keep2|tonumber)))
    | .id
  ' | while read -r id; do
    [ -n "$id" ] || continue
    set_float_state "$id" "float"
  done
}

current="$(yabai -m query --windows --window | jq -r '.id')"
if [ -z "${current:-}" ] || [ "$current" = "null" ]; then
  exit 1
fi

current_floating="$(is_floating_by_id "$current")"

# CASE 1: current が tile → main only
if [ "$current_floating" = "false" ]; then
  float_others "$current"
  set_float_state "$current" "tile"
  focus_window "$current"
  yabai -m space --balance >/dev/null 2>&1 || true
  ~/.config/yabai/stack-floats-bottom-right.sh
  focus_window "$current"
  exit 0
fi

# CASE 2: current が float → 既存 tile 1枚 + current
main="$(
  space_windows | jq -r --argjson current "$current" '
    .[]
    | select(.id != $current)
    | select((."is-floating" // false) == false)
    | .id
  ' | head -n1
)"

# tile がなければ current だけ main only
if [ -z "${main:-}" ] || [ "$main" = "null" ]; then
  float_others "$current"
  set_float_state "$current" "tile"
  focus_window "$current"
  yabai -m space --balance >/dev/null 2>&1 || true
  ~/.config/yabai/stack-floats-bottom-right.sh
  focus_window "$current"
  exit 0
fi

# main と current 以外を float
float_others "$main" "$current"

# main/current を tile に戻す
set_float_state "$main" "tile"
set_float_state "$current" "tile"

# 左右2カラム
focus_window "$main"
yabai -m window --warp west >/dev/null 2>&1 || true

focus_window "$current"
yabai -m window --warp east >/dev/null 2>&1 || true

yabai -m space --balance >/dev/null 2>&1 || true

# main を少し広くする
focus_window "$main"
yabai -m window --resize right:200:0 >/dev/null 2>&1 || true

~/.config/yabai/stack-floats-bottom-right.sh
focus_window "$current"
