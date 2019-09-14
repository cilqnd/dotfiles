[ -z "${DOTPATH:-}" ] && DOTPATH=$HOME/.dotfiles; export DOTPATH

export TMUX_CONF=$HOME/.tmux
export LYNX_LSS=$HOME/.lynx/.lynx.lss

export YDIFF_OPTIONS='-s -w0 --wrap'
export LESS='-iMNRSX'

#export LC_ALL=en_US.UTF-8

HISTSIZE=10000
HISTFILESIZE=10000
HISTCONTROL=ignoreboth:erasedups
HISTIGNORE="!(+(*\ *))"
#HISTIGNORE=history:ls
PROMPT_COMMAND="history -n; history -w; history -c; history -r; $PROMPT_COMMAND"

export EDITOR=vim

export CLICOLOR=1
export LSCOLORS=Cxfxcxdxbxegedabagacad

export PROMPT_DIRTRIM=2
