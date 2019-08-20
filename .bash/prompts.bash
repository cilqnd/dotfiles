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
