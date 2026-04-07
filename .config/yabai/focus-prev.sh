#!/usr/bin/env bash
set -euo pipefail

id="$(
  yabai -m query --windows | jq -re '
    sort_by(.display, .space, .frame.x, .frame.y, .id)
    | map(select(."is-visible" == true and .role != "AXUnknown"))
    | . as $wins
    | ($wins | map(."has-focus") | index(true)) as $i
    | if $i == null then
        empty
      else
        $wins[($i - 1 + ($wins | length)) % ($wins | length)].id
      end
  '
)"

[ -n "${id:-}" ] && yabai -m window --focus "$id"
