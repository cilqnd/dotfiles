" highlight {{{
highlight CursorColumn     cterm=NONE
highlight CursorLine       cterm=NONE
highlight CursorLineNr     cterm=NONE    ctermfg=NONE ctermbg=NONE    gui=NONE guifg=NONE    guibg=NONE
highlight DiffAdd          cterm=NONE    ctermfg=NONE ctermbg=22      gui=NONE guifg=NONE    guibg=#005f00
highlight DiffChange       cterm=NONE    ctermfg=NONE ctermbg=17      gui=NONE guifg=NONE    guibg=#00005f
highlight DiffDelete       cterm=bold    ctermfg=197  ctermbg=52      gui=bold guifg=#ff005f guibg=#5f0000
highlight DiffText         cterm=bold    ctermfg=NONE ctermbg=21      gui=bold guifg=NONE    guibg=#0000ff
highlight EndOfBuffer      cterm=NONE    ctermfg=240  ctermbg=NONE    gui=NONE guifg=#444444 guibg=NONE
highlight ExtraWhitespace                             ctermbg=DarkRed                        guibg=DarkRed
highlight Folded           cterm=NONE    ctermfg=242  ctermbg=234     gui=NONE guifg=#6c6c6c guibg=NONE
highlight FoldColumn       cterm=NONE    ctermfg=242  ctermbg=234     gui=NONE guifg=#6c6c6c guibg=#262626
highlight IdeographicSpace                            ctermbg=DarkRed                        guibg=DarkRed
highlight LineNr           cterm=NONE    ctermfg=242  ctermbg=234     gui=NONE guifg=#6c6c6c guibg=NONE
highlight ModeMsg          cterm=NONE    ctermfg=235  ctermbg=108     gui=bold guifg=#5FAFAF guibg=#262626
highlight Normal           cterm=NONE    ctermfg=NONE ctermbg=NONE    gui=NONE guifg=NONE    guibg=NONE
highlight Pmenu            cterm=NONE    ctermfg=255  ctermbg=238              guifg=#eeeeee guibg=#444444
highlight PmenuSel         cterm=NONE    ctermfg=15   ctermbg=63               guifg=#ffffff guibg=#5f5fff
highlight Search                         ctermfg=15   ctermbg=135              guifg=#ffffff guibg=#af5fff
highlight SignColumn                                                                         guibg=#262626
highlight StatusLine       cterm=NONE    ctermfg=160  ctermbg=231     gui=NONE guifg=#6C6C6C guibg=NONE
highlight StatusLineNC     cterm=NONE    ctermfg=160  ctermbg=231     gui=NONE guifg=#444444 guibg=NONE
highlight StatusLineTerm   cterm=NONE    ctermfg=160  ctermbg=231     gui=NONE guifg=#6C6C6C guibg=NONE
highlight StatusLineTermNC cterm=NONE    ctermfg=160  ctermbg=231     gui=NONE guifg=#444444 guibg=NONE
highlight TabLine          cterm=NONE    ctermfg=101  ctermbg=238     gui=NONE guifg=#444444 guibg=NONE
highlight TabLineFill      cterm=NONE    ctermfg=238  ctermbg=238     gui=NONE guifg=#6C6C6C guibg=NONE
highlight TabLineSel       cterm=NONE    ctermfg=235  ctermbg=101     gui=NONE guifg=#6C6C6C guibg=NONE
highlight Terminal         cterm=NONE    ctermfg=NONE ctermbg=NONE    gui=NONE guifg=NONE    guibg=#191919
highlight Title            cterm=NONE    ctermfg=231  ctermbg=NONE    gui=bold guifg=#ffffff guibg=NONE
highlight VertSplit        cterm=NONE    ctermfg=238  ctermbg=238     gui=NONE guifg=#444444 guibg=#262626
highlight Visual           cterm=reverse                                                     guibg=#303030
" }}}

" match {{{
call matchadd('ExtraWhitespace', '\s\+$')
call matchadd('IdeographicSpace', '　')
" }}}

" let nroff_space_errors = 1
"
" hi def nroffDefinition term=italic cterm=italic gui=reverse
" hi def nroffDefSpecial term=italic,bold cterm=italic,bold gui=reverse,bold
