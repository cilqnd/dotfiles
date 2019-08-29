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

" @/はhlsearchされているキーワード
" Occurという名前はoccur.vim(https://www.vim.org/scripts/script.php?script_id=2262)から来ている。
"command! Occur execute 'silent! vimgrep /' . @/ . '/ %'
"command! StarOccur execute 'silent! vimgrep /' . expand('<cword>') . '/ %'
" *:let-register* *:let-@*
" *で検索した場合、完全一致検索になり、Occurが使用できないため注意。vimの完全一致表現がripgrepの検索表現とマッチしないため。
command! Occur execute 'silent! grep! ' . @/ . ' | redraw!'
command! StarOccur execute 'silent! grep! ' . expand('<cword>') . ' | redraw!'

"command! CGrep execute 'silent! grep! ' . expand('<cword>') . ' | redraw!'
"command! CVimGrepAll execute 'silent! vimgrep /' . expand('<cword>') . '/ **/*'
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
