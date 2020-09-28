augroup Style
  autocmd!

  autocmd CmdwinEnter * setlocal nonumber norelativenumber signcolumn=no colorcolumn=

  autocmd FileType gitcommit setlocal spell spelllang+=cjk signcolumn=no colorcolumn=

  autocmd FileType qf setlocal nonumber norelativenumber signcolumn=no colorcolumn=

  autocmd TermOpen * setlocal nonumber norelativenumber signcolumn=no
augroup END

autocmd! BufReadPost * if expand('%:p') !~# '\m/\.git/' && line("'\"") > 1 && line("'\"") <= line("$") | exe "normal! g'\"" | endif

autocmd! FileType * setlocal formatoptions-=ro
