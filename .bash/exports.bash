[ -z "${DOTPATH:-}" ] && DOTPATH=$HOME/.dotfiles; export DOTPATH

export XDG_CONFIG_HOME=$HOME/.config
export TMUX_CONF=$HOME/.tmux
export LYNX_LSS=$HOME/.lynx/.lynx.lss

export YDIFF_OPTIONS='-s -w0 --wrap'

# less
#export LESS='-iMNRSX'
#export LESS=-R
export LESS_TERMCAP_mb=$'\e[1;31m'
export LESS_TERMCAP_md=$'\e[1;36m'
export LESS_TERMCAP_me=$'\e[0m'
export LESS_TERMCAP_so=$'\e[01;44;37m'
export LESS_TERMCAP_se=$'\e[0m'
export LESS_TERMCAP_us=$'\e[01;32m'
export LESS_TERMCAP_ue=$'\e[0m'

# nnn
export NNN_USE_EDITOR=1
#export NNN_CONTEXT_COLORS='1234'
#export NNN_NO_AUTOSELECT=1
#export NNN_RESTRICT_NAV_OPEN=1
#export NNN_TRASH=1

#export LC_ALL=en_US.UTF-8
#export LANG="ja_JP.UTF-8"
export LC_CTYPE="en_US.UTF-8"

HISTSIZE=10000
HISTFILESIZE=10000
HISTCONTROL=ignoreboth:erasedups
HISTIGNORE="!(+(*\ *))"
#HISTIGNORE=history:ls
PROMPT_COMMAND="history -n; history -w; history -c; history -r; $PROMPT_COMMAND"

export EDITOR=vim

export CLICOLOR=1
export LSCOLORS=gxGxcxdxCxegedabagacad
#export LSCOLORS=Cxfxcxdxbxegedabagacad

export PROMPT_DIRTRIM=2

export GOPATH=$HOME/go
export GOBIN=$GOPATH/bin

export RUSTBIN="$HOME/.cargo/bin"

export GEMPATH="$HOME/.gem/ruby/2.3.0/bin"

#export NODE_PATH=/usr/local/lib/node_modules

export PATH="/usr/local/opt/openjdk/bin:$PATH:$GEMPATH"
