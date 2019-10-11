bind-key C-t send-prefix

bind-key r source-file ~/.tmux.conf \; display 'RELOADED'

bind-key c new-window -c $HOME
bind-key % split-window -h -c '#{pane_current_path}'
bind-key '"' split-window -v -c '#{pane_current_path}'

bind-key a setw synchronize-panes \; display 'synchronize-panes #{?pane_synchronized,on,off}'

bind-key m set -g mouse

bind-key -r p previous-window
bind-key -r n next-window
bind-key -r P swap-window -t -1
bind-key -r N swap-window -t +1

bind-key h select-pane -L
bind-key j select-pane -D
bind-key k select-pane -U
bind-key l select-pane -R

bind-key -T copy-mode-vi v send-keys -X begin-selection
bind-key -T copy-mode-vi V send-keys -X select-line
bind-key -T copy-mode-vi C-v send-keys -X rectangle-toggle
bind-key -T copy-mode-vi Enter send-keys -X copy-pipe-and-cancel 'pbcopy'
bind-key -T copy-mode-vi y send-keys -X copy-pipe-and-cancel 'pbcopy'

bind-key -r H resize-pane -L
bind-key -r J resize-pane -D
bind-key -r K resize-pane -U
bind-key -r L resize-pane -R

unbind-key C-b

# vim: ft=config
