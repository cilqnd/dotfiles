#!/usr/bin/env bash
set -euo pipefail

echo "==> brew update"
brew update

echo "==> brew upgrade (formula)"
brew upgrade

echo "==> brew upgrade (cask)"
brew upgrade --cask

echo "==> mas upgrade (filtered by app name)"
mas outdated | while IFS= read -r line; do
  id="$(printf '%s\n' "$line" | awk '{print $1}')"
  name="$(printf '%s\n' "$line" | sed -E 's/^[0-9]+[[:space:]]+//' | sed -E 's/[[:space:]]+\(.+$//')"

  case "$name" in
    Pages|Keynote|Numbers|GarageBand|iMovie)
      echo "Skipping: $name"
      ;;
    *)
      echo "Upgrading: $name ($id)"
      mas upgrade "$id"
      ;;
  esac
done

echo "==> brew cleanup"
brew cleanup

echo "==> update Brewfile"
./update-brewfile.sh

echo "✅ Done"

# # update nvim plugins, LSPs and parsers
# echo '=== NVIM start ==='
# nvim --headless +"Lazy! update" +MasonUpdateAll +TSUpdateSync +quitall
# echo '\n'
# echo '=== NVIM done ==='
# 
# echo '\n'
# 
# # udpate tmux plugins
# echo '=== TMUX start ==='
# $XDG_DATA_HOME/tmux/plugins/tpm/scripts/update_plugin.sh all
# echo '=== TMUX done ==='
