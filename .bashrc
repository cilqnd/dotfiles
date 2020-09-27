[ -z "$PS1" ] && return

[[ -t 0 ]] && stty -ixon -ixoff

source $BASH_CONF/aliases.bash
source $BASH_CONF/options.bash
source $BASH_CONF/prompts.bash
source $BASH_CONF/functions.bash
source $BASH_CONF/bindings.bash

for file in /usr/local/etc/bash_completion.d/*; do
  source $file
done

source /usr/local/opt/asdf/asdf.sh
source /usr/local/opt/asdf/etc/bash_completion.d/asdf.bash

source $BASH_CONF/dircolors.bash

source $BASH_CONF/fzf.bash
