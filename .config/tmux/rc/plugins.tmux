set -g @plugin 'tmux-plugins/tpm'
set -g @plugin 'ddzero2c/tmux-easymotion#v1.2.0'

set -g @easymotion-s 'j'
set -g @easymotion-s2 'J'

set-environment -g TMUX_PLUGIN_MANAGER_PATH "$XDG_DATA_HOME/tmux/plugins"
run-shell "$(brew --prefix tpm)/share/tpm/tpm"
