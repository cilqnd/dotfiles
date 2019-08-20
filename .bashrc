[ -z "${DOTPATH:-}" ] && DOTPATH=$HOME/.dotfiles; export DOTPATH

BASH_CONF=$DOTPATH/bash

source $BASH_CONF/init.bash
source $BASH_CONF/exports.bash
source $BASH_CONF/git-prompt.sh
source $BASH_CONF/git-completion.bash
source $BASH_CONF/aliases.bash
source $BASH_CONF/options.bash
source $BASH_CONF/prompts.bash
source $BASH_CONF/bindings.bash
source $BASH_CONF/fzf.bash
