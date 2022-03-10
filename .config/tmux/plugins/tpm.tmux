set-environment -g TMUX_PLUGIN_MANAGER_PATH $XDG_DATA_HOME/tmux/plugins

set-option -g @tpm_plugins ' \
  junegunn/tmux-fzf-maccy \
  schasse/tmux-jump \
  tmux-plugins/tmux-open \
  tmux-plugins/tmux-prefix-highlight \
  tmux-plugins/tmux-resurrect \
  tmux-plugins/tpm \
'

run-shell $XDG_DATA_HOME/tmux/plugins/tpm/tpm

# vim: set filetype=tmux :
