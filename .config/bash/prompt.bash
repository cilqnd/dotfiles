RESET="\[\e[0m\]"

PS1="\[\e]0;\w\007\]"
[ -n "$VIM_TERMINAL" ] && PS1+="\e[94m\e[m\e[1;38;2;46;52;64;48;2;129;161;193m VIM \e[m\e[94m \e[m"
[ -n "$RANGER_LEVEL" ] && PS1+="\e[91m\e[m\e[1;38;2;46;52;64;48;2;191;97;106m RANGER \e[m\e[91m \e[m"
PS1+='$(if test "\j" -ne "0"; then echo "\e[94m\e[m\e[1;38;2;46;52;64;48;2;129;161;193m BG \j \e[m\e[94m \e[m"; fi)'
PS1+="$RESET "
