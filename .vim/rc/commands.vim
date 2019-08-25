"augroup VimStartup
"  autocmd!
"  autocmd VimEnter * if expand("%") == "" | e . | endif
"augroup END

augroup Netrw
  autocmd!
  "autocmd FileType netrw call NetrwSettings()
  autocmd FileType netrw setlocal bufhidden=wipe
augroup END

"function! NetrwSettings()
"  setlocal bufhidden=wipe
"
"  let g:netrw_banner = 0
"  let g:netrw_liststyle = 3
"  let g:netrw_altfile = 1
"  let g:netrw_altv = 1
"  let g:netrw_alto = 1
"  let g:netrw_fastbrowse = 0
"  let g:netrw_hide = 1
"  let g:netrw_list_hide = netrw_gitignore#Hide()
"  let g:netrw_sizestyle = 'H'
"  let g:netrw_menu = 0
"  let g:netrw_bufsettings = 'noma nomod nowrap ro nobl'
"  let g:netrw_preview = 1
"  let g:netrw_winsize = 50
"endfunction

augroup Terminal
  autocmd!
  autocmd TerminalOpen * setlocal bufhidden=wipe
augroup END

command! -bar ToScratch
      \ setlocal buftype=nofile bufhidden=hide noswapfile

command! -nargs=1 -complete=command L
      \ <mods> new
      \ | setlocal buftype=nofile bufhidden=hide noswapfile
      \ | call setline(1, split(execute(<q-args>), '\n'))
