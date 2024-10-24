export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CACHE_HOME="$HOME/.cache"
export RIPGREP_CONFIG_PATH="$XDG_CONFIG_HOME/ripgrep/rc"
export CURL_HOME="$XDG_CONFIG_HOME/curl"
export FPP_DISABLE_SPLIT=1
export LESS="--no-init --shift 4 --LONG-PROMPT --RAW-CONTROL-CHARS --hilite-search --ignore-case --HILITE-UNREAD"
export LESSHISTFILE="$XDG_CACHE_HOME/.less_history"
export PSQLRC="$XDG_CONFIG_HOME/pg/psqlrc"
export PSQL_HISTORY="$XDG_CACHE_HOME/pg_history"
export HISTFILE="$XDG_CACHE_HOME/zsh_history"
export PROMPT_DIRTRIM=2
export EDITOR="nvim"
export PAGER="less"
export PATH="$PATH:$HOME/bin"
export DOCKER_HOST=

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
