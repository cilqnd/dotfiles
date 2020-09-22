set-environment -g TMUX_PLUGIN_MANAGER_PATH $XDG_DATA_HOME/tmux/plugins

set-option -g @tpm_plugins ' \
  fcsonline/tmux-thumbs \
  gmoe/tmux-wifi \
  jbnicolai/tmux-fpp \
  junegunn/tmux-fzf-maccy \
  sainnhe/tmux-fzf \
  sainnhe/tmux-translator \
  samoshkin/tmux-plugin-sysstat \
  schasse/tmux-jump \
  tmux-plugins/tmux-open \
  tmux-plugins/tmux-prefix-highlight \
  tmux-plugins/tmux-resurrect \
  tmux-plugins/tpm \
  wfxr/tmux-fzf-url \
  xamut/tmux-network-bandwidth \
'

run-shell $XDG_DATA_HOME/tmux/plugins/tpm/tpm

# vim: set filetype=tmux :
