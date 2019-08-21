bind '"\C-x\C-r": re-read-init-file'
bind '"\C-l": clear-screen'
bind '"\C-br": redraw-current-line'

bind -x '"\C-b\C-x": "tmux"'
bind -x '"\C-b\C-x\C-t": "tmux new-session \; source-file ~/.tmux-new-session"'

bind -x '"\C-b\C-t": "tig --all"'
bind -x '"\C-b\C-v": "vim"'

bind -x '"\C-bs": "source $HOME/.bashrc"'
