[ -z "${DOTPATH:-}" ] && DOTPATH=$HOME/.dotfiles; export DOTPATH

export TMUX_CONF=$HOME/.tmux

export LYNX_LSS=$HOME/.lynx/.lynx.lss

export RIPGREP_CONFIG_PATH=$HOME/.ripgreprc

#export LC_ALL=en_US.UTF-8

export HISTSIZE=10000
export HISTFILESIZE=10000
export HISTCONTROL=ignoreboth:erasedups
export HISTIGNORE=history:ls

export EDITOR=vim

export CLICOLOR=1
export LSCOLORS=Cxfxcxdxbxegedabagacad

export PROMPT_DIRTRIM=2
