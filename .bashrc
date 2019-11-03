BASH_CONF=$HOME/.bash

source $BASH_CONF/init.bash
source $BASH_CONF/exports.bash
source $BASH_CONF/git-prompt.bash
source $BASH_CONF/git-completion.bash
source $BASH_CONF/aliases.bash
source $BASH_CONF/options.bash
source $BASH_CONF/prompts.bash
source $BASH_CONF/fzf.bash
source $BASH_CONF/bindings.bash
source $BASH_CONF/functions.bash

# auto start tmux.
#[ -z "$TMUX"  ] && { tmux attach || exec tmux new-session;}
