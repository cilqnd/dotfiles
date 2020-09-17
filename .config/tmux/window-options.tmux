set-window-option -g mode-keys vi
set-window-option -g xterm-keys on
set-window-option -g window-status-format "#[fg=colour8]#[bg=default] #{?window_zoomed_flag,#W Z,#W  }"
set-window-option -g window-status-current-format "#[fg=colour147]#[bg=default] #{?window_zoomed_flag,#W Z,#W  }"
set-window-option -g window-status-separator ''
set-window-option -g visual-bell on
set-window-option -g aggressive-resize on
set-window-option -g pane-base-index 1

# vim: set filetype=tmux :
