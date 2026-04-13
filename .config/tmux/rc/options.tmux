set-option -g  automatic-rename on
set-option -g  automatic-rename-format '#{b:pane_current_path}'
set-option -g  base-index 1
set-option -g  display-time 3000
set-option -gs escape-time 0
set-option -g  focus-events on
set-option -g  history-limit 10000
set-option -g  message-command-style 'fg=#81A1C1'
set-option -g  message-style 'fg=#81A1C1'
set-option -g  mouse on
set-option -g  pane-active-border-style 'fg=#434c5e'
set-option -g  pane-border-format ''
set-option -g  pane-border-status off
set-option -g  pane-border-style 'fg=#2e3440'
set-option -g  popup-border-lines rounded
set-option -g  popup-border-style 'fg=#2e3440'
set-option -g  prefix C-Space
set-option -g  renumber-windows on
set-option -g  set-clipboard external
set-option -g  status off
set-option -g  status-bg default
set-option -g  status-fg white
set-option -g  status-interval 1
set-option -g  status-justify left
set-option -g  status-keys vi
# 左側に prefix 入力中か表示
# set-option -g  status-left '#{prefix_highlight} #[fg=#eceff4]Session:#S '
set-option -g  status-left '#[fg=#eceff4]Session:#S '
# set-option -g  status-left '#{prefix_highlight}'
# 制限無し？ Session 名を全て表示できるようになる
set-option -g  status-left-length 0
# 右端に Git 情報を表示
# set-option -g  status-right '#(gitmux -cfg $XDG_CONFIG_HOME/tmux/plugins/gitmux.conf "#{pane_current_path}")'
set-option -g  status-right ''
set-option -g  status-right-length 0
set-option -g  status-style none
set-option -g  status-position bottom

# set-option -g  default-terminal 'tmux-256color'
# set-option -ga terminal-overrides ',xterm-256color:Tc'

# set-option -g default-terminal 'tmux-256color'
# set-option -ga terminal-overrides ",$TERM:Tc"
set-option -g default-terminal "screen-256color"
# set-option -ga terminal-overrides ",$TERM:Tc"
set-option -ga terminal-overrides ",xterm-256color:RGB"

# vim: set filetype=tmux :
