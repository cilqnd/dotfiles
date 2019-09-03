setw -g mode-keys vi
setw -g xterm-keys on
setw -g window-status-style dim
setw -g window-status-current-style bright
setw -g window-status-format " #I: #W #[default]"
setw -g window-status-current-format "#[fg=colour15,bg=colour63,bold] #I: #W#{?window_zoomed_flag, Z,} #[default]"
setw -g visual-bell on
setw -g monitor-activity on

# vim: ft=config
