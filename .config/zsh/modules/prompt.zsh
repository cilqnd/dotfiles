autoload -Uz colors && colors
# プロンプトで環境変数を使用できるように
setopt PROMPT_SUBST
# PROMPT='${TMUX:+t }%# '
# PROMPT='${TMUX:+• }%# '
# PROMPT='$( [[ -n "$TMUX" ]] && printf "%%{$fg[cyan]%%}●%%{$reset_color%%} " )%# '
PROMPT='$( [[ -n "$TMUX" ]] && printf "%%{$fg[cyan]%%}•%%{$reset_color%%} " )%# '
