augroup AutoCmd
    autocmd!
augroup END

" Vim {{{
"autocmd AutoCmd VimEnter * if expand("%") == "" | Explore | endif
"autocmd AutoCmd VimEnter * if expand("%") == "" | Lexplore | endif
"autocmd AutoCmd VimEnter * if expand("%") == "" | 15Lexplore | endif

autocmd AutoCmd FileType help setlocal statusline=%!StatusLine('HELP')
autocmd AutoCmd FileType man setlocal statusline=%!StatusLine('MAN')

autocmd AutoCmd InsertEnter * setlocal statusline=%!StatusLine('INSERT')
autocmd AutoCmd InsertLeave * setlocal statusline&
" }}}

" Buffer {{{
command! -nargs=? -complete=file Buffers call Buffers(<f-args>)
" }}}

" Netrw {{{
" previewを右に出したいけど、どうやればいいかわからない。
"autocmd AutoCmd BufEnter,BufLeave netrw setglobal splitbelow! splitright!
"autocmd AutoCmd BufLeave netrw setlocal splitbelow splitright
" }}}

" Terminal {{{
" %!は:help statusline
autocmd AutoCmd TerminalOpen * setlocal statusline=%!StatusLine('TERMNINAL')
" }}}

" Quickfix {{{
autocmd AutoCmd FileType qf setlocal statusline=%!StatusLine('QUICKFIX')
autocmd AutoCmd QuickfixCmdPost grep,vimgrep,helpgrep topleft cwindow | redraw!
autocmd AutoCmd QuickfixCmdPost lgrep,lvimgrep,lhelpgrep rightbelow lwindow | redraw!
" }}}

" Grep {{{
command! -nargs=+ -complete=tag Grep call Grep(<q-args>)
command! -nargs=+ -complete=tag GrepLocalDir call GrepLocalDir(<q-args>)
command! -nargs=+ -complete=tag VimGrep call VimGrep(<f-args>)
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
command! -nargs=+ -complete=tag Replace call Replace(<f-args>)
command! RemoveTrailingWhiteSpace call Replace('\s\+$', '')
" }}}

" Diff {{{
command! DiffOrig call DiffOrig()
" }}}

" Others {{{
command! Gitcd call Gitcd()
"autocmd AutoCmd InsertLeave * call ImeOff()
command! -nargs=0 Memo call Memo()
" }}}

" vim: foldmethod=marker
