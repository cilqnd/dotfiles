# 環境変数の読み込み
source $HOME/.config/bash/exports.bash

# bash-completion の読み込み
[[ -r "$(brew --prefix)/etc/profile.d/bash_completion.sh" ]] && . "$(brew --prefix)/etc/profile.d/bash_completion.sh"

if [ -f $HOME/.bashrc ]; then
    source ~/.bashrc
fi
