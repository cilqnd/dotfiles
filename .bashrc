shopt -s histappend
shopt -s cmdhist
shopt -s extglob

export HISTSIZE=10000
export HISTFILESIZE=10000
export HISTCONTROL=ignoreboth:erasedups
export EDITOR=vim

if [[ -t 0 ]]; then
  #stty stop undef
  #stty start undef
  stty -ixon
fi

function prompt {
  local RESET="\[\e[0m\]"
  local RED="\[\e[1;31m\]"
  local GREEN="\[\e[1;32m\]"
  local YELLOW="\[\e[1;33m\]"
  local BLUE="\[\e[1;104m\]"
  local PURPLE="\[\e[1;35m\]"
  local CYAN="\[\e[1;36m\]"
  local WHITE="\[\e[1;37m\]"
  PS1="$GREEN> $RESET"
  #PS1="> "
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
