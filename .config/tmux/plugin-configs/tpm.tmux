set-environment -g TMUX_PLUGIN_MANAGER_PATH $XDG_CONFIG_HOME/tmux/plugins

set-option -g @plugin 'fcsonline/tmux-thumbs'
set-option -g @plugin 'jbnicolai/tmux-fpp'
set-option -g @plugin 'kristijanhusak/tmux-simple-git-status'
set-option -g @plugin 'schasse/tmux-jump'
set-option -g @plugin 'tmux-plugins/tmux-resurrect'
set-option -g @plugin 'tmux-plugins/tpm'
set-option -g @plugin 'tmux-plugins/tmux-prefix-highlight'
set-option -g @plugin 'wfxr/tmux-fzf-url'

run $XDG_CONFIG_HOME/tmux/plugins/tpm/tpm
