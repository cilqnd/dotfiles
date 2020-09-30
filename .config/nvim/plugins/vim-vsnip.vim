let g:vsnip_namespace = 'snip_'
let g:vsnip_snippet_dir = g:plugins_path . 'vim-vsnip/snippets'

imap <expr> <TAB> vsnip#available(1) ? '<Plug>(vsnip-expand-or-jump)' : pumvisible() ? "\<C-j>" : "\<TAB>"
smap <expr> <TAB> vsnip#available(1) ? '<Plug>(vsnip-expand-or-jump)' : pumvisible() ? "\<C-j>" : "\<TAB>"

imap <expr> <S-TAB> vsnip#available(1) ? '<Plug>(vsnip-jump-prev)' : pumvisible() ? "\<C-k>" : "\<S-TAB>"
smap <expr> <S-TAB> vsnip#available(1) ? '<Plug>(vsnip-jump-prev)' : pumvisible() ? "\<C-k>" : "\<S-TAB>"
