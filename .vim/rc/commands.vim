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
command! -nargs=+ -complete=file VGrep call VimGrep(<f-args>) 
" }}}

" Completion {{{
autocmd VimrcCmd FileType * call Omnifunc()
" }}}

" Others {{{
command! Gitcd call Gitcd()
" }}}

" vim: foldmethod=marker
