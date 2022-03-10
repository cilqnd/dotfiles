UsePlugin 'lightline.vim'

function! SkkMode()
  if !IsPlugged('eskk.vim') || !eskk#is_enabled()
    return ''
  endif

  let statusline = eskk#statusline()

  let mode = matchstr(statusline, '\[eskk:\(\zs.*\ze\)\]')

  let mode_for_statusline = mode

  return mode_for_statusline
endfunction

function! LightlineFileformat()
  if !IsPlugged('vim-devicons')
    return winwidth(0) > 70 ? &fileformat : ''
  endif

  return winwidth(0) > 70 ? (&fileformat . ' ' . WebDevIconsGetFileFormatSymbol()) : ''
endfunction

function! LightlineFiletype()
  if !IsPlugged('vim-devicons')
    return winwidth(0) > 70 ? (strlen(&filetype) ? &filetype : 'no ft') : ''
  endif

  return winwidth(0) > 70 ? (strlen(&filetype) ? WebDevIconsGetFileTypeSymbol() . ' ' . &filetype : 'no ft') : ''
endfunction

function! LightlineTabFileIcon(n)
  if !IsPlugged('vim-devicons')
    return ''
  endif

  let l:bufnr = tabpagebuflist(a:n)[tabpagewinnr(a:n) - 1]

  return WebDevIconsGetFileTypeSymbol(bufname(l:bufnr))
endfunction

let g:lightline = {
  \ 'colorscheme': 'nord',
  \ 'separator': {
  \   'left': '',
  \   'right': '',
  \ },
  \ 'subseparator': {
  \   'left': '',
  \   'right': '',
  \ },
  \ 'tabline': {
  \   'right': [],
  \ },
  \ 'tab': {
  \   'active': ['tabnum', 'icon', 'filename', 'modified'],
  \   'inactive': ['tabnum', 'icon', 'filename', 'modified'],
  \ },
  \ 'active': {
  \   'left': [
  \     ['mode', 'paste', 'skkmode'],
  \     ['readonly', 'filename', 'modified'],
  \   ],
  \   'right': [
  \     ['lineinfo'],
  \     ['percent'],
  \     ['fileencoding', 'filetype'],
  \   ],
  \ },
  \ 'inactive': {
  \   'left': [
  \     ['filename'],
  \     ['modified'],
  \   ],
  \   'right': [
  \     ['lineinfo'],
  \     ['percent'],
  \   ],
  \ },
  \ 'component_function': {
  \   'skkmode': 'SkkMode',
  \   'filetype': 'LightlineFiletype',
  \   'fileformat': 'LightlineFileformat',
  \   'icon': 'LightlineFileformatIcon',
  \ },
  \ 'tab_component_function': {
  \   'icon': 'LightlineTabFileIcon',
  \ },
  \ }

let s:palette = g:lightline#colorscheme#{g:lightline.colorscheme}#palette

let s:palette.inactive.left = [ ['#81A1C1', 'NONE', 'NONE', 'NONE', 'bold' ] ]
let s:palette.inactive.middle = [ ['#81A1C1', 'NONE', 'NONE', 'NONE', 'bold' ] ]
let s:palette.inactive.right = [ ['#81A1C1', 'NONE', 'NONE', 'NONE', 'bold' ] ]

let s:palette.normal.left = [ ['#81A1C1', 'NONE', 'NONE', 'NONE', 'bold' ] ]
let s:palette.insert.left = [ ['#81A1C1', 'NONE', 'NONE', 'NONE', 'bold' ] ]
let s:palette.visual.left = [ ['#81A1C1', 'NONE', 'NONE', 'NONE', 'bold' ] ]
let s:palette.replace.left = [ ['#81A1C1', 'NONE', 'NONE', 'NONE', 'bold' ] ]

let s:palette.normal.middle = [ ['#81A1C1', 'NONE', 'NONE', 'NONE', 'NONE' ] ]
let s:palette.insert.middle = [ ['#81A1C1', 'NONE', 'NONE', 'NONE', 'NONE' ] ]
let s:palette.visual.middle = [ ['#81A1C1', 'NONE', 'NONE', 'NONE', 'NONE' ] ]
let s:palette.replace.middle = [ ['#81A1C1', 'NONE', 'NONE', 'NONE', 'NONE' ] ]

let s:palette.normal.right = [ ['#81A1C1', 'NONE', 'NONE', 'NONE', 'NONE' ] ]
let s:palette.insert.right = [ ['#81A1C1', 'NONE', 'NONE', 'NONE', 'NONE' ] ]
let s:palette.visual.right = [ ['#81A1C1', 'NONE', 'NONE', 'NONE', 'NONE' ] ]
let s:palette.replace.right = [ ['#81A1C1', 'NONE', 'NONE', 'NONE', 'NONE' ] ]

let s:palette.tabline.tabsel = [ ['#81A1C1', 'NONE', 'NONE', 'NONE', 'bold' ] ]
let s:palette.tabline.left = [ ['#81A1C1', 'NONE', 'NONE', 'NONE', 'NONE' ] ]
let s:palette.tabline.middle = [ ['#81A1C1', 'NONE', 'NONE', 'NONE', 'NONE' ] ]
let s:palette.tabline.right = [ ['#81A1C1', 'NONE', 'NONE', 'NONE', 'NONE' ] ]

let g:lightline#colorscheme#{g:lightline.colorscheme}#palette = lightline#colorscheme#fill(s:palette)
