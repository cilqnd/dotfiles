#!/usr/bin/env sh

#brew install \
             #ack \
             #atool \
             #buku \
             #exa \
             #fasd \
             #grv \
             #hexyl \
             #imlib2 \
             #lazygit \
             #libcaca \
             #lynx \
             #mediainfo \
             #ncdu \
             #neofetch \
             #neovim \
             #prettyping \
             #reattach-to-user-namespace \
             #tokei \
             #the_silver_searcher \
             #universal-ctags/universal-ctags/universal-ctags \
             #w3m \
             #xpdf \
             #ydiff \
             #z \
             #zsh \
             #skanehira/docui/docui \

# brew packages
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
             tig \
             tmux \
             vim \
             weechat \
             wtfutil/wtfutil/wtfutil \
             amalkh5/telsocket/telsocket \
             dbcli/tap/litecli \
             jesseduffield/lazydocker/lazydocker \
             koekeishiya/formulae/yabai \
             koekeishiya/formulae/skhd \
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
