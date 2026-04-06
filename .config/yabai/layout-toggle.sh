#!/usr/bin/env sh
set -euxo pipefail

current="$(yabai -m query --windows --window | jq -r '.id')"

if [ -z "${current:-}" ] || [ "$current" = "null" ]; then
  exit 1
fi

current_floating="$(yabai -m query --windows --window "$current" | jq -r '."is-floating" // false')"

# 指定id以外を全部float化
float_others() {
  local keep1="$1"
  local keep2="${2:-}"

  yabai -m query --windows --space | jq -r \
    --argjson keep1 "$keep1" \
    --arg keep2 "$keep2" '
    .[]
    | select(.id != $keep1)
    | select(($keep2 == "") or (.id != ($keep2|tonumber)))
    | .id
  ' | while read -r id; do
    [ -n "$id" ] || continue
    is_floating="$(yabai -m query --windows --window "$id" | jq -r '."is-floating" // false')"
    if [ "$is_floating" = "false" ]; then
      yabai -m window "$id" --toggle float >/dev/null 2>&1 || true
    fi
  done
}

# 指定idをtile化
ensure_tiled() {
  local id="$1"
  local is_floating
  is_floating="$(yabai -m query --windows --window "$id" | jq -r '."is-floating" // false')"
  if [ "$is_floating" = "true" ]; then
    yabai -m window "$id" --toggle float >/dev/null 2>&1 || true
  fi
}

# CASE 1: currentがtile → main only
if [ "$current_floating" = "false" ]; then
  float_others "$current"
  ensure_tiled "$current"
  yabai -m window "$current" --focus
  yabai -m space --balance
  exit 0
fi

# CASE 2: currentがfloat → 既存tile1枚 + current
main="$(yabai -m query --windows --space | jq -r --argjson current "$current" '
  .[]
  | select(.id != $current)
  | select((."is-floating" // false) == false)
  | .id
' | head -n1)"

# tileがなければ currentだけmain only
if [ -z "${main:-}" ] || [ "$main" = "null" ]; then
  float_others "$current"
  ensure_tiled "$current"
  yabai -m window "$current" --focus
  yabai -m space --balance
  exit 0
fi

float_others "$main" "$current"
ensure_tiled "$main"
ensure_tiled "$current"

yabai -m window "$main" --focus
yabai -m window --warp west >/dev/null 2>&1 || true

yabai -m window "$current" --focus
yabai -m window --warp east >/dev/null 2>&1 || true

yabai -m space --balance

# main を少し広くする
yabai -m window "$main" --focus
yabai -m window --resize right:200:0 || true
