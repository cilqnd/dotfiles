" autocmd! CmdwinEnter * setlocal nonumber norelativenumber signcolumn=no colorcolumn=
"
" autocmd! FileType gitcommit setlocal spell spelllang+=cjk signcolumn=no colorcolumn=
"
" autocmd! FileType qf setlocal nonumber norelativenumber signcolumn=no colorcolumn=
"
" autocmd! TermOpen * setlocal nonumber norelativenumber signcolumn=no
"
" autocmd! BufReadPost * if expand('%:p') !~# '\m/\.git/' && line("'\"") > 1 && line("'\"") <= line("$") | exe "normal! g'\"" | endif
"
" autocmd! FileType * setlocal formatoptions-=ro
"
" if &diff
"   autocmd! VimEnter,FilterWritePre * setlocal foldcolumn=0 signcolumn=no colorcolumn= | windo wincmd h | setlocal foldcolumn=0 signcolumn=no colorcolumn=
" endif
"
" autocmd! CompleteDone * if !pumvisible() | pclose | endif
"
" augroup Shape
"   autocmd!
"   autocmd ExitPre * set guicursor=a:ver25
"   " autocmd VimLeave * set guicursor=a:ver25
" augroup END
