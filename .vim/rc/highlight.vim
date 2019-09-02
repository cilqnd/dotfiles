" VertSplit {{{
"highlight VertSplit cterm=bold ctermfg=63 ctermbg=236 guifg=#5f5fff guibg=#262626
highlight VertSplit ctermfg=63 ctermbg=236 guifg=#5f5fff guibg=#262626
"highlight VertSplit ctermfg=63 ctermbg=236 guifg=#262626 guibg=#5f5fff
" }}}

" Cursor {{{
highlight CursorLineNr cterm=bold
highlight CursorLine cterm=bold
"highlight clear CursorLine
highlight CursorColumn cterm=bold
"highlight CursorColumn cterm=bold ctermbg=63 guibg=#5f5fff
"highlight Cursor guifg=Red guibg=Red
" }}}

" Visual {{{
highlight Visual cterm=reverse guibg=#303030
" }}}

" Terminal {{{
highlight Terminal ctermbg=NONE ctermfg=NONE guibg=#191919 guifg=NONE
" }}}

" Pmenu {{{
highlight Pmenu       ctermfg=White ctermbg=DarkBlue  guifg=White guibg=DarkBlue
highlight PmenuSel    ctermfg=Black ctermbg=Cyan      guifg=Black guibg=Cyan
highlight PmenuSbar   ctermfg=White ctermbg=LightCyan guifg=White guibg=LightCyan
highlight PmenuThumb  ctermfg=White ctermbg=DarkGreen guifg=White guibg=DarkGreen
" }}}

" TabLine {{{
highlight TabLine     term=none cterm=none ctermfg=255 ctermbg=238 guifg=#eeeeee guibg=#444444
highlight TabLineFill term=none cterm=none ctermfg=255 ctermbg=238 guifg=#eeeeee guibg=#444444
highlight TabLineSel  term=bold cterm=bold ctermfg=15  ctermbg=63  guifg=#ffffff guibg=#5f5fff
" }}}

" StatusLine {{{
highlight StatusLine   term=bold cterm=bold ctermfg=15  ctermbg=75  guifg=#ffffff guibg=#5f5fff
highlight StatusLineNC                      ctermfg=255 ctermbg=238 guifg=#444444 guibg=#eeeeee
" }}}

" Fold {{{
"highlight Folded
" }}}

" Column {{{
"highlight clear FoldColumn
"highlight clear SignColumn
" }}}

" Others {{{
"highlight Search cterm=bold ctermfg=Black ctermbg=194
"highlight Identifier cterm=none ctermfg=14
"highlight Directory term=bold ctermfg=63
" }}}

" vim: foldmethod=marker
