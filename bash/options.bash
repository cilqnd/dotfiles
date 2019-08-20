#set +o history
shopt -u histappend
shopt -s cmdhist

shopt -s extglob

[[ -t 0 ]] && stty -ixon
