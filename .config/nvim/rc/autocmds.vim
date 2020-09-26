augroup AutoCmd
  autocmd!
augroup END

augroup Terminal
  autocmd TermOpen * setlocal nonumber norelativenumber signcolumn=no
augroup END

augroup Cursor
  autocmd BufReadPost *
    \ if line("'\"") > 0 && line ("'\"") <= line("$") |
    \   exe "normal! g'\"" |
    \ endif

  autocmd VimEnter FileType gitcommit normal! gg0

  autocmd VimEnter COMMIT_EDITMSG  normal! gg0
augroup END


autocmd FileType * setlocal formatoptions-=ro

autocmd FileType gitcommit setlocal spell spelllang+=cjk

autocmd FileType qf setlocal nonumber norelativenumber

autocmd CmdwinEnter * setlocal nonumber norelativenumber signcolumn=no colorcolumn=
