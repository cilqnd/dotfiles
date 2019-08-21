bind -x '"\C-b\C-x": "tmux"'
bind -x '"\C-b\C-x\C-t": "tmux new-session \; source-file ~/.tmux-new-session"'

bind -x '"\C-b\C-t": "tig --all"'
bind -x '"\C-b\C-v": "vim"'

bind -x '"\C-bs": "source $HOME/.bashrc"'

bind -x '"\C-b\C-f": fzffile'
bind -x '"\C-b\C-d": fzfdir'

bind -m vi-command '"\C-b\C-f": "i\C-b\C-f"'
bind -m vi-command '"\C-b\C-d": "i\eddi\C-b\C-d"'
bind -m vi-command '"\C-b\C-x": "i\C-b\C-x"'
bind -m vi-command '"\C-b\C-t": "i\C-b\C-t"'
bind -m vi-command '"\C-b\C-v": "i\C-b\C-v"'

bind '"\C-x\C-r": re-read-init-file'
bind '"\C-l": clear-screen'

bind '"\er": redraw-current-line'
bind '"\e^": magic-space'
bind '"\es": shell-expand-line'
bind '"\eh": history-expand-line'

bind '"\C-b\C-h": "i\eddi`fzfhistory`\es\er\eh\e$a\C-m"'
