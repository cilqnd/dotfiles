unbind-key C-b

bind-key C-t send-prefix

bind-key r \
    source-file ~/.tmux.conf \;\
    display-message 'source tmux config.'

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

bind-key -r P swap-window -t :-
bind-key -r N swap-window -t :+

bind-key -r { swap-pane -U
bind-key -r } swap-pane -D

bind-key h select-pane -L
bind-key j select-pane -D
bind-key k select-pane -U
bind-key l select-pane -R

bind-key -r H select-pane -L
bind-key -r J select-pane -D
bind-key -r K select-pane -U
bind-key -r L select-pane -R

bind-key -r Up    resize-pane -U
bind-key -r Down  resize-pane -D
bind-key -r Left  resize-pane -L
bind-key -r Right resize-pane -R

bind-key -r > join-pane -t :+
bind-key -r < join-pane -t :-

bind-key ! break-pane
bind-key \; last-pane
bind-key z resize-pane -Z
bind-key -r Space next-layout

bind-key -T copy-mode-vi v send-keys -X begin-selection
bind-key -T copy-mode-vi y send-keys -X copy-selection

bind-key S set-option status
bind-key M display-message
bind-key C command-prompt -p 'save history to filename:' -I '~/.tmux/tmux.history' 'capture-pane -S -32768 ; save-buffer %1 ; delete-buffer'

# vim: ft=config
