augroup AutoCmd
  autocmd!
augroup END

" Vim {{{
"autocmd AutoCmd VimEnter * if expand("%") == "" | e . | endif
" }}}

" Buffer {{{
"command! Qbuffers call setqflist(map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), '{"bufnr":v:val}'))
" }}}

" Terminal {{{
autocmd AutoCmd TerminalOpen * setlocal statusline=\ B:%n\ TERMINAL\ L:%l/%L\ %p%%\ M:%M\ %R
" }}}

" Quickfix {{{
"autocmd AutoCmd Filetype qf setlocal statusline=%t\ (%l/%L)\ %p%%
autocmd AutoCmd Filetype qf setlocal statusline=\ B:%n\ QUICKFIX\ Hits:%l/%L\ %p%%\ M:%M\ %R
autocmd AutoCmd QuickfixCmdPost grep,vimgrep cwindow
"autocmd AutoCmd QuickfixCmdPost *grep* cwindow 10
"autocmd AutoCmd QuickfixCmdPost *grep* lwindow 10
" }}}

" Grep {{{
command! -nargs=+ -complete=file Grep call Grep(<q-args>)
command! -nargs=+ -complete=file VimGrep call VimGrep(<f-args>)

" @/は*:let-register* *:let-@*
" Occurという名前はoccur.vim(https://www.vim.org/scripts/script.php?script_id=2262)から。
command! Occur execute 'silent! vimgrep /' . @/ . '/j %'
command! Moccur execute 'silent! bufdo vimgrepadd /' . @/ . '/j %'
command! StarOccur execute 'silent! bufdo vimgrepadd /' . expand('<cword>') . '/j %'
" }}}

" Search {{{
command! -nargs=* -complete=file Files call Find('file', <f-args>)
command! -nargs=* -complete=file Dirs call Find('directory', <f-args>)
" }}}

" Completion {{{
autocmd AutoCmd FileType * call Omnifunc()
" }}}

" Viminfo {{{
command! -nargs=? -complete=file Oldfiles call Oldfiles(<f-args>)
" }}}

" Replace {{{
command! -nargs=+ -complete=file Replace call Replace(<f-args>)
command! RemoveTrailingWhiteSpace call Replace('\s\+$', '')
" }}}

" Diff {{{
command! DiffOrig call DiffOrig()
" }}}

" Others {{{
command! Gitcd call Gitcd()
"autocmd AutoCmd InsertLeave * call ImeOff()

autocmd AutoCmd Filetype help setlocal statusline=\ B:%n\ HELP\ L:%l/%L\ %p%%\ M:%M\ %R
autocmd AutoCmd Filetype man setlocal statusline=\ B:%n\ MAN\ L:%l/%L\ %p%%\ M:%M\ %R
" }}}

" vim: foldmethod=marker
