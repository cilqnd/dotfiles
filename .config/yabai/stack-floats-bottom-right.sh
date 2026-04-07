#!/usr/bin/env bash
set -euo pipefail

display_json="$(yabai -m query --displays --display)"

dw="$(echo "$display_json" | jq -r '.frame.w | floor')"
dh="$(echo "$display_json" | jq -r '.frame.h | floor')"

windows="$(yabai -m query --windows --space | jq -c '
  map(
    select((."is-floating" // false) == true)
    | select((."is-visible" // true) == true)
    | select(.role != "AXUnknown")
  )
')"

count="$(echo "$windows" | jq 'length')"
if [ "$count" -eq 0 ]; then
  exit 0
fi

ww=$(( dw * 32 / 100 ))
wh=$(( dh * 55 / 100 ))

margin_x=24
margin_y=24

offset_x=28
offset_y=22

max_steps=6

echo "$windows" | jq -r '
  sort_by(.frame.x, .frame.y, .id)
  | .[].id
' | nl -v0 | while read -r index id; do
  [ -n "$id" ] || continue

  step="$index"
  if [ "$step" -gt "$max_steps" ]; then
    step="$max_steps"
  fi

  x=$(( dw - ww - margin_x - (step * offset_x) ))
  y=$(( dh - wh - margin_y - (step * offset_y) ))

  if [ "$x" -lt 24 ]; then x=24; fi
  if [ "$y" -lt 24 ]; then y=24; fi

  yabai -m window "$id" --layer below >/dev/null 2>&1 || true
  yabai -m window "$id" --resize abs:"$ww":"$wh" >/dev/null 2>&1 || true
  yabai -m window "$id" --move abs:"$x":"$y" >/dev/null 2>&1 || true
done
