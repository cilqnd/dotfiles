bind -x '"\C-bt": "tmux new-session \; source-file $TMUX_CONF/session.tmux"'
bind -m vi-command '"\C-bt": "i\C-bt\e"'

bind -x '"\C-bg": "tig --all"'
bind -m vi-command '"\C-bg": "i\C-bg\e"'

bind -x '"\C-bv": "vim"'
bind -m vi-command '"\C-bv": "i\C-bv\e"'

bind -x '"\C-bs": "source $HOME/.bashrc"'
bind -m vi-command '"\C-bs": "i\C-bs\e"'

bind -x '"\C-bff": _ff'
bind -m vi-command '"\C-bff": "i\C-bff\e"'

bind -x '"\C-bfd": _fd'
bind -m vi-command '"\C-bfd": "i\eddi\C-bfd\e"'

bind -x '"\C-bfg": _fg'
bind -m vi-command '"\C-bfg": "i\C-bfg\e"'

bind -x '"\C-bfh": _fh'
bind -m vi-command '"\C-bfh": "i\C-bfh\e"'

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
