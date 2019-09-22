# tig {{{
bind               '"\C-bt": "\edditig --all\C-m"'
bind -m emacs      '"\C-bt": "\C-be\C-bt\C-be"'
bind -m vi-command '"\C-bt": "i\C-bt\e"'
# }}}

# vim {{{
bind               '"\C-bv": "\eddivim\C-m"'
bind -m emacs      '"\C-bv": "\C-be\C-bv\C-be"'
bind -m vi-command '"\C-bv": "i\C-bv\e"'
# }}}

# ranger {{{
bind               '"\C-br": "\eddiranger\C-m"'
bind -m emacs      '"\C-br": "\C-be\C-br\C-be"'
bind -m vi-command '"\C-br": "i\C-br\e"'
# }}}

# nnn {{{
bind               '"\C-bn": "\eddinnn -d -H\C-m"'
bind -m emacs      '"\C-bn": "\C-be\C-bn\C-be"'
bind -m vi-command '"\C-bn": "i\C-bn\e"'
# }}}

# lazydocker {{{
bind               '"\C-bl": "\eddilazydocker\C-m"'
bind -m emacs      '"\C-bl": "\C-be\C-bl\C-be"'
bind -m vi-command '"\C-bl": "i\C-bl\e"'
# }}}

# source {{{
bind -x            '"\C-bs": "source $HOME/.bashrc"'
bind -m emacs      '"\C-bs": "\C-be\C-bs\C-be"'
bind -m vi-command '"\C-bs": "i\C-bs\e"'
# }}}

# fzf {{{
bind               '"\C-bf": "\eddi`_ff`\es\er\C-m"'
bind -m emacs      '"\C-bf": "\C-be\C-bf\C-be"'
bind -m vi-command '"\C-bf": "i\C-bf\e"'

bind               '"\C-bd": "\eddi`_fd`\es\er\C-m"'
bind -m emacs      '"\C-bd": "\C-be\C-bd\C-be"'
bind -m vi-command '"\C-bd": "i\C-bd\e"'

bind               '"\C-bg": "\eddi`_fg`\es\er\C-m"'
bind -m emacs      '"\C-bg": "\C-be\C-bg\C-be"'
bind -m vi-command '"\C-bg": "i\C-bg\e"'

bind               '"\C-bh": "\eddi`_fh`\es\er\C-m"'
bind -m emacs      '"\C-bh": "\C-be\C-bh\C-be"'
bind -m vi-command '"\C-bh": "i\C-bh\e"'

bind               '"\C-bc": "\eddi`_fc`\es\er\C-m"'
bind -m emacs      '"\C-bc": "\C-be\C-bc\C-be"'
bind -m vi-command '"\C-bc": "i\C-bc\e"'
# }}}

# emac-mode {{{
bind -m emacs      '"\C-be": vi-editing-mode'
bind -m vi-command '"\C-be": emacs-editing-mode'
bind -m vi-insert  '"\C-be": emacs-editing-mode'
bind -m vi-insert  '"jj": vi-movement-mode'
# }}}

# vi-command {{{
bind -m vi-command '"j": history-search-forward'
bind -m vi-command '"k": history-search-backward'
# }}}

# vi-insert {{{
#bind -m vi-insert '"\C-a": beginning-of-line'
#bind -m vi-insert '"\C-b": backward-char'
#bind -m vi-insert '"\C-d": delete-char'
#bind -m vi-insert '"\C-e": end-of-line'
#bind -m vi-insert '"\C-f": forward-char'
#bind -m vi-insert '"\C-k": kill-line'
#bind -m vi-insert '"\C-n": next-history'
#bind -m vi-insert '"\C-p": previous-history'
#bind -m vi-insert '"\C-s": history-search-forward'
#bind -m vi-insert '"\C-r": history-search-backward'
# }}}

bind '"\C-x\C-r": re-read-init-file'
bind '"\C-l": clear-screen'

bind '"\er": redraw-current-line'
bind '"\es": shell-expand-line'

# vim: foldmethod=marker
