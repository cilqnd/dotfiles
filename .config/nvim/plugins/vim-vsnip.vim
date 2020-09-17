let g:vsnip_snippet_dir = g:plugins_path . 'vim-vsnip/snippets'

" autocmd! CompleteDone * if pumvisible() == 0 | pclose | endif

" if !has('vsvim')
"   imap <expr> <Tab> vsnip#available(1) ? '<Plug>(vsnip-expand-or-jump)' : pumvisible() ? "\<C-n>" : "\<Tab>"
"   smap <expr> <Tab> vsnip#available(1) ? '<Plug>(vsnip-expand-or-jump)' : pumvisible() ? "\<C-n>" : "\<Tab>"
"   imap <expr> <S-Tab> vsnip#available(1) ? '<Plug>(vsnip-jump-prev)' : pumvisible() ? "\<C-p>" : "\<S-Tab>"
"   smap <expr> <S-Tab> vsnip#available(1) ? '<Plug>(vsnip-jump-prev)' : pumvisible() ? "\<C-p>" : "\<S-Tab>"
"   inoremap <expr> <CR> pumvisible() ? asyncomplete#close_popup() : "\<CR>"
"   inoremap <expr> <C-y> pumvisible() ? asyncomplete#close_popup() : "\<C-y>"
"   inoremap <expr> <C-e> pumvisible() ? asyncomplete#cancel_popup() : "\<C-e>"
" endif
