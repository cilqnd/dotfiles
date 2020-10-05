is_vim="ps -o state= -o comm= -t '#{pane_tty}' \
    | grep -iqE '^[^TXZ ]+ +(\\S+\\/)?g?(view|n?vim?x?)(diff)?$'"

bind-key -n C-w if-shell "$is_vim" "send-keys C-w" "switch-client -T NAVIGATOR"

bind-key -T NAVIGATOR C-h select-pane -L
bind-key -T NAVIGATOR C-j select-pane -D
bind-key -T NAVIGATOR C-k select-pane -U
bind-key -T NAVIGATOR C-l select-pane -R

bind-key -T NAVIGATOR h select-pane -L
bind-key -T NAVIGATOR j select-pane -D
bind-key -T NAVIGATOR k select-pane -U
bind-key -T NAVIGATOR l select-pane -R

# vim: set filetype=tmux :
