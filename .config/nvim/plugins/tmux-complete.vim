if !IsPlugged('tmux-complete.vim')
  finish
endif

let g:tmuxcomplete#asyncomplete_source_options = {
  \ 'name':      'tmux',
  \ 'whitelist': ['*'],
  \ 'priority': 10,
  \ 'config': {
  \   'splitmode':      'words',
  \   'filter_prefix':   1,
  \   'show_incomplete': 1,
  \   'sort_candidates': 0,
  \   'scrollback':      1,
  \   'truncate':        0
  \   }
  \ }
