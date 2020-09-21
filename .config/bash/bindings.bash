# login時に` line editing not enabled`が出るための対策
if is_interactive_shell; then
  bind '"\C-i": menu-complete'
  bind '"\e[Z": menu-complete-backward'
  bind '"\C-x\C-r": re-read-init-file'
  bind '"\C-l": clear-screen'
  bind '"\er": redraw-current-line'
  bind '"\es": shell-expand-line'
  bind '"\e^": magic-space'

  # bash
  bind -m emacs-standard '"\C-b\C-e": vi-editing-mode'
  bind -m vi-command '"\C-b\C-e": emacs-editing-mode'
  bind -m vi-insert '"jj": vi-movement-mode'
  bind -m vi-insert '"\C-b\C-e": emacs-editing-mode'

  bind -m vi-insert '"\C-n": next-history'
  bind -m vi-insert '"\C-p": previous-history'

  bind -m vi-command '"j": history-search-forward'
  bind -m vi-command '"k": history-search-backward'

  bind -m emacs-standard '"\C-b\C-s": "\C-z\C-b\C-s\C-z"'
  bind -m vi-command '"\C-b\C-s": "\C-z\C-b\C-s\C-z"'
  bind -m vi-insert -x '"\C-b\C-s": "source $HOME/.bashrc"'

  # fzf
  # original: CTRL-T - Paste the selected file path into the command line
  bind -m emacs-standard -x '"\C-f\C-f": fzf-file-widget'
  bind -m vi-command -x '"\C-f\C-f": fzf-file-widget'
  bind -m vi-insert -x '"\C-f\C-f": fzf-file-widget'

  # original: CTRL-R - Paste the selected command from history into the command line
  bind -m emacs-standard -x '"\C-f\C-h": __fzf_history__'
  bind -m vi-command -x '"\C-f\C-h": __fzf_history__'
  bind -m vi-insert -x '"\C-f\C-h": __fzf_history__'

  # original: ALT-C - cd into the selected directory
  bind -m emacs-standard '"\C-f\C-d": " \C-b\C-k \C-u`__fzf_cd__`\e\C-e\er\C-m\C-y\C-h\e \C-y\ey\C-x\C-x\C-d"'
  bind -m vi-command '"\C-f\C-d": "\C-z\C-f\C-d\C-z"'
  bind -m vi-insert '"\C-f\C-d": "\C-z\C-f\C-d\C-z"'
fi
