#split-window -d

#resize-pane -t 0 -D 10

#split-window -d -t 1 -h

#setw synchronize-panes on

#send-keys -t 0 '_fd' C-m

send-keys -t 0 C-b d C-m

# vim: ft=config
