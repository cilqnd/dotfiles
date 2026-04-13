autoload -Uz colors && colors

# プロンプトで環境変数を使用できるように
setopt PROMPT_SUBST

tmux_indicator() {
  [[ -n "$TMUX" ]] && printf "\e[38;2;154;154;194m•\e[0m "
}

# PROMPT='${TMUX:+t }%# '
# PROMPT='${TMUX:+• }%# '
# PROMPT='$( [[ -n "$TMUX" ]] && printf "%%{$fg[cyan]%%}●%%{$reset_color%%} " )%# '
# PROMPT='$( [[ -n "$TMUX" ]] && printf "%%{$fg[cyan]%%}•%%{$reset_color%%} " )%# '
PROMPT='$(tmux_indicator)%# '
