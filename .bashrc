[ -f ~/.fzf.bash ] && source ~/.fzf.bash


# history settings

shopt -s histappend
shopt -s cmdhist
shopt -s extglob
export HISTSIZE=10000
export HISTFILESIZE=10000
export HISTIGNORE="!(+(*\ *))"
export HISTCONTROL=ignoreboth:erasedups
alias hfix='history -n && history | sort -k2 -k1nr | uniq -f1 | sort -n | cut -c8- > ~/.tmp$$ && history -c && history -r ~/.tmp$$ && history -w && rm ~/.tmp$$'
PROMPT_COMMAND="hfix; $PROMPT_COMMAND"

alias edit='docker run -it --rm -v $(pwd):/tmp -e DISPLAY=$(hostname):0 cilqnd/alpine-neovim'
