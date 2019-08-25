" vim help {{{
packadd vimdoc-ja
set helplang=ja,en
set keywordprg=:help
" }}}

" formatoptions {{{
set formatoptions-=r
set formatoptions-=o
set formatoptions+=n
" }}}

" Netrw {{{
let g:netrw_banner = 0
let g:netrw_liststyle = 3
let g:netrw_altfile = 1
let g:netrw_altv = 1
let g:netrw_alto = 1
let g:netrw_fastbrowse = 2
let g:netrw_hide = 1
let g:netrw_list_hide = netrw_gitignore#Hide()
let g:netrw_sizestyle = 'H'
let g:netrw_menu = 0
let g:netrw_bufsettings = 'noma nomod nowrap ro nobl'
let g:netrw_preview = 1
let g:netrw_winsize = 50
let g:netrw_special_syntax = 1
" }}}

" vim: foldmethod=marker
