#!/usr/bin/env bash
set -euo pipefail

BREWFILE="${1:-Brewfile}"
EXCLUDE_APPS='Pages|Numbers|Keynote|GarageBand|iMovie|Freeform|TestFlight|Xcode|Final Cut Pro|Logic Pro|Motion|Compressor|MainStage|FaceTime'

tmp="$(mktemp)"

brew bundle dump --force --no-go --file="$tmp"

awk -v exclude="$EXCLUDE_APPS" '
  /^mas "/ {
    line = $0
    name = line
    sub(/^mas "/, "", name)
    sub(/", id: .*/, "", name)

    if (name ~ ("^(" exclude ")$")) {
      next
    }
  }
  { print }
' "$tmp" > "$BREWFILE"

rm -f "$tmp"

echo "Updated $BREWFILE"
