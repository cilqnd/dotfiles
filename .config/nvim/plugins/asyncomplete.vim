autocmd! CompleteDone * if !pumvisible() | pclose | endif

inoremap <expr> <CR> pumvisible() ? asyncomplete#close_popup() : "\<CR>"
inoremap <expr> <C-y> pumvisible() ? asyncomplete#close_popup() : "\<C-y>"
inoremap <expr> <C-e> pumvisible() ? asyncomplete#cancel_popup() : "\<C-e>"

" let g:asyncomplete_auto_popup = 0
" let g:asyncomplete_auto_completeopt = 0

" function! s:check_back_space() abort
"     let col = col('.') - 1
"     return !col || getline('.')[col - 1]  =~ '\s'
" endfunction

" inoremap <silent> <expr> <TAB>
"   \ pumvisible() ? "\<C-n>" :
"   \ <SID>check_back_space() ? "\<TAB>" :
"   \ asyncomplete#force_refresh()

" inoremap <expr> <S-TAB> pumvisible() ? "\<C-p>" : "\<S-TAB>"

" inoremap <expr> <CR> pumvisible() ? "\<C-y>" : "\<CR>"
