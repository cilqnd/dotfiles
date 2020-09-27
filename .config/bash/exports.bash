export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CACHE_HOME="$HOME/.cache"

export ASDF_CONFIG_FILE="$XDG_CONFIG_HOME/asdf/asdfrc"

export BASH_HOME="$XDG_CONFIG_HOME/bash"

export BAT_THEME="Nord"

export CURL_HOME="$XDG_CONFIG_HOME/curl"

export EXINIT='let $MYVIMRC="$XDG_CONFIG_HOME/vim/vimrc" | source $MYVIMRC'

export FPP_DISABLE_SPLIT=1

export INPUTRC="$XDG_CONFIG_HOME/readline/inputrc"

export LESSHISTFILE="$XDG_CACHE_HOME/less/history"

export MYSQL_HOME="$XDG_CONFIG_HOME/mysql"

export PSQLRC="$XDG_CONFIG_HOME/pg/psqlrc"

export PSQL_HISTORY="$XDG_CACHE_HOME/pg/history"

export RIPGREP_CONFIG_PATH="$XDG_CONFIG_HOME/ripgrep/rc"

export LC_CTYPE=en_US.UTF-8

HISTSIZE=10000
HISTFILESIZE=10000
HISTCONTROL=ignoreboth:erasedups
HISTIGNORE="!(+(*\ *))"

PROMPT_COMMAND="history -n; history -w; history -c; history -r; $PROMPT_COMMAND"

export EDITOR="nvim"

export PROMPT_DIRTRIM=2

COREUTILS_PATH="/usr/local/opt/coreutils/libexec/gnubin"

CARGO_PATH="$HOME/.cargo/bin"

export GOPATH="$HOME/go"

export GOBIN="$GOPATH/bin"

export DEFAULT_PATH="/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin"

export PATH="$COREUTILS_PATH:/usr/local/sbin:$DEFAULT_PATH:$HOME/.local/bin:$CARGO_PATH:$GOBIN"
