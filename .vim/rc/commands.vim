" Vim {{{
augroup VimStartup
  autocmd!
  autocmd VimEnter * if expand("%") == "" | e . | endif
augroup END
" }}}

" Buffer {{{
" }}}

" Quickfix {{{
augroup Grep
  autocmd!
  autocmd QuickfixCmdPost *grep* cwindow 10
augroup END
" }}}

" Grep {{{
command! -nargs=+ -complete=file Grep call Grep(<q-args>)
command! -nargs=+ -complete=file VGrep call VimGrep(<f-args>) 
" }}}

" vim: foldmethod=marker
