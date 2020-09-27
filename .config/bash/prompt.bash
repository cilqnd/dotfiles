DARKCYAN="\[\e[1;38;5;036m\]"
DARKORANGE="\[\e[1;38;5;208m\]"
GREY93="\[\e[1;38;5;255m\]"
RESET="\[\e[0m\]"

PS1="\[\e]0;\w\007\]"
PS1+='$(if test "\j" -ne "0"; then echo "\[\e[1;38;5;255m\] ❯\[\e[1;38;5;222m\] \j"; fi)'
[ -n "$VIM_TERMINAL" ] && PS1+="$GREY93 ❯$DARKCYAN VIM"
[ -n "$RANGER_LEVEL" ] && PS1+="$GREY93 ❯$DARKORANGE RANGER"
PS1+="$GREY93 ❯ $RESET"
