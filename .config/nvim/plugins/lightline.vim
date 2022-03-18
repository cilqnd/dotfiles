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

function! LightLineLSPNoDiagnostic() abort
  let l:counts = lsp#get_buffer_diagnostics_counts()

  if l:counts.error == 0 && l:counts.warning == 0 && l:counts.information == 0 && l:counts.hint == 0
    return '  '
  endif

  return ''
endfunction

function! LightLineLSPErrors() abort
  let l:counts = lsp#get_buffer_diagnostics_counts()
  return l:counts.error == 0 ? '' : printf('  %d ', l:counts.error)
endfunction

function! LightLineLSPWarnings() abort
  let l:counts = lsp#get_buffer_diagnostics_counts()
  return l:counts.warning == 0 ? '' : printf('  %d ', l:counts.warning)
endfunction

function! LightLineLSPHints() abort
  let l:counts = lsp#get_buffer_diagnostics_counts()
  return l:counts.hint == 0 ? '' : printf('  %d ', l:counts.hint)
endfunction

function! LightLineLSPInformations() abort
  let l:counts = lsp#get_buffer_diagnostics_counts()
  return l:counts.information == 0 ? '' : printf('  %d ', l:counts.information)
endfunction

function! LeftHalfCircle() abort
  return ''
endfunction

function! PixelatedSquares() abort
  return ' '
endfunction

function! InactiveMode() abort
  return 'INACTIVE'
endfunction

let g:lightline = {
  \ 'colorscheme': 'nord',
  \ 'separator': {
  \   'left': '',
  \   'middle': '',
  \   'right': '',
  \ },
  \ 'subseparator': {
  \   'left': '',
  \   'middle': '',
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
  \     ['leftHalfCircle'],
  \     ['mode', 'paste', 'skkmode'],
  \     ['pixelatedSquares'],
  \     ['readonly', 'filename', 'modified'],
  \     ['lspErrors'],
  \     ['lspWarnings'],
  \     ['lspHints'],
  \     ['lspInformations'],
  \     ['lspNoDiagnostic'],
  \   ],
  \   'middle': [],
  \   'right': [['lineinfo', 'percent', 'fileencoding', 'filetype']],
  \ },
  \ 'inactive': {
  \   'left': [
  \     ['leftHalfCircle'],
  \     ['inactiveMode'],
  \     ['pixelatedSquares'],
  \     ['filename'],
  \     ['modified'],
  \   ],
  \   'middle': [],
  \   'right': [],
  \ },
  \ 'component_type': {
  \   'leftHalfCircle': 'raw',
  \   'pixelatedSquares': 'raw',
  \   'lspNoDiagnostic': 'raw',
  \   'lspErrors': 'raw',
  \   'lspWarnings': 'raw',
  \   'lspHints': 'raw',
  \   'lspInformations': 'raw',
  \ },
  \ 'component_function': {
  \   'lspNoDiagnostic': 'LightLineLSPNoDiagnostic',
  \   'lspErrors': 'LightLineLSPErrors',
  \   'lspWarnings': 'LightLineLSPWarnings',
  \   'lspHints': 'LightLineLSPHints',
  \   'lspInformations': 'LightLineLSPInformations',
  \   'skkmode': 'SkkMode',
  \   'filetype': 'LightlineFiletype',
  \   'fileformat': 'LightlineFileformat',
  \   'icon': 'LightlineFileformatIcon',
  \   'leftHalfCircle': 'LeftHalfCircle',
  \   'pixelatedSquares': 'PixelatedSquares',
  \   'inactiveMode': 'InactiveMode',
  \ },
  \ 'tab_component_function': {
  \   'icon': 'LightlineTabFileIcon',
  \ },
  \ }

let s:palette = g:lightline#colorscheme#{g:lightline.colorscheme}#palette

let s:palette.normal.left = [
\  ['#81A1C1', '#2e3440', 'bold'],
\  ['#2e3440', '#81A1C1', 'bold'],
\  ['#81A1C1', '#2e3440', 'bold'],
\  ['#81A1C1', 'NONE', 'bold'],
\  ['#bf616a', '#2e3440', 'bold'],
\  ['#ebcb8b', '#2e3440', 'bold'],
\  ['#a3be8c', '#2e3440', 'bold'],
\  ['#81a1c1', '#2e3440', 'bold'],
\]
let s:palette.normal.middle = [ ['#81A1C1', 'NONE', 'NONE' ] ]
let s:palette.normal.right = [ ['#81A1C1', 'NONE', 'NONE' ] ]
let s:palette.normal.error = [ ['#81A1C1', 'NONE', 'NONE' ] ]
let s:palette.normal.warning = [ ['#81A1C1', 'NONE', 'NONE' ] ]

let s:palette.insert.left = [
\  ['#81A1C1', '#2e3440', 'bold'],
\  ['#2e3440', '#81A1C1', 'bold'],
\  ['#81A1C1', '#2e3440', 'bold'],
\  ['#81A1C1', 'NONE', 'bold'],
\  ['#bf616a', '#2e3440', 'bold'],
\  ['#ebcb8b', '#2e3440', 'bold'],
\  ['#a3be8c', '#2e3440', 'bold'],
\  ['#81a1c1', '#2e3440', 'bold'],
\]
let s:palette.insert.middle = [ ['#81A1C1', 'NONE', 'NONE' ] ]
let s:palette.insert.right = [ ['#81A1C1', 'NONE', 'NONE' ] ]

let s:palette.visual.left = [
\  ['#81A1C1', '#2e3440', 'bold'],
\  ['#2e3440', '#81A1C1', 'bold'],
\  ['#81A1C1', '#2e3440', 'bold'],
\  ['#81A1C1', 'NONE', 'bold'],
\  ['#bf616a', '#2e3440', 'bold'],
\  ['#ebcb8b', '#2e3440', 'bold'],
\  ['#a3be8c', '#2e3440', 'bold'],
\  ['#81a1c1', '#2e3440', 'bold'],
\]
let s:palette.visual.middle = [ ['#81A1C1', 'NONE', 'NONE' ] ]
let s:palette.visual.right = [ ['#81A1C1', 'NONE', 'NONE' ] ]

let s:palette.replace.left = [
\  ['#81A1C1', '#2e3440', 'bold'],
\  ['#2e3440', '#81A1C1', 'bold'],
\  ['#81A1C1', '#2e3440', 'bold'],
\  ['#81A1C1', 'NONE', 'bold'],
\  ['#bf616a', '#2e3440', 'bold'],
\  ['#ebcb8b', '#2e3440', 'bold'],
\  ['#a3be8c', '#2e3440', 'bold'],
\  ['#81a1c1', '#2e3440', 'bold'],
\]
let s:palette.replace.middle = [ ['#81A1C1', 'NONE', 'NONE' ] ]
let s:palette.replace.right = [ ['#81A1C1', 'NONE', 'NONE' ] ]

let s:palette.inactive.left = [
\  ['#4d6073', '#2e3440'],
\  ['#2e3440', '#4d6073', 'bold'],
\  ['#4d6073', '#2e3440'],
\]
let s:palette.inactive.middle = [ ['#81A1C1', 'NONE', 'NONE'] ]
let s:palette.inactive.right = [ ['#81A1C1', 'NONE', 'NONE'] ]

let s:palette.tabline.tabsel = [ ['#2e3440', '#81A1C1', 'bold'] ]
let s:palette.tabline.left = [ ['#81A1C1', 'NONE'] ]
let s:palette.tabline.middle = [ ['#81A1C1', 'NONE', 'NONE'] ]
let s:palette.tabline.right = [ ['#81A1C1', 'NONE', 'NONE'] ]

let g:lightline#colorscheme#{g:lightline.colorscheme}#palette = lightline#colorscheme#fill(s:palette)

augroup LightlineOnLsp
  autocmd!
  autocmd User lsp_diagnostics_updated call lightline#update()
augroup END
