#!/usr/bin/env bash
set -euo pipefail

brew_update() {
  echo "==> brew update"
  brew update

  echo "==> brew upgrade (formula)"
  brew upgrade

  echo "==> brew upgrade (cask)"
  brew upgrade --cask

  echo "==> brew cleanup"
  brew cleanup
}

mac_app_update() {
  echo "==> mas upgrade (filtered by app name)"
  mas outdated | while IFS= read -r line; do
    id="$(printf '%s\n' "$line" | awk '{print $1}')"
    name="$(printf '%s\n' "$line" | sed -E 's/^[0-9]+[[:space:]]+//' | sed -E 's/[[:space:]]+\(.+$//')"

    case "$name" in
    Pages | Keynote | Numbers | GarageBand | iMovie)
      echo "Skipping: $name"
      ;;
    *)
      echo "Upgrading: $name ($id)"
      mas upgrade "$id"
      ;;
    esac
  done
}

runtime_update() {
  echo "==> mise update (runtime)"
  mise upgrade

  echo "==> mise cleanup"
  mise prune -y
}

nvim_update() {
  echo "==> nvim update (lazy / mason / treesitter)"
  nvim --headless \
    -c "Lazy! sync" \
    -c "MasonUpdate" \
    -c "autocmd User MasonUpdateAllComplete quitall" \
    -c "MasonUpdateAll" \
    -c "TSUpdateSync" ||
    return 1
}

brew_update
mac_app_update
runtime_update
nvim_update

echo "✅ Done"
