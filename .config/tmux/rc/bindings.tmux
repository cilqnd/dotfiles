unbind-key C-b

bind-key r source-file $XDG_CONFIG_HOME/tmux/tmux.conf

bind-key a set-window-option synchronize-panes

bind-key c   new-window -c $HOME
bind-key %   split-window -h -c '#{pane_current_path}'
bind-key '"' split-window -v -c '#{pane_current_path}'

bind-key P swap-window -t :- \; select-window -t :-
bind-key N swap-window -t :+ \; select-window -t :+

bind-key > join-pane -t :+
bind-key < join-pane -t :-

bind-key h select-layout even-horizontal
bind-key v select-layout even-vertical
bind-key t select-layout tiled

bind-key -T copy-mode-vi v send-keys -X begin-selection
bind-key -T copy-mode-vi y send-keys -X copy-pipe-and-cancel 'pbcopy'

bind-key C command-prompt -p 'save history to filename:' -I '$XDG_DATA_HOME/tmux/tmux.history' 'capture-pane -S -32768 ; save-buffer %1 ; delete-buffer'

bind-key C-t run-shell "$XDG_CONFIG_HOME/tmux/bin/tmux-popup"

# is_vim="ps -o state= -o comm= -t '#{pane_tty}' | grep -iqE '^[^TXZ ]+ +(\\S+\\/)?g?(view|n?vim?x?)(diff)?$'"
#
# bind-key -n C-w if-shell "$is_vim" "send-keys C-w" "switch-client -T NAVIGATOR"
#
# bind-key -T NAVIGATOR -n 'C-h' if-shell "$is_vim" 'send-keys C-h' { if -F '#{pane_at_left}' '' 'select-pane -L' }
# bind-key -T NAVIGATOR -n 'C-j' if-shell "$is_vim" 'send-keys C-j' { if -F '#{pane_at_bottom}' '' 'select-pane -D' }
# bind-key -T NAVIGATOR -n 'C-k' if-shell "$is_vim" 'send-keys C-k' { if -F '#{pane_at_top}' '' 'select-pane -U' }
# bind-key -T NAVIGATOR -n 'C-l' if-shell "$is_vim" 'send-keys C-l' { if -F '#{pane_at_right}' '' 'select-pane -R' }
#
# bind-key -T copy-mode-vi 'C-h' if -F '#{pane_at_left}' '' 'select-pane -L'
# bind-key -T copy-mode-vi 'C-j' if -F '#{pane_at_bottom}' '' 'select-pane -D'
# bind-key -T copy-mode-vi 'C-k' if -F '#{pane_at_top}' '' 'select-pane -U'
# bind-key -T copy-mode-vi 'C-l' if -F '#{pane_at_right}' '' 'select-pane -R'

is_vim="ps -o state= -o comm= -t '#{pane_tty}' | grep -iqE 'S\\+\\s*?g?(view|n?vim?x?)(diff)?$'"

bind-key -n C-w if-shell "$is_vim" "send-keys C-w" "switch-client -T NAVIGATOR"

bind-key -T NAVIGATOR C-w send-keys C-w

bind-key -T NAVIGATOR C-h select-pane -L
bind-key -T NAVIGATOR C-j select-pane -D
bind-key -T NAVIGATOR C-k select-pane -U
bind-key -T NAVIGATOR C-l select-pane -R
bind-key -T NAVIGATOR C-p select-pane -l

bind-key -T NAVIGATOR h select-pane -L
bind-key -T NAVIGATOR j select-pane -D
bind-key -T NAVIGATOR k select-pane -U
bind-key -T NAVIGATOR l select-pane -R
bind-key -T NAVIGATOR p select-pane -l

bind-key -n M-w if-shell "$is_vim" "send-keys M-w" "switch-client -T Resizer"

bind-key -r -T Resizer h resize-pane -L
bind-key -r -T Resizer j resize-pane -D
bind-key -r -T Resizer k resize-pane -U
bind-key -r -T Resizer l resize-pane -R

# vim: set filetype=tmux :
