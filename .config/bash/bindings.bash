# login時に` line editing not enabled`が出るための対策
[ ! is_interactive_shell ] && return

bind '"\C-i": menu-complete'
bind '"\e[Z": menu-complete-backward'
bind '"\C-x\C-r": re-read-init-file'
bind '"\C-l": clear-screen'
bind '"\er": redraw-current-line'
bind '"\es": shell-expand-line'
bind '"\e^": magic-space'

# bash
bind -m emacs-standard '"\C-be": vi-editing-mode'
bind -m vi-command '"\C-be": emacs-editing-mode'
bind -m vi-insert '"jj": vi-movement-mode'
bind -m vi-insert '"\C-be": emacs-editing-mode'
bind -m vi-insert '"\C-n": next-history'
bind -m vi-insert '"\C-p": previous-history'

bind -m vi-command '"j": history-search-forward'
bind -m vi-command '"k": history-search-backward'

bind -m emacs-standard '"\C-bs": "\C-z\C-b\C-s\C-z"'
bind -m vi-command '"\C-bs": "\C-z\C-b\C-s\C-z"'
bind -m vi-insert -x '"\C-bs": "source $HOME/.bashrc"'

# fzf
bind -m emacs-standard -x '"\C-bf": ff'
bind -m vi-command -x '"\C-bf": ff'
bind -m vi-insert -x '"\C-bf": ff'

bind -m emacs-standard -x '"\C-bh": __fzf_history__'
bind -m vi-command -x '"\C-bh": __fzf_history__'
bind -m vi-insert -x '"\C-bh": __fzf_history__'

bind -m emacs-standard '"\C-bd": " \C-b\C-k \C-u`__fzf_cd__`\e\C-e\er\C-m\C-y\C-h\e \C-y\ey\C-x\C-x\C-d"'
bind -m vi-command '"\C-bd": "\C-z\C-bd\C-z"'
bind -m vi-insert '"\C-bd": "\C-z\C-bd\C-z"'

bind -m emacs-standard -x '"\C-bc": fcd'
bind -m vi-command -x '"\C-bc": fcd'
bind -m vi-insert -x '"\C-bc": fcd'

bind -m emacs-standard -x '"\C-bk": fkill'
bind -m vi-command -x '"\C-bk": fkill'
bind -m vi-insert -x '"\C-bk": fkill'

bind -m emacs-standard -x '"\C-bg": fgrep'
bind -m vi-command -x '"\C-bg": fgrep'
bind -m vi-insert -x '"\C-bg": fgrep'

# `-bash: bash_execute_unix_command: cannot find keymap for command`エラーが出る。
# bind -m emacs-standard -x '"\C-bb": fb'
# bind -m vi-command -x '"\C-bb": fb'
# bind -m vi-insert -x '"\C-bb": fb'

# ranger
bind -m emacs-standard -x '"\C-br": ranger'
bind -m vi-command -x '"\C-br": ranger'
bind -m vi-insert -x '"\C-br": ranger'

# tig
bind -m emacs-standard -x '"\C-bt": tig'
bind -m vi-command -x '"\C-bt": tig'
bind -m vi-insert -x '"\C-bt": tig'

# editor
bind -m emacs-standard -x '"\C-bv": $EDITOR'
bind -m vi-command -x '"\C-bv": $EDITOR'
bind -m vi-insert -x '"\C-bv": $EDITOR'

# shell
bind -m emacs-standard -x '"\C-bi": $SHELL'
bind -m vi-command -x '"\C-bi": $SHELL'
bind -m vi-insert -x '"\C-bi": $SHELL'
