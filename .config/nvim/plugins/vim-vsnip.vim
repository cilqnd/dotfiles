if !IsPlugged('vim-vsnip')
  finish
endif

let g:vsnip_namespace = 'snip_'
let g:vsnip_snippet_dir = g:plugins_path . 'vim-vsnip/snippets'

imap <expr> <TAB> vsnip#available(1) ? '<Plug>(vsnip-expand-or-jump)' : pumvisible() ? "\<C-n>" : "\<TAB>"
smap <expr> <TAB> vsnip#available(1) ? '<Plug>(vsnip-expand-or-jump)' : pumvisible() ? "\<C-n>" : "\<TAB>"

imap <expr> <S-TAB> vsnip#available(1) ? '<Plug>(vsnip-jump-prev)' : pumvisible() ? "\<C-p>" : "\<S-TAB>"
smap <expr> <S-TAB> vsnip#available(1) ? '<Plug>(vsnip-jump-prev)' : pumvisible() ? "\<C-p>" : "\<S-TAB>"
