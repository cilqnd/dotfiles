if !IsPlugged('asyncomplete.vim')
  finish
endif

let g:asyncomplete_auto_completeopt = 0
let g:asyncomplete_auto_popup = 0
let g:asyncomplete_remove_duplicates = 1
let g:asyncomplete_smart_completion = 1
" let g:eskk#tab_select_completion = 1
" let g:eskk#revert_henkan_style = 1
" let g:eskk#keep_state = 1
" let g:eskk#keep_state_beyond_buffer = 1
let g:eskk#delete_implies_kakutei = 1

imap <silent> <C-l> <Plug>(asyncomplete_force_refresh)

inoremap <expr> <CR> pumvisible() ? asyncomplete#close_popup() : "\<CR>"
inoremap <expr> <C-y> pumvisible() ? asyncomplete#close_popup() : "\<C-y>"
inoremap <expr> <C-e> pumvisible() ? asyncomplete#cancel_popup() : "\<C-e>"
