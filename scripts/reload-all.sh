#!/usr/bin/env bash
set -euo pipefail

skhd --reload
yabai --restart-service
brew services restart borders

if tmux ls >/dev/null 2>&1; then
  tmux source-file ~/.config/tmux/tmux.conf
  tmux display-message "tmux reloaded"
fi
