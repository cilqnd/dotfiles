if !IsPlugged('asyncomplete-emoji.vim')
  finish
endif

autocmd User asyncomplete_setup call asyncomplete#register_source(asyncomplete#sources#emoji#get_source_options({
  \ 'name': 'emoji',
  \ 'whitelist': ['markdown'],
  \ 'priority': 10,
  \ 'completor': function('asyncomplete#sources#emoji#completor'),
  \ }))
