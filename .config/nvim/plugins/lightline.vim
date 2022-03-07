UsePlugin 'lightline.vim'

function! GitStatus()
  if !IsPlugged('vim-gitgutter')
    return ''
  endif

  let [a,m,r] = GitGutterGetHunkSummary()
  return printf('+%d ~%d -%d', a, m, r)
endfunction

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

  return winwidth(0) > 70 ? (strlen(&filetype) ? &filetype . ' ' . WebDevIconsGetFileTypeSymbol() : 'no ft') : ''
endfunction

function! LightlineFiletypeIcon()
  if !IsPlugged('vim-devicons')
    return ''
  endif

  return winwidth(0) > 70 ? (strlen(&filetype) ? WebDevIconsGetFileTypeSymbol() : 'no ft') : ''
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
  \   'active': ['tabnum', 'filename', 'icon', 'modified'],
  \   'inactive': ['tabnum', 'filename', 'icon', 'modified'],
  \ },
  \ 'active': {
  \   'left': [
  \     ['mode', 'paste', 'skkmode'],
  \     ['readonly', 'filename', 'modified'],
  \     ['gitStatus'],
  \   ],
  \   'right': [
  \     ['lineinfo'],
  \     ['percent'],
  \     ['fileformat', 'fileencoding', 'filetype'],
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
  \   'gitStatus': 'GitStatus',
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
let s:palette.normal.middle = [ ['NONE', 'NONE', 'NONE', 'NONE'] ]
let s:palette.inactive.middle = s:palette.normal.middle
let s:palette.tabline.middle = s:palette.normal.middle

let g:lightline#colorscheme#{g:lightline.colorscheme}#palette = lightline#colorscheme#fill(s:palette)
