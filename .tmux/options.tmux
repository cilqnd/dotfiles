set -g prefix C-t

set -g visual-activity on
set -g bell-action any

set -g status on
#set -g status off
#set -g status-position top
set -g status-position bottom
set -g status-justify centre
set -g status-fg "colour255"
set -g status-bg "colour238"
set -g status-interval 1

#set -g status-left '#{?client_prefix,#[reverse],}#[fg=colour255,bg=colour241] S:#S I:#I P:#P #(tmux show-option -g mouse | grep -q on && echo "MOUSE MODE ")#[default]'
#set -g status-left '#{?client_prefix,#[reverse],}S:#S I:#I P:#P #(tmux show-option -g mouse | grep -q on && echo "MOUSE MODE ")#[default]'
set -g status-left ''
#set -g status-left-length 90

#set -g status-right '#{?client_prefix,#[reverse],}#[fg=colour255,bg=colour241] %Y/%m/%d %a %H:%M:%S #[default]'
set -g status-right ''
#set -g status-right-length 90

set -g status-fg white
set -g status-bg default

set -g default-terminal xterm-256color
#set-option -g default-terminal "screen-256color"
set -s escape-time 1
set -g set-titles on
set -g renumber-windows on
set -g display-panes-time 2000

set -g pane-border-status bottom
#set -g pane-border-format '#[fg=colour015,bg=colour063,bold] C:#{pane_current_command} '
set -g pane-border-format ' C:#{pane_current_command} '
#set -g pane-border-format '-'
#set -g pane-border-style fg="colour238",bg="colour235"
#set -g pane-active-border-style fg="colour063",bg="colour236"
#set -g pane-active-border-style fg="colour10"
set -g pane-border-style fg="colour238"
#set -g pane-active-border-style fg="colour063"
set -g pane-active-border-style fg="colour061"
#set -g pane-active-border-fg colour10

set -g automatic-rename on
set -g automatic-rename-format '#{b:pane_current_path}'

set -g base-index 1

# vim: ft=config
