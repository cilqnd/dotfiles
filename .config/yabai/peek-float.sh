#!/usr/bin/env bash
set -euo pipefail

current="$(yabai -m query --windows --window | jq -r '.id')"
if [ -z "${current:-}" ] || [ "$current" = "null" ]; then
  exit 1
fi

win_json="$(yabai -m query --windows --window "$current")"
is_floating="$(echo "$win_json" | jq -r '."is-floating" // false')"

# float でないなら何もしない
if [ "$is_floating" != "true" ]; then
  exit 0
fi

# 現在windowのframe
wx="$(echo "$win_json" | jq -r '.frame.x | floor')"
wy="$(echo "$win_json" | jq -r '.frame.y | floor')"
ww="$(echo "$win_json" | jq -r '.frame.w | floor')"
wh="$(echo "$win_json" | jq -r '.frame.h | floor')"

# 現在displayのframe
display_json="$(yabai -m query --displays --display)"
dx="$(echo "$display_json" | jq -r '.frame.x | floor')"
dy="$(echo "$display_json" | jq -r '.frame.y | floor')"
dw="$(echo "$display_json" | jq -r '.frame.w | floor')"
dh="$(echo "$display_json" | jq -r '.frame.h | floor')"

# 中央peekの想定サイズ・位置（grid 8x8 の 1,1 から 6x6）
peek_x=$(( dx + dw * 1 / 8 ))
peek_y=$(( dy + dh * 1 / 8 ))
peek_w=$(( dw * 6 / 8 ))
peek_h=$(( dh * 6 / 8 ))

# 誤差
tol_pos=80
tol_size=80

near() {
  local a="$1"
  local b="$2"
  local tol="$3"
  local diff=$(( a - b ))
  if [ "$diff" -lt 0 ]; then
    diff=$(( -diff ))
  fi
  [ "$diff" -le "$tol" ]
}

# すでにpeek中なら閉じる
if near "$wx" "$peek_x" "$tol_pos" \
  && near "$wy" "$peek_y" "$tol_pos" \
  && near "$ww" "$peek_w" "$tol_size" \
  && near "$wh" "$peek_h" "$tol_size"; then
  ~/.config/yabai/stack-floats-bottom-right.sh
  # yabai -m window "$current" --opacity 0.5 >/dev/null 2>&1 || true
  yabai -m window --focus "$current" >/dev/null 2>&1 || true
  exit 0
fi

# まだ通常floatなら中央に一発で出す
# grid rows:cols:start-x:start-y:width:height
yabai -m window "$current" --grid 8:8:1:1:6:6 >/dev/null 2>&1 || true
# yabai -m window "$current" --opacity 1.0 >/dev/null 2>&1 || true
yabai -m window "$current" --focus >/dev/null 2>&1 || true
