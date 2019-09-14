setw -g mode-keys vi
setw -g xterm-keys on
setw -g window-status-style dim
setw -g window-status-current-style bright
setw -g window-status-format " #I: #W #[default]"
setw -g window-status-current-format "#[fg=colour015,bg=colour063,bold] #I: #W#{?window_zoomed_flag, Z,} #[default]"
setw -g visual-bell on
setw -g monitor-activity on

setw -g pane-base-index 1

# vim: ft=config
