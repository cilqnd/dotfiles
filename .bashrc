[ -z "$PS1" ] && return

# Ctrl-s を使用できるように
[[ -t 0 ]] && stty -ixon -ixoff

source $BASH_HOME/prompt.bash
source $BASH_HOME/aliases.bash
source $BASH_HOME/options.bash

# source $BASH_HOME/asdf.bash
source $BASH_HOME/dircolors.bash
