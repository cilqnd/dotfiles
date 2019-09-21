setw -g mode-keys vi
setw -g xterm-keys on
setw -g window-status-current-style bright
setw -g window-status-format "#[fg=colour8,bg=default]#I: #W#{?window_zoomed_flag, Z,}"
setw -g window-status-current-format "#{?client_prefix,#[reverse],}#[fg=colour10,bg=default]#I: #W#{?window_zoomed_flag, Z,}"
setw -g visual-bell on
setw -g aggressive-resize on
setw -g pane-base-index 1

# vim: ft=config
