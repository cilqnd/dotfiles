#!/usr/bin/env bash
set -euo pipefail

count="$(yabai -m query --windows --space | jq 'length')"
echo "$count"

if [ "${count}" -le 1 ]; then
  exit 0
fi

yabai -m space --balance
yabai -m window --resize right:300:0 || true
# yabai -m config split_ratio 0.5
