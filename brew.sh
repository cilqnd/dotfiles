#!/usr/bin/env sh

# brew packages
# brew install \
#              ack \
#              atool \
#              buku \
#              exa \
#              fasd \
#              grv \
#              hexyl \
#              imlib2 \
#              lazygit \
#              libcaca \
#              lynx \
#              mediainfo \
#              ncdu \
#              neofetch \
#              neovim \
#              prettyping \
#              reattach-to-user-namespace \
#              tokei \
#              universal-ctags/universal-ctags/universal-ctags \
#              w3m \
#              xpdf \
#              ydiff \
#              z \
#              zsh \
#              skanehira/docui/docui \

brew cask install \
                  alacritty \
                  docker \
                  google-chrome \
                  google-japanese-ime \
                  homebrew/cask-fonts/font-hack-nerd-font \
                  homebrew/cask-fonts/font-source-code-pro \
                  nosql-workbench-for-amazon-dynamodb \
                  osxfuse \
                  vlc

brew install \
             bash \
             bat \
             bindfs \
             fd \
             ffmpegthumbnailer \
             fish \
             fx \
             fzf \
             git \
             go \
             graphviz \
             grpcurl \
             highlight \
             htop \
             httpie \
             jq \
             mycli \
             mysql \
             neomutt \
             newsboat \
             node \
             openjdk \
             pgcli \
             postgresql \
             pspg \
             ranger \
             redis \
             ripgrep \
             the_silver_searcher \
             tig \
             tmux \
             tree \
             vim \
             weechat \
             wget \
             amalkh5/telsocket/telsocket \
             cmacrae/formulae/spacebar \
             dbcli/tap/litecli \
             jesseduffield/lazydocker/lazydocker \
             koekeishiya/formulae/skhd \
             koekeishiya/formulae/yabai \
             wtfutil/wtfutil/wtfutil

# start services
brew services start yabai
brew services start skhd
brew services start spacebar

# python packages
pip3 install mitzasql
pip3 install sqlcrush

# golang packages
go get -v -u github.com/asciimoo/wuzz
go get -v -u github.com/skanehira/pst
go get -v -u howl.moe/claws

# node packages
npm -g install madge

# # ranger_devicons
# cd ~/.config/ranger/plugins/ranger_devicons && make install && cd -
#
# # diff-highlight
# ln -s /usr/local/share/git-core/contrib/diff-highlight/diff-highlight /usr/local/bin/diff-highlight
#
# # yabai
# sudo yabai --install-sa
#
# # install brew
# /usr/bin/ruby -e "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install)"
