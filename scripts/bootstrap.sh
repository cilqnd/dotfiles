#!/usr/bin/env sh

# install Command Line Developer Tools
xcode-select --install

# install brew
/usr/bin/ruby -e "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install)"

# install brew packages
brew bundle --verbose

# setting asdf
./asdf.sh

# install tmux plugins
./tmux.sh

# install vim plugins
./vim.sh

# install ranger plugins
./ranger.sh

# make ranger_devicons
cd ~/.config/ranger/plugins/ranger_devicons && make install && cd -

# diff-highlight
ln -s /usr/local/share/git-core/contrib/diff-highlight/diff-highlight /usr/local/bin/diff-highlight

# setting MacOS
./macintosh.sh

# start services
brew services start yabai
brew services start skhd
brew services start spacebar

# install yabai sa
sudo yabai --install-sa

# clone memo
git clone https://github.com/cilqnd/memo $HOME/memo
