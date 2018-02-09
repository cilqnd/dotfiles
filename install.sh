# make directories
mkdir -p ~/Dev/go/src
mkdir -p ~/Dev/java/
mkdir -p ~/Dev/node/
mkdir -p ~/Dev/php/
mkdir -p ~/Dev/python/
mkdir -p ~/.vim/colors
mkdir -p ~/.vim/tmp/swap

# brew

## for brew install
sudo chown -R $USER /usr/local

## install brew
/usr/bin/ruby -e "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install)"

## tap

### homebrew
brew tap caskroom/cask

### brewfile
brew tap Homebrew/bundle

### spring boot
brew tap pivotal/tap

### php
brew tap homebrew/php

## GUI MacOS applications
brew cask install docker
brew cask install google-chrome
brew cask install google-cloud-sdk
brew cask install google-japanese-ime
brew cask install libreoffice
brew cask install postman
brew cask install postico
brew cask install shiftit
brew cask install the-unarchiver
brew cask install vagrant
brew cask install virtualbox

## packages
brew install bash
sudo sh -c "echo '/usr/local/bin/bash' >> /etc/shells"
chsh -s /usr/local/bin/bash

brew install colordiff
brew install coreutils
brew install ctags

brew install fd
brew install fzf
$(brew --prefix)/opt/fzf/install

brew install gnu-sed
brew install highlight
brew install jq
brew install p7zip
brew install peco
brew install reattach-to-user-namespace
brew install rename
brew install tmux
brew install tree
brew install unrar

### editor
brew install emacs
brew install neovim
brew install vim --with-override-system-vi

### Golang
brew install glide
brew install go

### Java
brew cask install java
brew install gradle
brew install maven
brew install springboot

### Node
brew install node@6 # --without-npm
brew install yarn

### PHP
brew install php72

### Python
brew install pyenv
brew install python3

### Ruby

brew install ruby

### DB
brew install mariadb
brew install mongodb
brew install mysql
brew install redis
brew install sqlite3 --with-fts5 --with-icu4c --with-json1

# theme

## install app theme
git clone https://github.com/altercation/vim-colors-solarized ~/Dev/vim-colors-solarized
git clone https://github.com/seebi/dircolors-solarized ~/Dev/dircolors-solarized
git clone https://github.com/seebi/tmux-colors-solarized ~/Dev/tmux-colors-solarized
git clone https://github.com/tomislav/osx-terminal.app-colors-solarized ~/Dev/osx-terminal.app-colors-solarized

## copy vim theme to ~/.vim/colors
cp ~/Dev/vim-colors-solarized/colors/solarized.vim ~/.vim/colors

# vim plugin
git clone https://github.com/craigemery/vim-autotag.git ~/.vim/pack/plugins/start/vim-autotag
git clone https://github.com/artur-shaik/vim-javacomplete2.git ~/.vim/pack/plugins/start/vim-javacomplete2
git clone https://github.com/fatih/vim-go.git ~/.vim/pack/plugins/start/vim-go
git clone https://github.com/plasticboy/vim-markdown.git ~/.vim/pack/plugins/start/vim-markdown
git clone https://github.com/digitaltoad/vim-pug.git ~/.vim/pack/plugins/start/vim-pug
git clone https://github.com/wavded/vim-stylus.git ~/.vim/pack/plugins/start/vim-stylus
git clone https://github.com/posva/vim-vue.git ~/.vim/pack/plugins/start/vim-vue
#git clone https://github.com/scrooloose/nerdtree.git ~/.vim/pack/plugins/start/nerdtree
git clone https://github.com/tpope/vim-obsession.git ~/.vim/pack/plugins/start/vim-obsession
git clone https://github.com/tpope/vim-surround.git ~/.vim/pack/plugins/start/vim-surround
git clone https://github.com/vim-jp/vimdoc-ja.git ~/.vim/pack/plugins/start/vimdoc-ja
git clone https://github.com/vim-scripts/AutoComplPop.git ~/.vim/pack/plugins/start/AutoComplPop
git clone https://github.com/vim-syntastic/syntastic.git ~/.vim/pack/plugins/start/syntastic
git clone https://github.com/editorconfig/editorconfig-vim.git ~/.vim/pack/plugins/start/editorconfig-vim
#git clone https://github.com/ctrlpvim/ctrlp.vim.git ~/.vim/pack/plugins/start/ctrlp
git clone https://github.com/junegunn/fzf.vim.git ~/.vim/pack/plugins/start/fzf



# tpm
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm

# dotfiles

## install my dotfiles
git clone https://github.com/cilqnd/dotfiles.git ~/Dev/dotfiles

## create dotfiles symlinks
ln -s ~/Dev/dotfiles/.bash_profile ~/.bash_profile
ln -s ~/Dev/dotfiles/.bashrc ~/.bashrc
ln -s ~/Dev/dotfiles/.ctags ~/.ctags
ln -s ~/Dev/dotfiles/.sqliterc ~/.sqliterc
ln -s ~/Dev/dotfiles/.tmux.conf ~/.tmux.conf
ln -s ~/Dev/dotfiles/.vimrc ~/.vimrc

## reload .bash_profile
source .bash_profile

# docs
git clone https://example.com/user/docs.git ~/Documents/docs
