if !IsPlugged('lightline.vim')
  finish
endif

function! SkkMode()
  if !IsPlugged('eskk.vim') || !eskk#is_enabled()
    return ''
  endif

  let statusline = eskk#statusline()

  let mode = matchstr(statusline, '\[eskk:\(\zs.*\ze\)\]')

  " let mode_for_statusline = '[' . mode . ']'
  let mode_for_statusline = mode

  return mode_for_statusline
endfunction

let g:lightline = {
  \ 'colorscheme': 'nord',
  \ 'separator': { 'left': '', 'right': '' },
  \ 'subseparator': { 'left': '', 'right': '' },
  \ 'tabline': { 'right': [] },
  \ 'active': {
  \   'left': [
  \     ['mode', 'paste', 'skkmode'],
  \     ['readonly', 'filename', 'modified'],
  \   ],
  \   'right': [
  \     ['lineinfo'],
  \     ['percent'],
  \     ['fileformat', 'fileencoding', 'filetype'],
  \   ],
  \ },
  \ 'component_function': {
  \   'skkmode': 'SkkMode',
  \ },
  \ }

let s:palette = g:lightline#colorscheme#{g:lightline.colorscheme}#palette
let s:palette.normal.middle = [ ['NONE', 'NONE', 'NONE', 'NONE'] ]
let s:palette.inactive.middle = s:palette.normal.middle
let s:palette.tabline.middle = s:palette.normal.middle

let g:lightline#colorscheme#{g:lightline.colorscheme}#palette = lightline#colorscheme#fill(s:palette)
