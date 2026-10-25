#!/usr/bin/env bash
set -euo pipefail

# install Command Line Developer Tools
xcode-select --install

# install brew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# install brew packages
brew bundle --verbose

# install mise runtimes from the dotfiles config
(
  cd "$(dirname "${BASH_SOURCE[0]}")/../.config/mise"
  mise trust
  mise install
)

# setting MacOS
./macintosh.sh
