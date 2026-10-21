#!/usr/bin/env bash
# Continuously recover Chrome windows that WindowServer sees but yabai cannot control.
set -euo pipefail
export PATH="/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:$PATH"
script_dir="$(cd "$(dirname "$0")" && pwd)"
lock="${TMPDIR:-/tmp}/yabai-chrome-watch-${UID}.pid"
restart_stamp="${TMPDIR:-/tmp}/yabai-chrome-restart-${UID}.stamp"
log() { printf '[chrome-watch] %s %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$*"; }

# shlock atomically acquires the lock and replaces locks owned by dead processes.
for lock_attempt in 1 2 3 4 5; do
    if /usr/bin/shlock -f "$lock" -p "$$"; then break; fi
    # During a manual service restart the previous watcher may still be exiting.
    (( lock_attempt < 5 )) || exit 0
    sleep 1
done
cleanup() { rm -f "$lock"; }
trap cleanup EXIT
trap 'log "stopped by signal"; exit 0' TERM INT HUP
log "started pid=$$ interval=5s threshold=3 cooldown=600s"
previous=''
count=0
failures=0
suppressed=''

sample() {
    local windows space onscreen
    windows="$(yabai -m query --windows)" || return 1
    space="$(yabai -m query --spaces --space | jq -er '.index')" || return 1
    # Visibility/minimized/hidden are placeholders when AX is missing in yabai
    # 7.1.25. Do not filter on them; ask WindowServer for on-screen IDs instead.
    onscreen="$(/usr/bin/osascript -l JavaScript "$script_dir/chrome-onscreen-windows.js")" || return 1
    jq -cer --argjson space "$space" --argjson onscreen "$onscreen" '
        [.[] | select(.app == "Google Chrome" and .space == $space
            and .["root-window"] == true and .level == 0
            and .["has-ax-reference"] == false
            and .["is-native-fullscreen"] == false)
            | select(.id as $id | $onscreen | index($id))
            | {id, pid, space}] | sort_by(.id)
    ' <<< "$windows"
}

while true; do
    sleep 5
    if ! missing="$(sample)"; then
        previous=''; count=0
        failures=$((failures + 1))
        # Stop orphaned watchers when the service is stopped or unavailable.
        if (( failures >= 3 )); then
            log "stopped: three consecutive query failures"
            exit 1
        fi
        log "query failed count=$failures"
        continue
    fi
    failures=0
    if [[ "$missing" == '[]' ]]; then
        [[ -z "$previous" ]] || log "resolved or no longer on-screen windows=$previous"
        previous=''; count=0; suppressed=''
        continue
    fi
    if [[ "$missing" != "$previous" ]]; then
        log "AX references missing windows=$missing"
        previous="$missing"; count=1; suppressed=''
        continue
    fi
    count=$((count + 1))
    (( count >= 3 )) || continue

    now="$(date +%s)"
    last_restart=0
    if [[ -f "$restart_stamp" ]]; then
        read -r last_restart < "$restart_stamp" || last_restart=0
    fi
    [[ "$last_restart" =~ ^[0-9]+$ ]] || last_restart=0
    if (( now - last_restart < 600 )); then
        if [[ "$suppressed" != "$missing" ]]; then
            log "restart suppressed: cooldown windows=$missing"
            suppressed="$missing"
        fi
        continue
    fi
    # Revalidate immediately before restarting; a Space switch or closed window
    # between samples must not trigger recovery.
    confirmed="$(sample)" || { previous=''; count=0; continue; }
    [[ "$confirmed" == "$missing" ]] || { previous=''; count=0; continue; }
    printf '%s\n' "$now" > "$restart_stamp"
    log "persistent AX failure; restarting yabai windows=$missing"
    cleanup
    trap - EXIT
    # Release the lock before the new service starts its watcher.
    if yabai --restart-service; then
        exit 0
    fi
    log "restart failed; reacquiring watcher lock (cooldown retained)"
    /usr/bin/shlock -f "$lock" -p "$$" || exit 1
    trap cleanup EXIT
done
