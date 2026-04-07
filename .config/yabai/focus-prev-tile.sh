#!/usr/bin/env bash
set -euo pipefail

id="$(
  yabai -m query --windows | jq -re '
    sort_by(.display, .space, .frame.x, .frame.y, .id)
    | map(select(."is-visible" == true and .role != "AXUnknown" and (."is-floating" // false) == false))
    | . as $wins
    | if ($wins | length) == 0 then
        empty
      else
        ($wins | map(."has-focus") | index(true)) as $i
        | if $i == null then
            $wins[($wins | length) - 1].id
          else
            $wins[($i - 1 + ($wins | length)) % ($wins | length)].id
          end
      end
  '
)"

[ -n "${id:-}" ] && yabai -m window --focus "$id"
