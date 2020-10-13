if !IsPlugged('asyncomplete-skk.vim')
  finish
endif

imap <C-j> <Plug>(asyncomplete-skk-toggle)
