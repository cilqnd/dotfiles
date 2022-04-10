require('config.options')

vim.g.mapleader = ' '
vim.g.maplocalleader = ','

vim.cmd('command! ReloadConfig lua require("utils").reloadconfig()')

vim.api.nvim_set_keymap('n', '<leader>vs', '<cmd>ReloadConfig<CR>', {})

vim.cmd[[
nnoremap ZQ <Nop>
nnoremap ZZ <Nop>

cnoremap <expr> j getcmdline()[getcmdpos()-2] ==# 'j' ? '\<BS>\<C-c>' : 'j'

tnoremap <ESC> <C-\><C-n>

nnoremap Q @q

" nnoremap [q :cprevious<CR>zz
" nnoremap ]q :cnext<CR>zz
"
" nnoremap [l :lprevious<CR>zz
" nnoremap ]l :lnext<CR>zz

cnoremap <C-a> <Home>
cnoremap <C-e> <End>
cnoremap <C-f> <Right>
cnoremap <C-b> <Left>
cnoremap <C-d> <Del>

cnoremap <C-a> <Home>
cnoremap <C-e> <End>
cnoremap <C-f> <Right>
cnoremap <C-b> <Left>
cnoremap <C-d> <Del>

augroup Shape
  autocmd!
  autocmd ExitPre * set guicursor=a:ver25
augroup END

" autocmd! TermOpen * set guicursor=a:ver25
" autocmd! TermEnter * set guicursor=a:ver25
" autocmd! TermLeave * set guicursor=a:ver25

augroup highlight_yank
  autocmd!
  au TextYankPost * silent! lua vim.highlight.on_yank { higroup = 'IncSearch', timeout = 500 }
augroup END
]]
