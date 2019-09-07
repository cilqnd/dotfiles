" VertSplit {{{
highlight VertSplit ctermfg=63 ctermbg=236 guifg=#5f5fff guibg=#262626
"highlight VertSplit cterm=bold ctermfg=63 ctermbg=236 guifg=#5f5fff guibg=#262626
"highlight VertSplit ctermfg=63 ctermbg=236 guifg=#262626 guibg=#5f5fff
" }}}

" Cursor {{{
highlight CursorLine   cterm=bold
highlight CursorLineNr cterm=bold
highlight CursorColumn cterm=bold
"highlight clear CursorLine
"highlight CursorColumn cterm=bold ctermbg=63 guibg=#5f5fff
"highlight Cursor guifg=Red guibg=Red
" }}}

" Visual {{{
highlight Visual cterm=reverse guibg=#303030
" }}}

" Terminal {{{
highlight Terminal         ctermfg=NONE ctermbg=NONE guifg=NONE    guibg=#191919
highlight StatusLineTerm   ctermfg=15   ctermbg=75   guifg=#ffffff guibg=#5f5fff
highlight StatusLineTermNC ctermfg=255  ctermbg=238  guifg=#eeeeee guibg=#444444
" }}}

" Pmenu {{{
highlight Pmenu    cterm=NONE ctermfg=255 ctermbg=238 guifg=#eeeeee guibg=#444444
highlight PmenuSel cterm=NONE ctermfg=15  ctermbg=63  guifg=#ffffff guibg=#5f5fff
" }}}

" TabLine {{{
highlight TabLine     term=NONE cterm=NONE ctermfg=255 ctermbg=238 guifg=#eeeeee guibg=#444444
highlight TabLineSel  term=bold cterm=bold ctermfg=15  ctermbg=63  guifg=#ffffff guibg=#5f5fff
highlight TabLineFill term=NONE cterm=NONE ctermfg=255 ctermbg=238 guifg=#eeeeee guibg=#444444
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

" Whitespace {{{
highlight ExtraWhitespace ctermbg=darkred
match ExtraWhitespace /\s\+$/
" }}}

" Others {{{
highlight Search ctermfg=15 ctermbg=135 guifg=#ffffff guibg=#af5fff
"highlight Identifier cterm=none ctermfg=14 "highlight Directory term=bold ctermfg=63
" }}}

" vim: foldmethod=marker
