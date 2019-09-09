#!/bin/sh

/usr/bin/ruby -e "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install)"

brew update
brew upgrade

# CLI

brew install ack
brew install bash
brew install bat
brew install exa
brew install fd
brew install fzf
brew install git
brew install hexyl
brew install lazydocker # or brew install jesseduffield/lazydocker/lazydocker
brew install lazygit
brew install lynx
brew install reattach-to-user-namespace
brew install ripgrep
brew install tig
brew install tmux
brew install tokei
brew install the_silver_searcher
brew install --HEAD universal-ctags/universal-ctags/universal-ctags
brew install vim

#ln -s /usr/local/share/git-core/contrib/diff-highlight/diff-highlight /usr/local/bin/diff-highlight

# GUI

brew cask install iterm2

brew tap caskroom/fonts
brew cask install font-source-code-pro
