#!/usr/bin/env bash

export PATH="/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:$PATH"
macism_bin=$(command -v macism)

if [ -z "$macism_bin" ]; then
  echo "macism not found" >&2
  exit 1
fi

"$macism_bin" "$@"
