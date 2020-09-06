set-option -g prefix C-t

set-option -g status-keys vi

set-option -g status on
set-option -g status-position bottom
set-option -g status-justify centre
set-option -g status-fg white
set-option -g status-bg default
set-option -g status-interval 1
set-option -g status-left '#{?client_prefix,CLIENT PREFIX,}'
set-option -g status-left-length 13
set-option -g status-right '#{?client_prefix,CLIENT PREFIX,}'
set-option -g status-right-length 13

set-option -g  default-terminal "xterm-256color"
set-option -ga terminal-overrides ",xterm-256color:Tc"

set-option -g set-titles on
set-option -g renumber-windows on

set-option -sg escape-time 0
set-option -g  display-panes-time 2000
set-option -g  display-time 1000
set-option -g  repeat-time 1000

# set-option -g window-style 'bg=colour236'
# set-option -g window-active-style 'bg=colour234'
set-option -g window-style 'fg=colour250'
set-option -g window-active-style 'fg=colour255'

set-option -g pane-border-status bottom
set-option -g pane-border-format " C:#{pane_current_command} P:#T #($XDG_CONFIG_HOME/tmux/bin/pane-border #{pane_current_path})"
set-option -g pane-border-style fg="colour238"
set-option -g pane-active-border-style fg="colour147"

set-option -g automatic-rename on
set-option -g automatic-rename-format '#{b:pane_current_path}'

set-option -g base-index 1

set-option -g history-limit 10000

set-option -g mouse on
set-option -g focus-events on

# vim: ft=config
