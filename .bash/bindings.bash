bind -x '"\C-b\C-x": "tmux"'
bind -m vi-command '"\C-b\C-x": "i\C-b\C-x"'

bind -x '"\C-bg": "tmux new-session \; source-file $TMUX_CONF/session.tmux"'

bind -x '"\C-b\C-t": "tig --all"'
bind -m vi-command '"\C-b\C-t": "i\C-b\C-t"'

bind -x '"\C-b\C-v": "vim"'
bind -m vi-command '"\C-b\C-v": "i\C-b\C-v"'

bind -x '"\C-bs": "source $HOME/.bashrc"'
bind -m vi-command '"\C-bs": "i\C-bs\e"'

bind -x '"\C-b\C-ff": fzffile'
bind -m vi-command '"\C-b\C-f": "i\C-b\C-ff"'

bind -x '"\C-b\C-fd": fzfdir'
bind -m vi-command '"\C-b\C-d": "i\eddi\C-b\C-dfd"'

bind -x '"\C-b\C-fg": fzfgrep'
bind -m vi-command '"\C-b\C-fg": "i\C-b\C-fg"'

bind '"\C-b\C-fh": "i\eddi`fzfhistory`\es\er\eh\e$a\C-m"'

bind '"\C-x\C-r": re-read-init-file'
bind '"\C-l": clear-screen'

bind '"\er": redraw-current-line'
bind '"\es": shell-expand-line'
bind '"\eh": history-expand-line'

bind -m emacs '"\ea": vi-editing-mode'
bind -m vi-command '"\ea": emacs-editing-mode'
bind -m vi-insert '"\ea": emacs-editing-mode'
bind -m vi-insert '"jj": vi-movement-mode'

bind -m vi-command '"j": history-search-forward'
bind -m vi-command '"k": history-search-backward'

bind -m vi-insert '"\C-a": beginning-of-line'
bind -m vi-insert '"\C-b": backward-char'
bind -m vi-insert '"\C-d": delete-char'
bind -m vi-insert '"\C-e": end-of-line'
bind -m vi-insert '"\C-f": forward-char'
bind -m vi-insert '"\C-k": kill-line'
bind -m vi-insert '"\C-n": next-history'
bind -m vi-insert '"\C-p": previous-history'
bind -m vi-insert '"\C-s": history-search-forward'
bind -m vi-insert '"\C-r": history-search-backward'
