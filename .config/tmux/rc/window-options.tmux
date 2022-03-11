set-window-option -g mode-keys vi
set-window-option -g xterm-keys on
set-window-option -g window-status-format '#[fg=#81A1C1,bg=#2e3440,bold] #I #W #[fg=#81A1C1,bold]#{?#F,#F ,}'
set-window-option -g window-status-current-format '#[fg=#2e3440,bg=#81A1C1,bold] #I #W #[fg=#2e3440,bold]#{?#F,#F ,}'
# set-window-option -g window-status-current-format '#[fg=#2e3440,bg=#81A1C1,bold]（#[fg=#2e3440,bg=#81A1C1,bold]#I #W #{?#F,#F ,}）'
set-window-option -g window-status-separator ''
set-window-option -g aggressive-resize on
set-window-option -g pane-base-index 1
set-window-option -g clock-mode-colour cyan

# vim: set filetype=tmux :
