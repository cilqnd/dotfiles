-- vim.g.qs_highlight_on_keys = { 'f', 'F', 't', 'T' }

vim.g.qs_max_chars = 100
vim.g.qs_lazy_highlight = 1

vim.cmd[[
" highlight! QuickScopePrimary gui=bold,italic guifg=#BF616A
" highlight! QuickScopeSecondary gui=bold,italic,underline guifg=#EBCB8B
highlight! QuickScopePrimary gui=bold,italic
highlight! QuickScopeSecondary gui=bold,italic,underline
]]
