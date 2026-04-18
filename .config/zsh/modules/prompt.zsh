setopt PROMPT_SUBST

# _tmux_indicator=$'%{\e[38;2;154;154;194m%}•%{\e[0m%} '
_tmux_indicator=$'%{\e[38;2;154;154;194m%}●%{\e[0m%} '
PROMPT='${TMUX:+$_tmux_indicator}%# '
