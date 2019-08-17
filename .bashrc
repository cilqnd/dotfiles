[ -z "$PS1" ] && return

if [ -z "${DOTPATH:-}" ]; then
  DOTPATH=$HOME/.dotfiles; export DOTPATH
fi

export HISTSIZE=10000
export HISTFILESIZE=10000
export HISTCONTROL=ignoreboth:erasedups
export EDITOR=vim
export CLICOLOR=1
export LSCOLORS=Cxfxcxdxbxegedabagacad

alias ls='exa'
alias ll='exa -ahl --git'
alias cat='bat'

source $DOTPATH/bin/git-prompt.sh

shopt -s histappend
shopt -s cmdhist
shopt -s extglob

if [[ -t 0 ]]; then
  stty -ixon
fi

GIT_PS1_DESCRIBE_STYLE=default
GIT_PS1_SHOWCOLORHINTS=1
GIT_PS1_SHOWDIRTYSTATE=1
GIT_PS1_SHOWSTASHSTATE=1
GIT_PS1_SHOWUNTRACKEDFILES=1
GIT_PS1_SHOWUPSTREAM=verbose
GIT_PS1_STATESEPARATOR="|"
GITPS='$(__git_ps1 "%s")'

RESET="\[\e[0m\]"
RED="\[\e[0;31m\]"
BRED="\[\e[1;31m\]"
GREEN="\[\e[0;32m\]"
BGREEN="\[\e[1;32m\]"
YELLOW="\[\e[0;33m\]"
BYELLOW="\[\e[1;33m\]"
BLUE="\[\e[0;34m\]"
PURPLE="\[\e[0;35m\]"
CYAN="\[\e[0;36m\]"
BCYAN="\[\e[1;36m\]"
WHITE="\[\e[0;37m\]"
PS1="\n$YELLOW[$WHITE\W$YELLOW] $RED[$WHITE$GITPS$RED]$WHITE\n\$ $RESET"

bind '"jj": vi-movement-mode'


export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

if command -v pyenv 1>/dev/null 2>&1; then
 eval "$(pyenv init -)"
fi
