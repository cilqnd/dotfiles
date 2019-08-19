[ -z "$PS1" ] && return
[ -z "${DOTPATH:-}" ] && DOTPATH=$HOME/.dotfiles; export DOTPATH

#[ -f $DOTPATH/bin/.fzf.bash ] && source $DOTPATH/bin/.fzf.bash
[ -f $DOTPATH/bin/git-prompt.sh ] && source $DOTPATH/bin/git-prompt.sh
[ -f $DOTPATH/bin/git-completion.bash ] && source $DOTPATH/bin/git-completion.bash
[ -f $HOME/.inputrc ] && bind -f $HOME/.inputrc

#export LC_ALL=en_US.UTF-8
export HISTSIZE=10000
export HISTFILESIZE=10000
export HISTCONTROL=ignoreboth:erasedups

export EDITOR=vim

export CLICOLOR=1
export LSCOLORS=Cxfxcxdxbxegedabagacad

export PROMPT_DIRTRIM=2

export LYNX_LSS=${HOME}/.lynx.lss

export FZF_DEFAULT_COLORS='--color=dark,hl:33,hl+:37,fg+:235,bg+:136,fg+:254,info:254,prompt:37,spinner:108,pointer:235,marker:235'
export FZF_DEFAULT_COMMAND='fd --type file --hidden --follow --exclude .git --color always'
export FZF_DEFAULT_OPTS="
    --height '40%'
    --extended --ansi --multi --reverse --inline-info --cycle
    --preview 'bat --color=always --style=header,grid --line-range :100 {}'
    $FZF_DEFAULT_COLORS
"
export FZF_LEGACY_KEYBINDINGS=0
export FZF_TMUX=1
export FZF_TMUX_HEIGHT='40%'
#export FZF_FIND_FILE_COMMAND='rg --files --hidden --follow --glob "!.git/*"'

#export FZF_DEFAULT_COMMAND='rg --files --hidden --follow --glob "!.git/*"'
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
#alias hfix='history -n && history | sort -k2 -k1nr | uniq -f1 | sort -n | cut -c8- > ~/.tmp$$ && history -c && history -r ~/.tmp$$ && history -w && rm ~/.tmp$$'

#set +o history

shopt -u histappend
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

#PROMPT_COMMAND="history -a; history -c; history -r; $PROMPT_COMMAND"

RESET="\[\e[0m\]"
WHITE="\[\e[0;38;5;015m\]"
BLUE1="\[\e[0;38;5;021m\]"
DODGERBLUE1="\[\e[1;38;5;033m\]"
CORNFLOWERBLUE="\[\e[1;38;5;069m\]"
LIGHTSLATEBLUE="\[\e[1;38;5;105m\]"
MEDIUMPURPLE1="\[\e[1;38;5;141m\]"
ORANGE3="\[\e[1;38;5;172m\]"
HONEYDEW2="\[\e[1;38;5;194m\]"
LIGHTCYAN1="\[\e[1;38;5;195m\]"
RED1="\[\e[0;38;5;196m\]"
DARKORANGE="\[\e[1;38;5;208m\]"
GREY93="\[\e[1;38;5;255m\]"
GREY39="\[\e[0;38;5;241m\]"
ROYALBLUE1="\[\e[1;38;5;063m\]"

GITPS='$(__git_ps1 "\[\e[0;38;5;015m\] on\[\e[1;38;5;208m\] %s")'

PS1="\[\e]0;\w\007\]"
#PS1+="\n"
PS1+="$ROYALBLUE1\$"
#PS1+="\u "
#PS1+="$RESET cilqnd"
#PS1+="$RESET at local"
PS1+="$WHITE in"
PS1+="$DODGERBLUE1 \w"
PS1+="$GITPS"
PS1+='$(if test "\j" -ne "0"; then echo -e "\[\e[0;38;5;241m\] \j\[\e[0;38;5;015m\] jobs"; fi)'
PS1+="\n $GREY93> $RESET"

bind -x '"\C-b\C-x": "tmux"'
bind -x '"\C-b\C-t": "tig --all"'
bind -x '"\C-b\C-v": "vim"'


export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

if command -v pyenv 1>/dev/null 2>&1; then
 eval "$(pyenv init -)"
fi
