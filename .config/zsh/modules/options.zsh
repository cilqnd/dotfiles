# emacs like
bindkey -d
bindkey -e

# Ctrl-s / Ctrl-q 対策
stty -ixon

# no matches found を厳密運用したいならそのまま
# 緩めたいなら有効化
# setopt nonomatch

# cd 周り
setopt AUTO_CD
setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS

# 履歴共有系
setopt SHARE_HISTORY
setopt EXTENDED_HISTORY

# 重複削減
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_FIND_NO_DUPS

# プロンプトで環境変数を使用できるように
setopt PROMPT_SUBST
