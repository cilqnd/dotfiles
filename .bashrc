shopt -s histappend
shopt -s cmdhist
shopt -s extglob

export HISTSIZE=10000
export HISTFILESIZE=10000
export HISTCONTROL=ignoreboth:erasedups
export EDITOR=vim

if [[ -t 0 ]]; then
  stty stop undef
  stty start undef
fi

function prompt {
  local BLUE="\[\e[1;34m\]"
  local RED="\[\e[1;31m\]"
  local GREEN="\[\e[1;32m\]"
  local WHITE="\[\e[00m\]"
  local GRAY="\[\e[1;37m\]"
  PS1="$GREEN>$WHITE "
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
