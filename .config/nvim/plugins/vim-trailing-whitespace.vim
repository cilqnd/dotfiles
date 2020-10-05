if !IsPlugged('vim-trailing-whitespace')
  finish
endif

let g:extra_whitespace_ignored_filetypes = ['ctrlsf', 'minimap', 'vim-plug', 'qf']

highlight ExtraWhitespace ctermbg=1 guibg=#BF616A
