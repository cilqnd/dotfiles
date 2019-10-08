let g:netrw_banner = 0
let g:netrw_liststyle = 0
let g:netrw_preview = 1
let g:netrw_altfile = 1
" splitright, splitbelowを有効にしているため、preview時にnetrw_altv, netrw_altoを有効にすると逆になる？
let g:netrw_altv = 1
let g:netrw_alto = 1
let g:netrw_fastbrowse = 0
let g:netrw_hide = 1
let g:netrw_list_hide = netrw_gitignore#Hide($HOME . '/.gitconfig.d/.gitignore')
let g:netrw_sizestyle = 'H'
let g:netrw_menu = 0
"let g:netrw_winsize = 50
let g:netrw_special_syntax = 1
let g:netrw_bufsettings = 'noma nomod nowrap ro nobl nocursorline'
