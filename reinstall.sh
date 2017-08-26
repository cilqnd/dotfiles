# to install by brew
sudo chown -R $USER /usr/local

# create directories
mkdir ~/Dev
mkdir -p ~/Dev/go/src
mkdir -p ~/.vim/colors
mkdir -p ~/.vim/tmp/swap

# install brew
/usr/bin/ruby -e "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install)"

# brew cask
brew tap caskroom/cask
brew tap Homebrew/bundle

# install GUI MacOS applications
brew cask install shiftit
brew cask install google-chrome
brew cask install google-japanese-ime

# install packages by brew
brew install coreutils
brew install glide
brew install go
brew install node@6 --without-npm
brew install reattach-to-user-namespace
brew install sqlite3 --with-fts5 --with-icu4c --with-json1
brew install mysql
brew install tmux
brew install vim --with-override-system-vi
brew install yarn
brew install rename
brew install mysql
brew install gradle

# install app theme
git clone https://github.com/altercation/vim-colors-solarized ~/Dev/vim-colors-solarized
git clone https://github.com/seebi/dircolors-solarized ~/Dev/dircolors-solarized
git clone https://github.com/seebi/tmux-colors-solarized ~/Dev/tmux-colors-solarized
git clone https://github.com/tomislav/osx-terminal.app-colors-solarized ~/Dev/osx-terminal.app-colors-solarized

# copy vim theme to ~/.vim/colors
cp ~/Dev/vim-colors-solarized/colors/solarized.vim ~/.vim/colors

# install vim-go
git clone https://github.com/fatih/vim-go.git ~/.vim/pack/plugins/start/vim-go

# install my dotfiles
git clone https://github.com/cilqnd/dotfiles.git ~/Dev/dotfiles

# create dotfiles symlinks
ln -s ~/Dev/dotfiles/.bash_profile ~/.bash_profile
ln -s ~/Dev/dotfiles/.bashrc ~/.bashrc
ln -s ~/Dev/dotfiles/.sqliterc ~/.sqliterc
ln -s ~/Dev/dotfiles/.tmux.conf ~/.tmux.conf
ln -s ~/Dev/dotfiles/.vimrc ~/.vimrc
