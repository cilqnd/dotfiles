bind '"\C-i": menu-complete'
bind '"\e[Z": menu-complete-backward'
bind '"\C-x\C-r": re-read-init-file'
bind '"\C-l": clear-screen'
bind '"\er": redraw-current-line'
bind '"\es": shell-expand-line'
bind '"\e^": magic-space'

bind -m vi-insert  '"jj": vi-movement-mode'
bind -m vi-insert  '"\C-be": emacs-editing-mode'
bind -m vi-command '"\C-be": emacs-editing-mode'
bind -m emacs      '"\C-be": vi-editing-mode'

bind -m vi-insert '"\C-n": next-history'
bind -m vi-insert '"\C-p": previous-history'

bind -m vi-command '"j": history-search-forward'
bind -m vi-command '"k": history-search-backward'

bind -m vi-insert  '"\C-bf": "\eddi`_ff`\es\er"'
bind -m vi-command '"\C-bf": "i\C-bf\e"'
bind -m emacs      '"\C-bf": "\C-be\C-bf\C-be"'

bind -m vi-insert  '"\C-bd": "\eddi`_fd`\es\er"'
bind -m vi-command '"\C-bd": "i\C-bd\e"'
bind -m emacs      '"\C-bd": "\C-be\C-bd\C-be"'

bind -m vi-insert  '"\C-bF": "\eddi`_ffa`\es\er"'
bind -m vi-command '"\C-bF": "i\C-bF\e"'
bind -m emacs      '"\C-bF": "\C-be\C-bF\C-be"'

bind -m vi-insert  '"\C-bD": "\eddi`_fda`\es\er"'
bind -m vi-command '"\C-bD": "i\C-bD\e"'
bind -m emacs      '"\C-bD": "\C-be\C-bD\C-be"'

bind -m vi-insert  '"\C-bg": "\eddi`_fg`\es\er"'
bind -m vi-command '"\C-bg": "i\C-bg\e"'
bind -m emacs      '"\C-bg": "\C-be\C-bg\C-be"'

bind -m vi-insert  '"\C-bG": "\eddi`_fga`\es\er"'
bind -m vi-command '"\C-bG": "i\C-bG\e"'
bind -m emacs      '"\C-bG": "\C-be\C-bG\C-be"'

bind -m vi-insert  '"\C-bh": "\eddi`_fh`\es\er"'
bind -m vi-command '"\C-bh": "i\C-bh\e"'
bind -m emacs      '"\C-bh": "\C-be\C-bh\C-be"'

bind -m vi-insert  '"\C-bc": "\eddi`_fc`\es\er"'
bind -m vi-command '"\C-bc": "i\C-bc\e"'
bind -m emacs      '"\C-bc": "\C-be\C-bc\C-be"'

bind -m vi-insert -x '"\C-bs": "source $HOME/.bashrc"'
bind -m vi-command   '"\C-bs": "i\C-bs\e"'
bind -m emacs        '"\C-bs": "\C-be\C-bs\C-be"'
