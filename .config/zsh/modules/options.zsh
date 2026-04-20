# emacs like
bindkey -d
bindkey -e

# Ctrl-s / Ctrl-q 対策
[[ -t 0 ]] && stty -ixon

# cd 周り
setopt AUTO_CD
setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS
