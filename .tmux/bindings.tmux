bind C-t send-prefix

bind r source-file ~/.tmux.conf \; display 'RELOADED'

#bind c new-window -c '#{pane_current_path}'
bind c new-window
bind % split-window -h -c '#{pane_current_path}'
bind '"' split-window -c '#{pane_current_path}'

bind a setw synchronize-panes \; display 'synchronize-panes #{?pane_synchronized,on,off}'

bind m set -g mouse

bind C-q confirm-before kill-session
bind C-n new-window \; source $TMUX_CONF/session.tmux

bind h select-pane -L
bind j select-pane -D
bind k select-pane -U
bind l select-pane -R

bind -T copy-mode-vi v send-keys -X begin-selection
bind -T copy-mode-vi V send-keys -X select-line
bind -T copy-mode-vi C-v send-keys -X rectangle-toggle
bind -T copy-mode-vi Enter send-keys -X copy-pipe-and-cancel 'pbcopy'
bind -T copy-mode-vi y send-keys -X copy-pipe-and-cancel 'pbcopy'

bind -r H resize-pane -L
bind -r J resize-pane -D
bind -r K resize-pane -U
bind -r L resize-pane -R

unbind C-b

# vim: ft=config
