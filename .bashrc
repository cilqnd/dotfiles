export XDG_CONFIG_HOME=$HOME/.config
export XDG_DATA_HOME=$HOME/.local/share
export XDG_CACHE_HOME=$HOME/.cache

BASH_CONF=$XDG_CONFIG_HOME/bash

source $BASH_CONF/init.bash
source $BASH_CONF/exports.bash

source /usr/local/etc/bash_completion.d/*

source /usr/local/opt/asdf/asdf.sh
source /usr/local/opt/asdf/etc/bash_completion.d/asdf.bash

source $BASH_CONF/aliases.bash
source $BASH_CONF/options.bash
source $BASH_CONF/prompts.bash
source $BASH_CONF/fzf.bash
source $BASH_CONF/bindings.bash
source $BASH_CONF/functions.bash
