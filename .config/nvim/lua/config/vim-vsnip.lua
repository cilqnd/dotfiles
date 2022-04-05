vim.g.vsnip_namespace = 'snip_'
vim.g.vsnip_snippet_dir = '~/.config/nvim/lua/config/vim-vsnip/snippets'

vim.cmd[[
imap <expr> <TAB> vsnip#available(1) ? '<Plug>(vsnip-expand-or-jump)' : pumvisible() ? "\<C-n>" : "\<TAB>"
smap <expr> <TAB> vsnip#available(1) ? '<Plug>(vsnip-expand-or-jump)' : pumvisible() ? "\<C-n>" : "\<TAB>"

imap <expr> <S-TAB> vsnip#available(1) ? '<Plug>(vsnip-jump-prev)' : pumvisible() ? "\<C-p>" : "\<S-TAB>"
smap <expr> <S-TAB> vsnip#available(1) ? '<Plug>(vsnip-jump-prev)' : pumvisible() ? "\<C-p>" : "\<S-TAB>"
]]
