set-window-option -g mode-keys vi
set-window-option -g xterm-keys on
set-window-option -g window-status-format "#{?client_prefix,#[fg=colour8]#[bg=default],#[fg=colour8]#[bg=default]#[reverse]}▓▒░ #W#{?window_zoomed_flag, Z,} ░▒▓"
set-window-option -g window-status-current-format "#{?client_prefix,#[fg=colour147]#[bg=default],#[fg=colour147]#[bg=default]#[reverse]}▓▒░ #W#{?window_zoomed_flag, Z,} ░▒▓"
set-window-option -g visual-bell on
set-window-option -g aggressive-resize on
set-window-option -g pane-base-index 1

# vim: ft=config
