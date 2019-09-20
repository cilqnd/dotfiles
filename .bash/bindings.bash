bind '"\C-bt": "tig --all\C-m"'
bind -m vi-command '"\C-bt": "i\C-bt\e"'

bind '"\C-bv": "vim\C-m"'
bind -m vi-command '"\C-bv": "i\C-bv\e"'

# -xでbindしないのは、rangerからshellに入った時、promptがおかしくなるため。
bind '"\C-br": "ranger\C-m"'
bind -m vi-command '"\C-br": "i\C-br\e"'

# -xでbindしないのは、nnnからshellに入った時、promptがおかしくなるため。
bind '"\C-bn": "nnn -d -H\C-m"'
bind -m vi-command '"\C-bn": "i\C-bn\e"'

bind '"\C-bl": "lazydocker\C-m"'
bind -m vi-command '"\C-bl": "i\C-bl\e"'

bind -x '"\C-bs": "source $HOME/.bashrc"'
bind -m vi-command '"\C-bs": "i\C-bs\e"'

bind '"\C-bf": "\eddi`_ff`\es\er"'
bind -m vi-command '"\C-bf": "i\C-bf\e"'

bind '"\C-bd": "\eddi`_fd`\es\er"'
bind -m vi-command '"\C-bd": "i\C-bd\e"'

bind '"\C-bg": "\eddi`_fg`\es\er"'
bind -m vi-command '"\C-bg": "i\C-bg\e"'

bind '"\C-bh": "\eddi`_fh`\es\er"'
bind -m vi-command '"\C-bh": "i\C-bh\e"'

bind '"\C-bc": "\eddi`_fc`\es\er"'
bind -m vi-command '"\C-bc": "i\C-bc\e"'

bind '"\C-x\C-r": re-read-init-file'
bind '"\C-l": clear-screen'

bind '"\er": redraw-current-line'
bind '"\es": shell-expand-line'
bind '"\eh": history-expand-line'

#bind -m emacs '"\ea": vi-editing-mode'
#bind -m vi-command '"\ea": emacs-editing-mode'
#bind -m vi-insert '"\ea": emacs-editing-mode'
bind -m emacs '"\C-be": vi-editing-mode'
bind -m vi-command '"\C-be": emacs-editing-mode'
bind -m vi-insert '"\C-be": emacs-editing-mode'
bind -m vi-insert '"jj": vi-movement-mode'

bind -m vi-command '"j": history-search-forward'
bind -m vi-command '"k": history-search-backward'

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
