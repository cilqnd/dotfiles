unbind-key C-b

set-option -g prefix C-t

bind-key r \
    source-file $XDG_CONFIG_HOME/tmux/tmux.conf \;\
    display-message 'source tmux config.'

bind-key -r a \
    set-window-option synchronize-panes \;\
    display-message 'synchronize-panes #{?pane_synchronized,on,off}'

bind-key -r m \
    set-option -g mouse \;\
    display-message 'mouse #{?mouse,on,off}'

bind-key -r c   new-window -c $HOME
bind-key -r %   split-window -h -c '#{pane_current_path}'
bind-key -r '"' split-window -v -c '#{pane_current_path}'

bind-key -r p previous-window
bind-key -r n next-window

bind-key -r P swap-window -t :- \; select-window -t :-
bind-key -r N swap-window -t :+ \; select-window -t :+

bind-key -r \{ swap-pane -U
bind-key -r \} swap-pane -D

bind-key -r C-h select-pane -L
bind-key -r C-j select-pane -D
bind-key -r C-k select-pane -U
bind-key -r C-l select-pane -R

bind-key -r > join-pane -t :+
bind-key -r < join-pane -t :-

bind-key ! break-pane
bind-key \; last-pane
bind-key l last-window
bind-key -r z resize-pane -Z
bind-key -r Space next-layout

bind-key h select-layout even-horizontal
bind-key v select-layout even-vertical
bind-key t select-layout tiled

bind-key -T copy-mode-vi v send-keys -X begin-selection
bind-key -T copy-mode-vi y send-keys -X copy-pipe-and-cancel 'pbcopy'

bind-key -r S set-option status
bind-key M display-message
bind-key C command-prompt -p 'save history to filename:' -I '$XDG_CONFIG_HOME/tmux/tmux.history' 'capture-pane -S -32768 ; save-buffer %1 ; delete-buffer'

# vim: set filetype=tmux :
