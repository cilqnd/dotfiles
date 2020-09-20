[ -z "$PS1" ] && return

[ -f $HOME/.inputrc ] && bind -f $HOME/.inputrc

[[ -t 0 ]] && stty -ixon -ixoff
