if !IsPlugged('tmux-complete.vim')
  finish
endif

let g:tmuxcomplete#asyncomplete_source_options = {
  \ 'name':      'tmux',
  \ 'whitelist': ['*'],
  \ 'config': {
  \   'splitmode':      'words',
  \   'filter_prefix':   1,
  \   'show_incomplete': 1,
  \   'sort_candidates': 0,
  \   'scrollback':      0,
  \   'truncate':        0
  \   }
  \ }
