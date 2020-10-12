if !IsPlugged('asyncomplete-skk.vim')
  finish
endif

imap <C-\> <Plug>(asyncomplete-skk-toggle)
