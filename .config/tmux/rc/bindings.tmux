unbind-key C-b

set-option -g prefix C-t

bind-key r source-file $XDG_CONFIG_HOME/tmux/tmux.conf

bind-key a set-window-option synchronize-panes

bind-key m \
  set-option -g mouse \;\
  display-message 'mouse #{?mouse,on,off}'

bind-key c   new-window -c $HOME
bind-key %   split-window -h -c '#{pane_current_path}'
bind-key '"' split-window -v -c '#{pane_current_path}'

bind-key P swap-window -t :- \; select-window -t :-
bind-key N swap-window -t :+ \; select-window -t :+

bind-key -r C-h select-pane -L
bind-key -r C-j select-pane -D
bind-key -r C-k select-pane -U
bind-key -r C-l select-pane -R

bind-key > join-pane -t :+
bind-key < join-pane -t :-

bind-key h select-layout even-horizontal
bind-key v select-layout even-vertical
bind-key t select-layout tiled

bind-key -T copy-mode-vi v send-keys -X begin-selection
bind-key -T copy-mode-vi y send-keys -X copy-pipe-and-cancel 'pbcopy'

bind-key S set-option status
bind-key M display-message
bind-key C command-prompt -p 'save history to filename:' -I '$XDG_CONFIG_HOME/tmux/tmux.history' 'capture-pane -S -32768 ; save-buffer %1 ; delete-buffer'

# vim: set filetype=tmux :
