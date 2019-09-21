" Background {{{
"highlight NonText ctermbg=NONE guibg=NONE
"highlight Normal  ctermbg=NONE guibg=NONE
highlight Normal cterm=NONE ctermfg=242 ctermbg=234 gui=NONE guifg=#bcbcbc guibg=NONE
" }}}

" VertSplit {{{
"highlight VertSplit ctermfg=63 ctermbg=236 guifg=#5f5fff guibg=#262626
"highlight VertSplit ctermfg=NONE ctermbg=NONE guifg=#191919 guibg=#5f5fff
"highlight VertSplit ctermfg=NONE ctermbg=NONE guifg=#191919 guibg=#5f5faf
highlight VertSplit cterm=NONE ctermfg=238 ctermbg=238 gui=NONE guifg=#444444 guibg=#262626
"highlight VertSplit ctermfg=NONE ctermbg=NONE guifg=#5f5faf guibg=NONE
"highlight VertSplit cterm=bold ctermfg=63 ctermbg=236 guifg=#5f5fff guibg=#262626
"highlight VertSplit ctermfg=63 ctermbg=236 guifg=#262626 guibg=#5f5fff
" }}}

" Cursor {{{
"highlight CursorLine   cterm=bold
"highlight CursorLineNr cterm=bold
"highlight CursorColumn cterm=bold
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
"highlight TabLineSel  term=bold cterm=bold ctermfg=15  ctermbg=63  guifg=#ffffff guibg=#5f5fff
"highlight TabLineSel  term=NONE cterm=NONE ctermfg=15  ctermbg=63  guifg=#ffffff guibg=#5f5fff
"highlight TabLineSel  term=NONE cterm=NONE ctermfg=15  ctermbg=63  guifg=#ffffff guibg=#5f5faf
"highlight TabLine     term=NONE cterm=NONE ctermfg=255 ctermbg=238 guifg=#eeeeee guibg=#444444
"highlight TabLineFill term=NONE cterm=NONE ctermfg=255 ctermbg=238 guifg=#eeeeee guibg=#444444
highlight TabLine     cterm=NONE ctermfg=101 ctermbg=238 gui=underline guifg=#6C6C6C guibg=#262626
highlight TabLineFill cterm=NONE ctermfg=238 ctermbg=238 gui=underline guifg=#6C6C6C guibg=#262626
highlight TabLineSel  cterm=NONE ctermfg=235 ctermbg=101 gui=underline guifg=#BCBCBC guibg=#444444
"highlight TabLineSel  term=bold cterm=bold ctermfg=15  ctermbg=63  guifg=#eeeeee guibg=NONE
"highlight TabLine     term=NONE cterm=NONE ctermfg=255 ctermbg=NONE guifg=#eeeeee guibg=NONE
"highlight TabLineFill term=NONE cterm=NONE ctermfg=NONE ctermbg=NONE guifg=NONE guibg=NONE
" }}}

" StatusLine {{{
"highlight StatusLine   term=bold cterm=bold ctermfg=15  ctermbg=75  guifg=#ffffff guibg=#5f5fff
"highlight StatusLineNC                      ctermfg=255 ctermbg=238 guifg=#444444 guibg=#eeeeee
"highlight StatusLine   term=NONE cterm=NONE ctermfg=15  ctermbg=75  guifg=#ffffff guibg=#5f5fff
"highlight StatusLine   term=NONE cterm=NONE ctermfg=15  ctermbg=61  guifg=#ffffff guibg=#5f5faf gui=UNDERLINE
"highlight StatusLineNC ctermfg=255 ctermbg=238 guifg=#444444 guibg=#eeeeee gui=UNDERLINE
highlight StatusLine   cterm=NONE ctermfg=160 ctermbg=231 gui=underline guifg=#6C6C6C guibg=#262626
highlight StatusLineNC cterm=NONE ctermfg=160 ctermbg=231 gui=underline guifg=#444444 guibg=#262626
"highlight StatusLine   term=bold cterm=bold ctermfg=15  ctermbg=75  guifg=#eeeeee guibg=NONE
"highlight StatusLineNC                      ctermfg=NONE ctermbg=NONE guifg=NONE guibg=NONE
" }}}

" Fold {{{
highlight Folded     cterm=NONE ctermfg=242 ctermbg=234 gui=NONE guifg=#6c6c6c guibg=NONE   
highlight FoldColumn cterm=NONE ctermfg=242 ctermbg=234 gui=NONE guifg=#6c6c6c guibg=#262626
" }}}

" Column {{{
"highlight clear FoldColumn
"highlight clear SignColumn
" }}}

" Whitespace {{{
highlight ExtraWhitespace ctermbg=DarkRed
match     ExtraWhitespace /\s\+$/
highlight IdeographicSpace ctermbg=DarkRed
match     IdeographicSpace /　/
" }}}

" Diff {{{
highlight DiffAdd    cterm=NONE ctermfg=NONE ctermbg=22 gui=NONE guifg=NONE    guibg=#005f00
highlight DiffChange cterm=NONE ctermfg=NONE ctermbg=17 gui=NONE guifg=NONE    guibg=#00005f
highlight DiffDelete cterm=bold ctermfg=197  ctermbg=52 gui=bold guifg=#ff005f guibg=#5f0000
highlight DiffText   cterm=bold ctermfg=NONE ctermbg=21 gui=bold guifg=NONE    guibg=#0000ff
" }}}

" Others {{{
highlight Search ctermfg=15 ctermbg=135 guifg=#ffffff guibg=#af5fff
"highlight Identifier cterm=NONE ctermfg=14 "highlight Directory term=bold ctermfg=63
highlight LineNr cterm=NONE ctermfg=242 ctermbg=234 gui=NONE guifg=#6c6c6c guibg=#262626
highlight Title cterm=NONE ctermfg=231 ctermbg=NONE gui=bold guifg=#ffffff guibg=NONE
highlight EndOfBuffer cterm=NONE ctermfg=240 ctermbg=NONE gui=NONE guifg=#444444 guibg=NONE
highlight ModeMsg cterm=NONE ctermfg=235 ctermbg=108 gui=bold guifg=#5FAFAF guibg=#262626
" }}}

" vim: foldmethod=marker
