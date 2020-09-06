#!/usr/bin/env sh

# install brew
/usr/bin/ruby -e "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install)"

# install brew packages
brew bundle

# start services
brew services start yabai
brew services start skhd
brew services start spacebar

# install yabai sa
sudo yabai --install-sa

# install node packages
cd ~/.config/yarn && yarn

# install ranger_devicons
cd ~/.config/ranger/plugins/ranger_devicons && make install && cd -

# diff-highlight
ln -s /usr/local/share/git-core/contrib/diff-highlight/diff-highlight /usr/local/bin/diff-highlight
