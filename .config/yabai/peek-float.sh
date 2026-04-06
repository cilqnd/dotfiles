#!/usr/bin/env bash
set -euo pipefail

current="$(yabai -m query --windows --window | jq -r '.id')"
if [ -z "${current:-}" ] || [ "$current" = "null" ]; then
  exit 1
fi

win_json="$(yabai -m query --windows --window "$current")"
is_floating="$(echo "$win_json" | jq -r '."is-floating" // false')"
layer="$(echo "$win_json" | jq -r '.layer // "normal"')"

if [ "$is_floating" != "true" ]; then
  exit 0
fi

display_json="$(yabai -m query --displays --display)"
dx="$(echo "$display_json" | jq -r '.frame.x | floor')"
dy="$(echo "$display_json" | jq -r '.frame.y | floor')"
dw="$(echo "$display_json" | jq -r '.frame.w | floor')"
dh="$(echo "$display_json" | jq -r '.frame.h | floor')"

# すでに peek 中なら閉じる
if [ "$layer" = "top" ]; then
  ~/.config/yabai/stack-floats-bottom-right.sh
  yabai -m window --focus "$current" >/dev/null 2>&1 || true
  exit 0
fi

# open: 中央大きめ + top
ww=$(( dw * 60 / 100 ))
wh=$(( dh * 75 / 100 ))
x=$(( dx + (dw - ww) / 2 ))
y=$(( dy + (dh - wh) / 2 ))

yabai -m window "$current" --layer top >/dev/null 2>&1 || true
yabai -m window "$current" --resize abs:"$ww":"$wh" >/dev/null 2>&1 || true
yabai -m window "$current" --move abs:"$x":"$y" >/dev/null 2>&1 || true
yabai -m window "$current" --focus >/dev/null 2>&1 || true
