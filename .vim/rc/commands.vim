augroup AutoCmd
  autocmd!
augroup END

" Vim {{{
autocmd AutoCmd VimEnter * if expand("%") == "" | e . | endif
" }}}

" Buffer {{{
"command! Qbuffers call setqflist(map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), '{"bufnr":v:val}'))
" }}}

" Terminal {{{
" %!は:help statusline
autocmd AutoCmd TerminalOpen * setlocal statusline=%!StatusLine('TERMNINAL')
" }}}

" Quickfix {{{
autocmd AutoCmd FileType qf setlocal statusline=%!QuickfixStatusLine('QUICKFIX')
autocmd AutoCmd QuickfixCmdPost grep,vimgrep,helpgrep topleft cwindow | redraw!
autocmd AutoCmd QuickfixCmdPost lgrep,lvimgrep,lhelpgrep rightbelow lwindow | redraw!
" }}}

" Grep {{{
command! -nargs=+ -complete=file Grep call Grep(<q-args>)
command! -nargs=+ -complete=file VimGrep call VimGrep(<f-args>)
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

autocmd AutoCmd FileType help setlocal statusline=%!StatusLine('HELP')
autocmd AutoCmd FileType man setlocal statusline=%!StatusLine('MAN')
" }}}

" vim: foldmethod=marker
