unbind-key C-b

bind-key r source-file $XDG_CONFIG_HOME/tmux/tmux.conf \; display-message "Reload Config"

bind-key a set-window-option synchronize-panes

bind-key i display-message "Session: #S | Window: #W"

bind-key c   new-window -c $HOME
bind-key %   split-window -h -c '#{pane_current_path}'
bind-key '"' split-window -v -c '#{pane_current_path}'
bind-key ! break-pane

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

# bind C-p popup -xC -yC -w80% -h80% -E -d "#{pane_current_path}" '\
#   if [ popup = $(tmux display -p -F "#{session_name}") ]; then \
#     tmux detach-client ; \
#   else \
#     tmux attach -c $(tmux display -p -F "#{pane_current_path}") -t popup || tmux new -s popup ; \
#   fi \
# '

# tmux と nvim の連携
is_vim="ps -o state= -o comm= -t '#{pane_tty}' | grep -iqE '^[^TXZ ]+ +(\\S+\\/)?g?(view|n?vim?x?)(diff)?$'"

bind-key -n C-w if-shell "$is_vim" "send-keys C-w" "switch-client -T NAVIGATOR"
bind-key -T copy-mode-vi C-w "switch-client -T NAVIGATOR"

bind-key -T NAVIGATOR C-w send-keys C-w

bind-key -T NAVIGATOR h if -F '#{pane_at_left}' '' 'select-pane -L'
bind-key -T NAVIGATOR j if -F '#{pane_at_bottom}' '' 'select-pane -D'
bind-key -T NAVIGATOR k if -F '#{pane_at_top}' '' 'select-pane -U'
bind-key -T NAVIGATOR l if -F '#{pane_at_right}' '' 'select-pane -R'

bind-key -n M-w if-shell "$is_vim" "send-keys M-w" "switch-client -T Resizer"
bind-key -T copy-mode-vi M-w "switch-client -T Resizer"

bind-key -r -T Resizer h resize-pane -L 1
bind-key -r -T Resizer j resize-pane -D 1
bind-key -r -T Resizer k resize-pane -U 1
bind-key -r -T Resizer l resize-pane -R 1

# vim: set filetype=tmux :
