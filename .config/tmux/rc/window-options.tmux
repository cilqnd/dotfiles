set-window-option -g mode-keys vi
set-window-option -g xterm-keys on
set-window-option -g window-status-format '#[fg=#eceff4,bg=#2e3440]  #I #W #{?#F,#F ,} '
set-window-option -g window-status-current-format '#[fg=#4c566a,bg=#2e3440]#[fg=#eceff4,bg=#4c566a] #I #W #{?#F,#F ,}#[fg=#4c566a,bg=#2e3440]'
set-window-option -g window-status-separator ''
set-window-option -g aggressive-resize on
set-window-option -g pane-base-index 1
set-window-option -g clock-mode-colour blue

# vim: set filetype=tmux :
