#!/usr/bin/env bash
set -euo pipefail

source "$HOME/.config/borders/lib.sh"

case "${1:-default}" in
  default) run_borders "$COLOR_DEFAULT" ;;
  waiting) run_borders "$COLOR_WAITING" ;;
  launch)  run_borders "$COLOR_LAUNCH" ;;
  size)    run_borders "$COLOR_SIZE" ;;
  window)  run_borders "$COLOR_WINDOW" ;;
  move)    run_borders "$COLOR_MOVE" ;;
  japanese_input)    run_borders "$COLOR_JAPANESE_INPUT" ;;
  english_input)    run_borders "$COLOR_ENGLISH_INPUT" ;;
  color)   run_borders "${2:-$COLOR_DEFAULT}" ;;
  *) exit 1 ;;
esac
