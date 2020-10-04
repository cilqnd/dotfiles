if !IsPlugged('lightline.vim')
  finish
endif

let g:lightline = {
  \ 'colorscheme': 'nord',
  \ 'separator': { 'left': '', 'right': '' },
  \ 'subseparator': { 'left': '', 'right': '' },
  \ }

let g:lightline.tabline = {
  \ 'right': [ [ '' ] ],
  \ }

let s:palette = g:lightline#colorscheme#{g:lightline.colorscheme}#palette

" let s:palette.normal.left = [ [ '#3B4252', '#88C0D0' ], [ '#E5E9F0', 'NONE' ] ]
let s:palette.normal.middle = [ [ 'NONE', 'NONE', 'NONE', 'NONE' ] ]
let s:palette.inactive.middle = s:palette.normal.middle
let s:palette.tabline.middle = s:palette.normal.middle

let g:lightline#colorscheme#{g:lightline.colorscheme}#palette = lightline#colorscheme#fill(s:palette)
