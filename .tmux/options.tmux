set-option -g prefix C-t

#set-option -g default-shell /usr/local/bin/bash
#set-option -g default-command /usr/local/bin/bash

#set-option -g visual-activity on
#set-option -g bell-action any

set-option -g status on
set-option -g status-position bottom
set-option -g status-justify centre
set-option -g status-fg white
set-option -g status-bg default
set-option -g status-interval 1
set-option -g status-left '#(tmux show-option -g mouse | grep -q on && echo "MOUSE MODE")'
set-option -g status-right ''


set-option -g default-terminal xterm-256color
set-option -s escape-time 1
set-option -g set-titles on
set-option -g renumber-windows on
set-option -g display-panes-time 2000

set-option -g pane-border-status bottom
set-option -g pane-border-format ' C:#{pane_current_command} #($HOME/.tmux/bin/pane-border #{pane_current_path})'
set-option -g pane-border-style fg="colour238"
set-option -g pane-active-border-style fg="colour147"

set-option -g automatic-rename on
set-option -g automatic-rename-format '#{b:pane_current_path}'

set-option -g base-index 1

# vim: ft=config
