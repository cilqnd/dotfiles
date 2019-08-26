#!/bin/sh

/usr/bin/ruby -e "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install)"

brew update
brew upgrade

brew install ack
brew install bash
brew install bat
brew install exa
brew install fd
brew install fzf
brew install git
brew install lynx
brew install reattach-to-user-namespace
brew install ripgrep
brew install tig
brew install tmux
brew install tokei
brew install the_silver_searcher
brew install --HEAD universal-ctags/universal-ctags/universal-ctags
brew install vim

brew tap caskroom/fonts 

brew cask install font-source-code-pro
brew cask install iterm2
