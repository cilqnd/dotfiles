PS1='\[\e[1;32m\]> \[\e[0m\]'

shopt -s histappend
shopt -s cmdhist
shopt -s extglob
export HISTSIZE=10000
export HISTFILESIZE=10000
export HISTCONTROL=ignoreboth:erasedups

#bind '"\er": redraw-current-line'
#bind '"\C-g": "\C-a\C-kfe\C-j"'
#bind '"\C-g\C-i": "\C-a\C-kfds\C-j"'

export EDITOR=vim

if [[ -t 0 ]]; then
  stty stop undef
  stty start undef
fi

# 消したいけどどこで使用しているか不明

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

if command -v pyenv 1>/dev/null 2>&1; then
 eval "$(pyenv init -)"
fi
