[ -z "$PS1" ] && return

[[ -t 0 ]] && stty -ixon -ixoff

source $BASH_HOME/prompt.bash
source $BASH_HOME/aliases.bash
source $BASH_HOME/options.bash
source $BASH_HOME/functions.bash
source $BASH_HOME/bindings.bash

for file in /usr/local/etc/bash_completion.d/*; do
  source $file
done

source /usr/local/opt/asdf/asdf.sh
source /usr/local/opt/asdf/etc/bash_completion.d/asdf.bash

source $BASH_HOME/dircolors.bash

source $BASH_HOME/fzf.bash

source $BASH_HOME/tmux.bash
