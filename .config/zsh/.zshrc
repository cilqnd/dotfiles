# 補完できてる？
# . /opt/homebrew/opt/asdf/libexec/asdf.sh

PROMPT='%# '

# emacs like な移動を可能に
bindkey -d
bindkey -e

# 補完
autoload bashcompinit && bashcompinit 
autoload -Uz compinit && compinit
complete -C terraform terraform

# 大文字小文字を無視して補完
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

# Ctrl-r の逆
stty -ixon

# zsh: no matches found の軽減
# 自動で escape
# setopt nonomatch

# mise を有効化
eval "$(mise activate zsh)"

# brew の sqlite の設定
export LDFLAGS="-L/opt/homebrew/opt/sqlite/lib"
export CPPFLAGS="-I/opt/homebrew/opt/sqlite/include"
export PKG_CONFIG_PATH="/opt/homebrew/opt/sqlite/lib/pkgconfig"
# brew の sqlite が既存の sqlite より優先するように
# .zshenv で設定すると mise により上書きされて最後の方に来てしまうためここで設定
export PATH="/opt/homebrew/opt/sqlite/bin:$PATH"
