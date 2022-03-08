set-option -g  default-terminal 'tmux-256color'
set-option -g  automatic-rename on
set-option -g  automatic-rename-format '#{b:pane_current_path}'
set-option -g  base-index 1
set-option -gs escape-time 0
set-option -g  focus-events on
set-option -g  history-limit 10000
set-option -g  message-command-style 'fg=cyan'
set-option -g  message-style 'fg=cyan'
set-option -g  mouse on
set-option -g  pane-active-border-style 'fg=brightblack'
set-option -g  pane-border-format ''
set-option -g  pane-border-status bottom
set-option -g  pane-border-style 'fg=black'
set-option -g  popup-border-lines rounded
set-option -g  prefix C-Space
set-option -g  renumber-windows on
set-option -g  status-bg default
set-option -g  status-fg white
set-option -g  status-interval 1
set-option -g  status-justify left
set-option -g  status-keys vi
set-option -g  status-left ''
set-option -g  status-left-length 0
set-option -g  status-position bottom
# set-option -g  status-right '#{prefix_highlight}#[fg=#3B4252,bg=#81A1C1]#(gitmux -cfg $XDG_CONFIG_HOME/tmux/plugins/gitmux.yaml "#{pane_current_path}")#[fg=#81A1C1,bg=#3B4252] #{network_bandwidth} #[bg=default] #{sysstat_cpu} #{sysstat_mem} #{sysstat_swap} '
set-option -g  status-right '#{prefix_highlight}#[fg=#3B4252,bg=#81A1C1]#(gitmux -cfg $XDG_CONFIG_HOME/tmux/plugins/gitmux.yaml "#{pane_current_path}")#[fg=#81A1C1,bg=#3B4252]'
set-option -g  status-right-length 200
set-option -g  status-style none
# set-option -ga terminal-overrides ',*256col*:Tc'
set-option -ga terminal-overrides ",xterm-256color:RGB"
set-option -ga terminal-overrides ',*:Ss=\E[%p1%d q:Se=\E[2 q'

# vim: set filetype=tmux :
