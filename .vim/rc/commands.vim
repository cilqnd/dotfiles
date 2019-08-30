augroup VimrcCmd
  autocmd!
augroup END

" Vim {{{
"autocmd VimrcCmd VimEnter * if expand("%") == "" | e . | endif
" }}}

" Buffer {{{
command! Qbuffers call setqflist(map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), '{"bufnr":v:val}'))
" }}}

" Quickfix {{{
"autocmd VimrcCmd QuickfixCmdPost *grep* cwindow 10
autocmd VimrcCmd QuickfixCmdPost *grep* lwindow 10
" }}}

" Grep {{{
command! -nargs=+ -complete=file Grep call Grep(<q-args>)
command! -nargs=+ -complete=file VimGrep call VimGrep(<f-args>)

" @/は*:let-register* *:let-@*
" Occurという名前はoccur.vim(https://www.vim.org/scripts/script.php?script_id=2262)から。
command! Occur execute 'silent! lvimgrep /' . @/ . '/j %'
command! Moccur execute 'silent! lgrep! ' . @/ . ' | redraw!'
command! StarOccur execute 'silent! lgrep! ' . expand('<cword>') . ' | redraw!'
" }}}

" Completion {{{
autocmd VimrcCmd FileType * call Omnifunc()
" }}}

" Viminfo {{{
command! -nargs=? -complete=file Oldfiles call Oldfiles(<f-args>)
" }}}

" Replace {{{
command! -nargs=+ -complete=file Replace call Replace(<f-args>)
" }}}

" Others {{{
command! Gitcd call Gitcd()
" }}}

" vim: foldmethod=marker
