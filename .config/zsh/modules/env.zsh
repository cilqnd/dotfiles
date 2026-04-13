export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CACHE_HOME="$HOME/.cache"

export RIPGREP_CONFIG_PATH="$XDG_CONFIG_HOME/ripgrep/rc"
export CURL_HOME="$XDG_CONFIG_HOME/curl"

export LESS="--no-init --shift 4 --LONG-PROMPT --RAW-CONTROL-CHARS --hilite-search --ignore-case --HILITE-UNREAD"
export LESSHISTFILE="$XDG_CACHE_HOME/.less_history"

export PSQLRC="$XDG_CONFIG_HOME/pg/psqlrc"
export PSQL_HISTORY="$XDG_CACHE_HOME/pg_history"

export HISTFILE="$XDG_CACHE_HOME/zsh_history"

export EDITOR="nvim"
export PAGER="less"
export PROMPT_DIRTRIM=2

PROMPT='${TMUX:+ t }%# '

export MANPAGER="sh -c 'col -bx | bat -l man -p'"
