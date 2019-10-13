unbind-key C-b

bind-key C-t send-prefix

unbind r
bind-key r \
    source-file ~/.tmux.conf \;\
    display-message 'source tmux config files.'

bind-key a \
    set-window-option synchronize-panes \;\
    display-message 'synchronize-panes #{?pane_synchronized,on,off}'

bind-key m \
    set-option -g mouse \;\
    display-message 'mouse #{?mouse,on,off}'

bind-key -r c   new-window -c $HOME
bind-key -r %   split-window -h -c '#{pane_current_path}'
bind-key -r '"' split-window -v -c '#{pane_current_path}'

bind-key -r p previous-window
bind-key -r n next-window

bind-key -r P swap-window -t -1
bind-key -r N swap-window -t +1

bind-key -r { swap-pane -U
bind-key -r } swap-pane -D

bind-key -r Space next-layout

bind-key -r C-h select-pane -L
bind-key -r C-j select-pane -D
bind-key -r C-k select-pane -U
bind-key -r C-l select-pane -R

bind-key -r H resize-pane -L
bind-key -r J resize-pane -D
bind-key -r K resize-pane -U
bind-key -r L resize-pane -R

bind-key -r > join-pane -t :+
bind-key -r < join-pane -t :-


bind-key -T copy-mode-vi v send-keys -X begin-selection
bind-key -T copy-mode-vi y send-keys -X copy-selection
#bind-key -T copy-mode-vi y send-keys -X copy-pipe-and-cancel 'pbcopy'

bind-key -r C-s set-option status

bind-key C command-prompt -p 'save history to filename:' -I '~/.tmux/tmux.history' 'capture-pane -S -32768 ; save-buffer %1 ; delete-buffer'

bind-key ! break-pane
bind-key -r \; last-pane
bind-key z resize-pane -Z

# vim: ft=config
