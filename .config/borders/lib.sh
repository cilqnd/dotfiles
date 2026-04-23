#!/usr/bin/env bash

BORDERS_BIN="${HOMEBREW_PREFIX:-/opt/homebrew}/bin/borders"
TMUX_BIN="${HOMEBREW_PREFIX:-/opt/homebrew}/bin/tmux"
NVIM_BIN="${HOMEBREW_PREFIX:-/opt/homebrew}/bin/nvim"

BORDERS_BASE=(
  ax_focus=true
  style=round
  width=6.0
  hidpi=on
  inactive_color=0x00000000
)

# purple
COLOR_DEFAULT="0xff9a9ac2"
# green
COLOR_WAITING="0xffa3be8c"
# yellow
COLOR_LAUNCH="0xffebcb8b"
# red
COLOR_SIZE="0xffbf616a"
# blue
COLOR_WINDOW="0xff81a1c1"
# orange
COLOR_MOVE="0xffd08770"
# pink
COLOR_JAPANESE_INPUT="0xffffb3c1"
# purple
COLOR_ENGLISH_INPUT="0xff9a9ac2"

run_borders() {
  local active_color="${1:-$COLOR_DEFAULT}"
  local hex="#${active_color:4}"

  "$BORDERS_BIN" "${BORDERS_BASE[@]}" "active_color=${active_color}"

  "$TMUX_BIN" set-option -g pane-active-border-style "fg=${hex}"
  "$TMUX_BIN" set-option -g popup-border-style "fg=${hex}"

  for sock in "${TMPDIR}nvim.${USER}"/*/nvim.*; do
    "$NVIM_BIN" --server "$sock" --remote-send \
      ":lua vim.api.nvim_set_hl(0, 'WinSeparator', { fg = '${hex}', bg = 'NONE' })<CR>" 2>/dev/null
  done

}
