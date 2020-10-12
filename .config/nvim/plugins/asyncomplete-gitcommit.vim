if !IsPlugged('asyncomplete-gitcommit.vim')
  finish
endif

autocmd User asyncomplete_setup call asyncomplete#register_source({
  \ 'name': 'gitcommit',
  \ 'whitelist': ['gitcommit'],
  \ 'priority': 10,
  \ 'completor': function('asyncomplete#sources#gitcommit#completor')
  \ })
