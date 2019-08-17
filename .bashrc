[ -z "$PS1" ] && return
[ -z "${DOTPATH:-}" ] && DOTPATH=$HOME/.dotfiles; export DOTPATH

[ -f $DOTPATH/bin/.fzf.bash ] && source $DOTPATH/bin/.fzf.bash
[ -f $DOTPATH/bin/git-prompt.sh ] && source $DOTPATH/bin/git-prompt.sh
[ -f $DOTPATH/bin/git-completion.bash ] && source $DOTPATH/bin/git-completion.bash

export HISTSIZE=10000
export HISTFILESIZE=10000
export HISTCONTROL=ignoreboth:erasedups
export EDITOR=vim
export CLICOLOR=1
export LSCOLORS=Cxfxcxdxbxegedabagacad

#export FZF_DEFAULT_COLORS="--color=dark,hl:33,hl+:37,fg+:235,bg+:136,fg+:254,info:254,prompt:37,spinner:108,pointer:235,marker:235"
#export FZF_DEFAULT_COMMAND='rg --files --hidden --follow --glob "!.git/*"'

export FZF_DEFAULT_COMMAND='fd --type file --hidden --follow --exclude .git --color always'
export FZF_DEFAULT_OPTS='--extended --ansi --multi --reverse --height 40% --inline-info --cycle'
export FZF_LEGACY_KEYBINDINGS=0
export FZF_FIND_FILE_COMMAND='rg --files --hidden --follow --glob "!.git/*"'
export FZF_TMUX=1
export FZF_TMUX_HEIGHT='40%'

#export FZF_COMPLETION_TRIGGER='~~'
#export FZF_COMPLETION_OPTS='+c -x'
#export FZF_CTRL_T_COMMAND='rg --files --hidden --follow --glob "!.git/*"'
#export FZF_CTRL_T_OPTS='--preview "bat --color=always --style=header,grid --line-range :100 {}"'
#export FZF_CTRL_R_OPTS="--preview 'echo {}' --preview-window down:3:hidden:wrap --bind '?:toggle-preview'"
#export FZF_ALT_C_COMMAND='rg --files --hidden --follow --glob "!.git/*"'
#export FZF_ALT_C_OPTS="--preview 'tree -C {} | head -200'"

alias ls='exa'
alias ll='exa -ahl --git'
alias cat='bat'

shopt -s histappend
shopt -s cmdhist
shopt -s extglob

[[ -t 0 ]] && stty -ixon

GIT_PS1_DESCRIBE_STYLE=default
GIT_PS1_SHOWCOLORHINTS=1
GIT_PS1_SHOWDIRTYSTATE=1
GIT_PS1_SHOWSTASHSTATE=1
GIT_PS1_SHOWUNTRACKEDFILES=1
GIT_PS1_SHOWUPSTREAM=verbose
GIT_PS1_STATESEPARATOR="|"
GITPS='$(__git_ps1 " %s")'

RESET="\[\e[0m\]"
BLACK="\[\e[0;30m\]"
BBLACK="\[\e[1;30m\]"

RED="\[\e[0;31m\]"
BRED="\[\e[1;31m\]"
IRED="\[\e[0;91m\]"
BIRED="\[\e[1;91m\]"

GREEN="\[\e[0;32m\]"
BGREEN="\[\e[1;32m\]"
IGREEN="\[\e[0;92m\]"
BIGREEN="\[\e[1;92m\]"

YELLOW="\[\e[0;33m\]"
BYELLOW="\[\e[1;33m\]"
IYELLOW="\[\e[0;93m\]"
BIYELLOW="\[\e[1;93m\]"

BLUE="\[\e[0;34m\]"
BBLUE="\[\e[1;34m\]"
IBLUE="\[\e[0;94m\]"
BIBLUE="\[\e[1;94m\]"

PURPLE="\[\e[0;35m\]"
BPURPLE="\[\e[1;35m\]"
IPURPLE="\[\e[0;95m\]"
BIPURPLE="\[\e[1;95m\]"

CYAN="\[\e[0;36m\]"
BCYAN="\[\e[1;36m\]"
ICYAN="\[\e[0;96m\]"
BICYAN="\[\e[1;96m\]"

WHITE="\[\e[0;37m\]"
BWHITE="\[\e[1;37m\]"
IWHITE="\[\e[0;97m\]"
BIWHITE="\[\e[1;97m\]"

PS1="\n"
#PS1+="$WHITE["
PS1+="$YELLOW\W"
PS1+="$PURPLE$GITPS"
#PS1+="$WHITE]"
#PS1+="$RESET\n\$ "
PS1+="\n$BWHITE> $RESET"

bind '"jj": vi-movement-mode'


export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

if command -v pyenv 1>/dev/null 2>&1; then
 eval "$(pyenv init -)"
fi
