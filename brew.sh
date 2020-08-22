#!/usr/bin/env sh

/usr/bin/ruby -e "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install)"

brew update
brew upgrade

# CLI
#brew install ack
#brew install atool
brew install bash
brew install bat
brew install bindfs
#brew install buku
#brew install exa
#brew install fasd
brew install fd
brew install ffmpegthumbnailer
brew install fish
brew install fx
brew install fzf
brew install git
brew install go
brew install graphviz
#brew install grv
brew install grpcurl
#brew install hexyl
brew install highlight
brew install htop
brew install httpie
#brew install imlib2
brew install jq
#brew install lazygit
#brew install libcaca
#brew install lynx
#brew install mediainfo
brew install mycli
brew install mysql
#brew install ncdu
#brew install neofetch
brew install neomutt
#brew install neovim
brew install newsboat
brew install openjdk
brew install pgcli
brew install postgresql
#brew install prettyping
brew install pspg
brew install ranger
brew install redis
#brew install reattach-to-user-namespace
brew install ripgrep
brew install tig
brew install tmux
#brew install tokei
#brew install the_silver_searcher
brew install --HEAD universal-ctags/universal-ctags/universal-ctags
brew install vim
brew install weechat
brew install wtfutil/wtfutil/wtfutil
#brew install w3m
#brew install xpdf
#brew install ydiff
#brew install z
#brew install zsh

# tap
brew install amalkh5/telsocket/telsocket
brew install dbcli/tap/litecli
brew install jesseduffield/lazydocker/lazydocker
brew install koekeishiya/formulae/yabai
brew install koekeishiya/formulae/skhd
#brew install skanehira/docui/docui
brew install cmacrae/formulae/spacebar

# yabai
sudo yabai --install-sa
brew services start yabai
brew services start skhd
brew services start spacebar

# diff-highlight
ln -s /usr/local/share/git-core/contrib/diff-highlight/diff-highlight /usr/local/bin/diff-highlight

# GUI
brew cask install alacritty
brew cask install osxfuse
brew cask install nosql-workbench-for-amazon-dynamodb

# tap
brew cask install caskroom/fonts/font-source-code-pro

# Mac
# キー入力速度変更
defaults write -g InitialKeyRepeat -int 12
defaults write -g KeyRepeat -int 1

# スクリーンショットの保存先を変更
defaults write com.apple.screencapture location ~/Pictures/;killall SystemUIServer

# メニューバーを自動的に隠す
defaults write -globalDomain _HIHideMenuBar -bool true

# Dockを自動的に隠す
defaults write com.apple.dock autohide -bool true

# 隠しファイルを表示する
defaults write com.apple.finder AppleShowAllFiles -boolean true

# 通知センター停止
launchctl unload -w /System/Library/LaunchAgents/com.apple.notificationcenterui.plist

# Dock に標準で入っている全てのアプリを消す
defaults write com.apple.dock persistent-apps -array

# スクリーンセーバーを開始しない
defaults -currentHost write com.apple.screensaver idleTime -int 0

# 壁紙変更
osascript -e 'tell application "Finder" to set desktop picture to POSIX file "/Library/Desktop Pictures/Solid Colors/Solid Gray Dark.png"'

# pip
pip3 install mitzasql
pip3 install sqlcrush

# go
go get -v -u github.com/asciimoo/wuzz
go get -v -u github.com/skanehira/pst
go get -v -u howl.moe/claws

# ranger_devicons
cd ~/.config/ranger/plugins/ranger_devicons && make install && cd -

# madge
npm -g install madge
