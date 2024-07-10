# 補完できてる？
# . /opt/homebrew/opt/asdf/libexec/asdf.sh

PROMPT='%# '

# emacs like な移動を可能に
bindkey -d
bindkey -e

# 補完
autoload -U compinit
compinit
# 大文字小文字を無視して補完
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

# Ctrl-r の逆
stty -ixon

# zsh: no matches found の軽減
# 自動で escape
# setopt nonomatch

# mise を有効化
eval "$(mise activate zsh)"
