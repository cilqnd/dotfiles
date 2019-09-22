set -g prefix C-t

set -g visual-activity on
set -g bell-action any

set -g status on
set -g status-position bottom
set -g status-justify centre
set -g status-fg white
set -g status-bg default
set -g status-interval 1
set -g status-left '#(tmux show-option -g mouse | grep -q on && echo "MOUSE MODE")'
set -g status-right ''


set -g default-terminal xterm-256color
set -s escape-time 1
set -g set-titles on
set -g renumber-windows on
set -g display-panes-time 2000

set -g pane-border-status bottom
set -g pane-border-format '#[,,bold] C:#{pane_current_command} #(source $HOME/.bash_profile && tmux_pane_border #{pane_current_path})'
set -g pane-border-style fg="colour238"
set -g pane-active-border-style fg="colour147"

set -g automatic-rename on
set -g automatic-rename-format '#{b:pane_current_path}'

set -g base-index 1

# vim: ft=config
