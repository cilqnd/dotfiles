export XDG_CONFIG_HOME=$HOME/.config
export XDG_DATA_HOME=$HOME/.local/share
export XDG_CACHE_HOME=$HOME/.cache

BASH_CONF=$XDG_CONFIG_HOME/bash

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
