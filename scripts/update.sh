#!/usr/bin/env bash
set -euo pipefail

log() {
  printf '==> %s\n' "$*"
}

warn() {
  printf 'Warning: %s\n' "$*" >&2
}

die() {
  printf 'Error: %s\n' "$*" >&2
  exit 1
}

has_cmd() {
  command -v "$1" >/dev/null 2>&1
}

require_cmd() {
  local cmd="$1"
  has_cmd "$cmd" || die "'$cmd' is not installed or not in PATH"
}

DRY_RUN=false

run() {
  if [[ "$DRY_RUN" == "true" ]]; then
    printf '[dry-run] '
    printf '%q ' "$@"
    printf '\n'
  else
    "$@"
  fi
}

run_quiet() {
  if [[ "$DRY_RUN" == "true" ]]; then
    run "$@"
  else
    "$@" >/dev/null 2>&1
  fi
}

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
BREWFILE="${BREWFILE:-$SCRIPT_DIR/../Brewfile}"

brewfile_update() {
  require_cmd brew

  log "Brewfile update"

  local -a brewfile_excluded_mas_apps=(
    "Pages"
    "Numbers"
    "Keynote"
    "GarageBand"
    "iMovie"
    "Freeform"
    "TestFlight"
    "Xcode"
    "Final Cut Pro"
    "Logic Pro"
    "Motion"
    "Compressor"
    "MainStage"
    "FaceTime"
  )

  local exclude_regex
  exclude_regex="$(
    IFS='|'
    printf '%s' "${brewfile_excluded_mas_apps[*]}"
  )"

  local tmp
  if [[ "$DRY_RUN" == "true" ]]; then
    printf '[dry-run] brew bundle dump --force --no-vscode --no-go --no-npm --file=<tmp>\n'
    printf '[dry-run] filter mas apps and write to %s\n' "$BREWFILE"
    return 0
  fi

  tmp="$(mktemp)"

  brew bundle dump --force --no-vscode --no-go --no-npm --file="$tmp"

  awk -v exclude="$exclude_regex" '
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
  ' "$tmp" >"$BREWFILE"

  rm -f "$tmp"

  printf 'Updated %s\n' "$BREWFILE"
}

service_version() {
  local version
  if version="$("$1" -v 2>&1)"; then
    printf '%s\n' "$version"
  fi
}

restart_updated_service() {
  local service="$1" before="$2" after attempt status
  [[ -n "$before" ]] || return 0

  if [[ "$DRY_RUN" == "true" ]]; then
    printf '[dry-run] restart and verify %s only if its version changes\n' "$service"
    return 0
  fi

  after="$(service_version "$service")"
  if [[ -z "$after" ]]; then
    warn "$service is unavailable after updating; check the Homebrew installation."
    return 1
  fi
  [[ "$before" != "$after" ]] || return 0

  log "$service updated: $before -> $after"
  if ! "$service" --restart-service; then
    "$service" --start-service || warn "$service could not be started."
  fi

  # Service startup is asynchronous. Check readiness, not just command success.
  for attempt in 1 2 3 4 5; do
    if [[ "$service" == "skhd" ]]; then
      status="$(skhd --status 2>&1)" || status=""
      if [[ "$status" =~ Hotkeys[[:space:]]functional:[[:space:]]+Yes ]]; then
        log 'skhd hotkeys are active'
        return 0
      fi
      # An upgrade can remove the LaunchAgent despite a successful restart.
      if [[ "$attempt" == 1 ]]; then
        skhd --start-service || warn 'skhd service registration failed.'
      fi
    elif yabai -m query --spaces >/dev/null 2>&1; then
      log 'yabai is responding'
      return 0
    fi
    sleep 1
  done

  warn "$service did not become ready. Check Accessibility/Input Monitoring permissions in System Settings."
  if [[ "$service" == "skhd" ]]; then
    printf '%s\n' "$status" >&2
  fi
  return 1
}

brew_update() {
  require_cmd brew
  [[ -f "$BREWFILE" ]] || die "Brewfile not found: $BREWFILE"

  local yabai_before skhd_before update_status=0 service_status=0
  yabai_before="$(service_version yabai)"
  skhd_before="$(service_version skhd)"

  log "brew update"
  run brew update

  # Apply the shared manifest before removing anything; never dump local state here.
  log "brew bundle install"
  run brew bundle install --no-upgrade --file="$BREWFILE"

  log "brew upgrade (formula)"
  run brew upgrade --yes --formula || update_status=$?

  log "brew upgrade (cask)"
  run brew upgrade --yes --cask --greedy-auto-updates || update_status=$?

  # Keep MAS apps and other package managers outside this sync operation.
  # Skip removals if installation or either upgrade failed.
  if [[ "$update_status" == 0 ]]; then
    log "brew bundle cleanup (formula/cask)"
    run brew bundle cleanup --force --formula --cask --file="$BREWFILE" || update_status=$?
  fi

  log "brew cleanup"
  run brew cleanup || update_status=$?

  # Recover updated services even if another package or cleanup failed.
  restart_updated_service yabai "$yabai_before" || service_status=1
  restart_updated_service skhd "$skhd_before" || service_status=1
  [[ "$update_status" == 0 ]] || return "$update_status"
  [[ "$service_status" == 0 ]] || return "$service_status"
}

array_contains() {
  local needle="$1"
  shift
  local item
  for item in "$@"; do
    [[ "$item" == "$needle" ]] && return 0
  done
  return 1
}

mac_app_update() {
  require_cmd mas

  log "mas upgrade (filtered by app name)"

  local -a mas_excluded_apps=(
    "Pages"
    "Keynote"
    "Numbers"
    "GarageBand"
    "iMovie"
  )

  local line id name
  while IFS= read -r line; do
    [[ -z "$line" ]] && continue

    id="$(printf '%s\n' "$line" | awk '{print $1}')"
    name="$(printf '%s\n' "$line" | sed -E 's/^[0-9]+[[:space:]]+//' | sed -E 's/[[:space:]]+\(.+$//')"

    if array_contains "$name" "${mas_excluded_apps[@]}"; then
      printf 'Skipping: %s\n' "$name"
      continue
    fi

    printf 'Upgrading: %s (%s)\n' "$name" "$id"
    run mas upgrade "$id"
  done < <(mas outdated)
}

runtime_update() {
  require_cmd mise

  log "mise upgrade (runtime)"
  run mise upgrade

  log "mise cleanup"
  run mise prune -y
}

tpm_update() {
  local tpm_prefix
  tpm_prefix="$(brew --prefix tpm)"
  require_cmd "$tpm_prefix/share/tpm/bin/update_plugins"

  log "tpm install (tmux plugins)"
  run_quiet "$tpm_prefix/share/tpm/bin/install_plugins"

  log "tpm update (tmux plugins)"
  run_quiet "$tpm_prefix/share/tpm/bin/update_plugins" all
}

nvim_update() {
  require_cmd nvim

  log "nvim update (lazy / mason)"

  local -a cmd=(
    nvim --headless
    -c "Lazy! sync"
    -c "MasonUpdate"
    -c "autocmd User MasonUpdateAllComplete quitall"
    -c "MasonUpdateAll"
  )

  if run_quiet "${cmd[@]}"; then
    printf 'Neovim update complete\n'
  else
    warn 'nvim update failed. Run this to see details:'
    warn 'nvim --headless -c "Lazy! sync" -c "MasonUpdate" -c "autocmd User MasonUpdateAllComplete quitall" -c "MasonUpdateAll"'
    return 1
  fi
}

all_update() {
  brew_update
  mac_app_update
  runtime_update
  nvim_update
  tpm_update
}

check_environment() {
  log "environment check"

  local missing=()

  has_cmd brew || missing+=("brew")
  has_cmd mas || missing+=("mas")
  has_cmd mise || missing+=("mise")
  has_cmd nvim || missing+=("nvim")
  has_cmd "$(brew --prefix tpm)/share/tpm/bin/update_plugins" || missing+=("tpm")

  if ! xcode-select -p >/dev/null 2>&1; then
    warn "Xcode Command Line Tools not installed. Run: xcode-select --install"
    return 1
  fi

  if [[ ${#missing[@]} -eq 0 ]]; then
    printf 'OK: all required commands are available\n'
  else
    warn "missing commands: ${missing[*]}"
    return 1
  fi
}

usage() {
  cat <<'EOF'
Usage:
  ./update.sh [target] [--dry-run]

Targets:
  all      Run all updates (default)
  brew     Install, update and sync Homebrew formulae/casks using Brewfile
  brewfile  Record this Mac's installed packages in Brewfile (review before committing)
  mas      Update Mac App Store apps (filtered)
  runtime  Update mise runtimes
  nvim     Update Neovim (lazy / Mason / tree-sitter)
  tpm      Update tmux plugins via tpm
  check    Check required commands only

Options:
  --dry-run   Show commands without executing them
  -h, --help  Show this help
EOF
}

main() {
  local target="all"

  while [[ $# -gt 0 ]]; do
    case "$1" in
    all | brew | brewfile | mas | runtime | nvim | tpm | check)
      target="$1"
      shift
      ;;
    --dry-run)
      DRY_RUN=true
      shift
      ;;
    -h | --help)
      usage
      return 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      echo >&2
      usage >&2
      return 1
      ;;
    esac
  done

  case "$target" in
  all) all_update ;;
  brew) brew_update ;;
  brewfile) brewfile_update ;;
  mas) mac_app_update ;;
  runtime) runtime_update ;;
  nvim) nvim_update ;;
  tpm) tpm_update ;;
  check) check_environment ;;
  esac

  printf '✅ Done\n'
}

main "$@"
