#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

# The GUI installer must finish before Homebrew can be installed.
if ! xcode-select -p >/dev/null 2>&1; then
  xcode-select --install
  printf 'Finish installing Command Line Tools, then run this script again.\n'
  exit 1
fi

# install brew
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
else
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  else
    eval "$(/usr/local/bin/brew shellenv)"
  fi
fi

# install brew packages
brew bundle --verbose --file="$SCRIPT_DIR/../Brewfile"

# install mise runtimes from the dotfiles config
(
  cd "$(dirname "${BASH_SOURCE[0]}")/../.config/mise"
  mise trust
  mise install
)

# register and start login services
yabai --start-service
skhd --start-service
brew services start borders
