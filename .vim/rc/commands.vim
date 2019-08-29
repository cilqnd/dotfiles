augroup VimrcCmd
  autocmd!
augroup END

" Vim {{{
"autocmd VimrcCmd VimEnter * if expand("%") == "" | e . | endif
" }}}

" Buffer {{{
" }}}

" Quickfix {{{
autocmd VimrcCmd QuickfixCmdPost *grep* cwindow 10
" }}}

" Grep {{{
command! -nargs=+ -complete=file Grep call Grep(<q-args>)
command! -nargs=+ -complete=file VimGrep call VimGrep(<f-args>)

command! CGrep execute 'silent! grep! ' . expand('<cword>') . ' | redraw!'
"command! CVimGrep execute 'silent! vimgrep /' . expand('<cword>') . '/ %'
command! CVimGrep execute 'silent! vimgrep /' . @/ . '/ %'
command! CVimGrepAll execute 'silent! vimgrep /' . expand('<cword>') . '/ **/*'
" }}}

" Completion {{{
autocmd VimrcCmd FileType * call Omnifunc()
" }}}

" Viminfo {{{
command! -nargs=? -complete=file Oldfiles call Oldfiles(<f-args>)
" }}}

" Others {{{
command! Gitcd call Gitcd()
" }}}

" vim: foldmethod=marker
