if !IsPlugged('vim-trailing-whitespace')
  finish
endif

let g:extra_whitespace_ignored_filetypes = ['ctrlsf', 'qf']

highlight ExtraWhitespace ctermbg=1 guibg=#BF616A
