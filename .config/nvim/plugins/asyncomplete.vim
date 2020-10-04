if !IsPlugged('asyncomplete.vim')
  finish
endif

let g:asyncomplete_auto_popup = 0
let g:asyncomplete_auto_completeopt = 0
let g:asyncomplete_remove_duplicates = 1
let g:asyncomplete_smart_completion = 1

imap <silent> <C-l> <Plug>(asyncomplete_force_refresh)

inoremap <expr> <CR> pumvisible() ? asyncomplete#close_popup() : "\<CR>"
inoremap <expr> <C-y> pumvisible() ? asyncomplete#close_popup() : "\<C-y>"
inoremap <expr> <C-e> pumvisible() ? asyncomplete#cancel_popup() : "\<C-e>"
