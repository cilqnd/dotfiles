augroup Cursor
  autocmd!

  autocmd BufReadPost *
    \ if line("'\"") > 0 && line ("'\"") <= line("$") |
    \   exe "normal! g'\"" |
    \ endif

  autocmd VimEnter FileType gitcommit normal! gg0

  autocmd VimEnter COMMIT_EDITMSG  normal! gg0
augroup END

augroup Style
  autocmd!

  autocmd CmdwinEnter * setlocal nonumber norelativenumber signcolumn=no colorcolumn=

  autocmd FileType gitcommit setlocal spell spelllang+=cjk signcolumn=no colorcolumn=

  autocmd FileType qf setlocal nonumber norelativenumber signcolumn=no colorcolumn=

  autocmd TermOpen * setlocal nonumber norelativenumber signcolumn=no
augroup END

autocmd! FileType * setlocal formatoptions-=ro
