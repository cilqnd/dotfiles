export XDG_CONFIG_HOME=$HOME/.config
export XDG_DATA_HOME=$HOME/.local/share
export XDG_CACHE_HOME=$HOME/.cache

export BASH_CONF=$XDG_CONFIG_HOME/bash

export ASDF_CONFIG_FILE="${XDG_CONFIG_HOME}/asdf/asdfrc"

export YDIFF_OPTIONS='-s -w0 --wrap'

export LESS_TERMCAP_mb=$'\e[1;31m'
export LESS_TERMCAP_md=$'\e[1;36m'
export LESS_TERMCAP_me=$'\e[0m'
export LESS_TERMCAP_so=$'\e[01;44;37m'
export LESS_TERMCAP_se=$'\e[0m'
export LESS_TERMCAP_us=$'\e[01;32m'
export LESS_TERMCAP_ue=$'\e[0m'

export LC_CTYPE="en_US.UTF-8"

HISTSIZE=10000
HISTFILESIZE=10000
HISTCONTROL=ignoreboth:erasedups
HISTIGNORE="!(+(*\ *))"
PROMPT_COMMAND="history -n; history -w; history -c; history -r; $PROMPT_COMMAND"

export EDITOR=vim

export CLICOLOR=1
export LSCOLORS=gxGxcxdxCxegedabagacad

export PROMPT_DIRTRIM=2

export GOPATH="$HOME/go"
export GOBIN="$GOPATH/bin"

export RUSTBIN="$HOME/.cargo/bin"

export GEMPATH="$HOME/.gem/ruby/2.3.0/bin"

export COREUTILSPATH="/usr/local/opt/coreutils/libexec/gnubin"

export PATH="/usr/local/bin:$HOME/bin:$GOBIN:$RUSTBIN:$GEMPATH:$PATH"
