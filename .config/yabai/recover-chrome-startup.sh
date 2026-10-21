#!/usr/bin/env bash
# Watch the first three minutes after yabai starts for unresolved Chrome windows.
# Re-activate Chrome, then restart yabai once if discovery remains broken.
# Chrome itself is never restarted. Rate-limit yabai restarts across invocations.
set -euo pipefail
export PATH="/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:$PATH"

lock="${TMPDIR:-/tmp}/yabai-chrome-startup-${UID}.lock"
restart_stamp="${TMPDIR:-/tmp}/yabai-chrome-restart-${UID}.stamp"
mkdir "$lock" 2>/dev/null || exit 0
trap 'rmdir "$lock"' EXIT

log() { printf '[chrome-startup] %s %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$*"; }
deadline=$((SECONDS + 180))
attempts=0
missing_count=0

while (( SECONDS < deadline && attempts < 3 )); do
    sleep 3
    windows="$(yabai -m query --windows)" || continue
    space="$(yabai -m query --spaces --space | jq -er '.index')" || continue
    # Ignore windows on other Spaces, where an absent AX reference can be normal.
    missing="$(jq -r --argjson space "$space" '
        [.[] | select(.app == "Google Chrome" and .space == $space
            and .["root-window"] == true and .level == 0
            and .["has-ax-reference"] == false) | .id] | join(",")
    ' <<< "$windows")"
    if [[ -z "$missing" ]]; then
        missing_count=0
        continue
    fi
    missing_count=$((missing_count + 1))
    # Give newly created windows time to become accessible before intervening.
    (( missing_count >= 2 )) || continue
    previous="$(jq -r '[.[] | select(.["has-focus"] == true) | .id][0] // empty' <<< "$windows")"
    other="$(jq -r --argjson space "$space" '
        [.[] | select(.app != "Google Chrome" and .space == $space
            and .["has-ax-reference"] == true and .["is-visible"] == true)
        | .id][0] // empty
    ' <<< "$windows")"
    # Without another accessible window we cannot guarantee an activation change.
    [[ -n "$other" ]] || continue
    attempts=$((attempts + 1))
    log "attempt=$attempts unresolved_window_ids=$missing"
    yabai -m window --focus "$other" || continue
    sleep 0.3
    /usr/bin/open -a 'Google Chrome' || continue
    sleep 1
    remaining="$(yabai -m query --windows | jq -r --arg ids "$missing" '
        [.[] | select((.id | tostring) as $id | ($ids | split(",") | index($id)) != null)
        | select(.["has-ax-reference"] == false) | .id] | join(",")
    ')" || remaining=unknown
    log "remaining_unresolved_window_ids=${remaining:-none}"
    # Restore focus only if Chrome still has it; do not override a user's switch.
    current_app="$(yabai -m query --windows --window | jq -r '.app')" || current_app=''
    if [[ "$current_app" == 'Google Chrome' && -n "$previous" ]]; then
        yabai -m window --focus "$previous" || true
    fi
    if (( attempts == 3 )) && [[ -n "$remaining" && "$remaining" != unknown ]]; then
        # Recheck the current Space: changing Spaces can legitimately drop AX references.
        current_space="$(yabai -m query --spaces --space | jq -er '.index')" || continue
        [[ "$current_space" == "$space" ]] || continue
        now="$(date +%s)"
        last_restart=0
        if [[ -f "$restart_stamp" ]]; then
            read -r last_restart < "$restart_stamp" || last_restart=0
        fi
        [[ "$last_restart" =~ ^[0-9]+$ ]] || last_restart=0
        if (( now - last_restart < 600 )); then
            log "restart suppressed: 10-minute cooldown; unresolved_window_ids=$remaining"
            exit 0
        fi
        printf '%s\n' "$now" > "$restart_stamp"
        log "activation retries exhausted; restarting yabai; unresolved_window_ids=$remaining"
        # Allow the new service's startup watcher to run and verify recovery.
        rmdir "$lock"
        trap - EXIT
        yabai --restart-service
        exit 0
    fi
    missing_count=0
    sleep 10
done
