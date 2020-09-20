set-environment -g TMUX_PLUGIN_MANAGER_PATH $XDG_CONFIG_HOME/tmux/plugins

set-option -g @tpm_plugins ' \
  fcsonline/tmux-thumbs \
  jbnicolai/tmux-fpp \
  schasse/tmux-jump \
  tmux-plugins/tmux-resurrect \
  tmux-plugins/tpm \
  tmux-plugins/tmux-prefix-highlight \
  wfxr/tmux-fzf-url \
'

run-shell $XDG_CONFIG_HOME/tmux/plugins/tpm/tpm
