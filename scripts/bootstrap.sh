#!/usr/bin/env sh

mkdir $HOME/bin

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
./neovim.sh

# install ranger plugins
./ranger.sh

# make ranger_devicons
cd $XDG_CONFIG_HOME/ranger/plugins/ranger_devicons ; make install ; cd -

# skk dictionary
cd $XDG_CONFIG_HOME/.config/skk-cli ; \
  curl -fLO http://openlab.jp/skk/dic/SKK-JISYO.L.gz ; \
  gzip -d SKK-JISYO.L.gz ; \
  cd -

# install yaskkserv2
git clone https://github.com/wachikun/yaskkserv2.git $HOME/Dev/yaskkserv2 ; \
  cd $HOME/Dev/yaskkserv2 ; \
  cargo build --release ; \
  cp -av target/release/yaskkserv2 $HOME/bin ; \
  cp -av target/release/yaskkserv2_make_dictionary $HOME/bin ; \
  cd - ; \
  exec $SHELL -l ; \
  yaskkserv2_make_dictionary --dictionary-filename=/tmp/dictionary.yaskkserv2 .config/skk-cli/SKK-JISYO.L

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
