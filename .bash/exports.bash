[ -z "${DOTPATH:-}" ] && DOTPATH=$HOME/.dotfiles; export DOTPATH

export TMUX_CONF=$HOME/.tmux
export LYNX_LSS=$HOME/.lynx/.lynx.lss
export RIPGREP_CONFIG_PATH=$HOME/.ripgreprc
#export RANGER_LOAD_DEFAULT_RC=$HOME/.rc.conf

export YDIFF_OPTIONS='-s -w0 --wrap'

#export LC_ALL=en_US.UTF-8

HISTSIZE=10000
HISTFILESIZE=10000
HISTCONTROL=ignoreboth:erasedups
HISTIGNORE=history:ls
PROMPT_COMMAND="history -n; history -w; history -c; history -r; $PROMPT_COMMAND"

export EDITOR=vim

export CLICOLOR=1
export LSCOLORS=Cxfxcxdxbxegedabagacad

export PROMPT_DIRTRIM=2
