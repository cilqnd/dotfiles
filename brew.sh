#!/usr/bin/env sh

# brew packages
brew install \
             #ack \
             #atool \
             bash \
             bat \
             bindfs \
             #buku \
             #exa \
             #fasd \
             fd \
             ffmpegthumbnailer \
             fish \
             fx \
             fzf \
             git \
             go \
             graphviz \
             #grv \
             grpcurl \
             #hexyl \
             highlight \
             htop \
             httpie \
             #imlib2 \
             jq \
             #lazygit \
             #libcaca \
             #lynx \
             #mediainfo \
             mycli \
             mysql \
             #ncdu \
             #neofetch \
             neomutt \
             #neovim \
             newsboat \
             node \
             openjdk \
             pgcli \
             postgresql \
             #prettyping \
             pspg \
             ranger \
             redis \
             #reattach-to-user-namespace \
             ripgrep \
             tig \
             tmux \
             #tokei \
             #the_silver_searcher \
             #brew install --HEAD universal-ctags/universal-ctags/universal-ctags \
             vim \
             weechat \
             wtfutil/wtfutil/wtfutil \
             #w3m \
             #xpdf \
             #ydiff \
             #z \
             #zsh \
             amalkh5/telsocket/telsocket \
             dbcli/tap/litecli \
             jesseduffield/lazydocker/lazydocker \
             koekeishiya/formulae/yabai \
             koekeishiya/formulae/skhd \
             #skanehira/docui/docui \
             cmacrae/formulae/spacebar

brew cask install \
                  alacritty \
                  osxfuse \
                  nosql-workbench-for-amazon-dynamodb \
                  caskroom/fonts/font-source-code-pro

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
# # yabai
# sudo yabai --install-sa
#
# # diff-highlight
# ln -s /usr/local/share/git-core/contrib/diff-highlight/diff-highlight /usr/local/bin/diff-highlight
#
# # install brew
# /usr/bin/ruby -e "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install)"
