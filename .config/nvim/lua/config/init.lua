require('config.options')

vim.g.mapleader = ' '
vim.g.maplocalleader = ','

vim.cmd[[
nnoremap ZQ <Nop>
nnoremap ZZ <Nop>

cnoremap <expr> j getcmdline()[getcmdpos()-2] ==# 'j' ? '\<BS>\<C-c>' : 'j'

tnoremap <ESC> <C-\><C-n>

nnoremap <silent> <C-l> :<C-u>nohlsearch<CR><C-l>

nnoremap Q @q

nnoremap [q :cprevious<CR>zz
nnoremap ]q :cnext<CR>zz

nnoremap [l :lprevious<CR>zz
nnoremap ]l :lnext<CR>zz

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

nnoremap <Leader>vj a<C-R>=strftime("%F %T %Z")<CR><ESC>
nnoremap <Leader>vu a<C-R>=system("date -u '+%F %T %Z' \| tr -d '\n'")<CR><ESC>

augroup Shape
  autocmd!
  autocmd ExitPre * set guicursor=a:ver25
augroup END

function! IsPlugged(name) abort
  return exists('g:plugs') && has_key(g:plugs, a:name) && isdirectory(g:plugs[a:name].dir) ? 1 : 0
endfunction

command! -nargs=1 UsePlugin if !IsPlugged(<args>) | finish | endif
]]
