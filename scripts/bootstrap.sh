#!/usr/bin/env bash
set -euo pipefail

mkdir $HOME/bin

# install Command Line Developer Tools
xcode-select --install

# install brew
/usr/bin/ruby -e "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install)"

# install brew packages
brew bundle --verbose

# install tmux plugins
./tmux.sh

# setting MacOS
./macintosh.sh
