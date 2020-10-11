
if !IsPlugged('asyncomplete-skk.vim')
  finish
endif

imap <c-\> <plug>(asyncomplete-skk-toggle)
