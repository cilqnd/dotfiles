set-environment -g TMUX_PLUGIN_MANAGER_PATH $XDG_DATA_HOME/tmux/plugins

set-option -g @tpm_plugins ' \
  fcsonline/tmux-thumbs \
  jbnicolai/tmux-fpp \
  junegunn/tmux-fzf-maccy \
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

# arcticicestudio/nord-tmux
# set -g @nord_tmux_show_status_content "0"
# set -g @nord_tmux_no_patched_font "1"

# vim: set filetype=tmux :
