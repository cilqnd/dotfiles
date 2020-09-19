set-option -g prefix C-t

set-option -g status-keys vi

set-option -g status-position bottom
set-option -g status-justify left
set-option -g status-fg white
set-option -g status-bg default
set-option -g status-style none
set-option -g status-interval 1
set-option -g status-left '#[fg=#3B4252,bg=#A3BE8C]#{simple_git_status}'
set-option -g status-left-length 100
set-option -g status-right '#{prefix_highlight}'
set-option -g status-right-length 6

set-option -g  default-terminal 'xterm-256color'
set-option -ga terminal-overrides ',xterm-256color:Tc'

set-option -g renumber-windows on

set-option -sg escape-time 0

set-option -g window-style 'bg=colour236'
set-option -g window-active-style 'bg=colour234'
set-option -g window-style 'fg=colour250'
set-option -g window-active-style 'fg=colour255'

set-option -g pane-border-status bottom
set-option -g pane-border-format ''

set-option -g pane-border-style 'fg=black,bg=black'
set-option -g pane-active-border-style 'fg=brightblack,bg=black'

set-option -g message-style 'fg=cyan,bg=brightblack'
set-option -g message-command-style 'fg=cyan,bg=brightblack'

set-option -g display-panes-colour black
set-option -g display-panes-active-colour brightblack

set-option -g automatic-rename on
set-option -g automatic-rename-format '#{b:pane_current_path}'

set-option -g base-index 1

set-option -g history-limit 10000

set-option -g mouse on
set-option -g focus-events on

# vim: set filetype=tmux :
