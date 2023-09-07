set-window-option -g mode-keys vi
set-window-option -g xterm-keys on
# 非アクティブのペイン
set-window-option -g window-status-format '#[fg=#eceff4]#I:#W #{?#F,#F,}'
# アクティブのペイン
set-window-option -g window-status-current-format '#[fg=#81a1c1]#I:#W #{?#F,#F,}'
set-window-option -g window-status-separator ' '
set-window-option -g aggressive-resize on
set-window-option -g pane-base-index 1
set-window-option -g clock-mode-colour blue

# vim: set filetype=tmux :
