"augroup VimStartup
"  autocmd!
"  autocmd VimEnter * if expand("%") == "" | e . | endif
"augroup END

augroup Netrw
  autocmd!
  autocmd FileType netrw setlocal bufhidden=wipe
augroup END

augroup Terminal
  autocmd!
  autocmd TerminalOpen * setlocal bufhidden=wipe
augroup END
