[ -z "$PS1" ] && return

#[ -n "$VIMRUNTIME" ] && return

if [ -z "${DOTPATH:-}" ]; then
  DOTPATH=$HOME/.dotfiles; export DOTPATH
fi

export HISTSIZE=10000
export HISTFILESIZE=10000
export HISTCONTROL=ignoreboth:erasedups
export EDITOR=vim

source $DOTPATH/bin/git-prompt.sh

shopt -s histappend
shopt -s cmdhist
shopt -s extglob

if [[ -t 0 ]]; then
  stty -ixon
fi

GIT_PS1_SHOWDIRTYSTATE=true
GIT_PS1_SHOWUNTRACKEDFILES=true
GIT_PS1_SHOWSTASHSTATE=true
GIT_PS1_SHOWUPSTREAM=auto

function prompt {
  local GITPS='$(__git_ps1 "%s")'
  local RESET="\[\e[0m\]"
  local RED="\[\e[0;31m\]"
  local BRED="\[\e[1;31m\]"
  local GREEN="\[\e[0;32m\]"
  local BGREEN="\[\e[1;32m\]"
  local YELLOW="\[\e[0;33m\]"
  local BYELLOW="\[\e[1;33m\]"
  local BLUE="\[\e[0;34m\]"
  local PURPLE="\[\e[0;35m\]"
  local CYAN="\[\e[0;36m\]"
  local BCYAN="\[\e[1;36m\]"
  local WHITE="\[\e[0;37m\]"
  PS1="$YELLOW[$WHITE\W$YELLOW] $RED[$WHITE$GITPS$RED] $WHITE> $RESET"
}
prompt

bind '"jj": vi-movement-mode'

# 消したいけどどこで使用しているか不明

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

if command -v pyenv 1>/dev/null 2>&1; then
 eval "$(pyenv init -)"
fi
