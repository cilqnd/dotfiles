" base mappings
let g:mapleader = "\<Space>"
let g:maplocalleader = ","

inoremap jj <ESC>
onoremap jj <ESC>
cnoremap <expr> j getcmdline()[getcmdpos()-2] ==# 'j' ? "\<BS>\<C-c>" : 'j'

inoremap j<Space> j
onoremap j<Space> j

nnoremap : ;
nnoremap ; :
nnoremap q; q:
vnoremap : ;
vnoremap ; :
vnoremap q; q:
"tnoremap <C-w>: <C-w>;
"tnoremap <C-w>; <C-w>:
"tnoremap <C-w>q; <C-w>:<C-f>

nnoremap <silent> <C-l> :<C-u>nohlsearch<CR><C-l>

" base options
set ignorecase
set clipboard& clipboard+=unnamed
set shortmess& shortmess+=I

" vim-plug
" install vim-plug
let autoload_plug_path = stdpath('config') . '/autoload/plug.vim'

if !filereadable(autoload_plug_path)
  silent execute '!curl -fL --create-dirs -o ' . autoload_plug_path .
    \ ' https://raw.github.com/junegunn/vim-plug/master/plug.vim'
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

unlet autoload_plug_path

" plugins
call plug#begin(stdpath('config') . '/plugged')
" essential plugins
Plug 'iberianpig/ranger-explorer.vim'
Plug 'iberianpig/tig-explorer.vim'
Plug 'rbgrouleff/bclose.vim' "ranger-explorer, tig-explorerの依存

" vim-lsp
Plug 'mattn/vim-lsp-settings'
Plug 'prabirshrestha/async.vim'
Plug 'prabirshrestha/asyncomplete.vim'
Plug 'prabirshrestha/asyncomplete-buffer.vim'
Plug 'prabirshrestha/asyncomplete-lsp.vim'
Plug 'prabirshrestha/vim-lsp'

" colorsheme
Plug 'sheerun/vim-polyglot'
"Plug 'delphinus/vim-firestore'
"Plug 'styled-components/vim-styled-components', { 'branch': 'main' }

" others
"Plug 'thinca/vim-quickrun'
"Plug 'tpope/vim-obsession'
"Plug 'hrsh7th/vim-vsnip'
"Plug 'hrsh7th/vim-vsnip-integ'
"Plug 'mattn/vim-sonictemplate'

"Plug 'vim-jp/vimdoc-ja'
call plug#end()

" vim-lsp
nnoremap [lsp] <Nop>
nmap <Leader>l [lsp]

function! s:on_lsp_buffer_enabled() abort
  setlocal omnifunc=lsp#complete

  if exists('+tagfunc') | setlocal tagfunc=lsp#tagfunc | endif

  nmap <buffer> [lsp]<f2> <Plug>(lsp-rename)
  nmap <buffer> [lsp]c    <Plug>(lsp-code-action)
  nmap <buffer> [lsp]h    <Plug>(lsp-hover)
  nmap <buffer> [lsp]r    <Plug>(lsp-references)
  nmap <buffer> [lsp]dc   <Plug>(lsp-declaration)
  nmap <buffer> [lsp]df   <Plug>(lsp-definition)
  nmap <buffer> [lsp]dd   <Plug>(lsp-document-diagnostics)
  nmap <buffer> [lsp]i    <Plug>(lsp-implementation)
  nmap <buffer> [lsp]t    <Plug>(lsp-type-definition)
  nmap <buffer> [lsp]n    <Plug>(lsp-next-diagnostic)
  nmap <buffer> [lsp]p    <Plug>(lsp-previous-diagnostic)
endfunction

augroup Lsp
  autocmd!
  autocmd User lsp_buffer_enabled call s:on_lsp_buffer_enabled()
augroup END

let g:asyncomplete_auto_completeopt = 1
let g:asyncomplete_auto_popup = 1
let g:asyncomplete_popup_delay = 30

let g:lsp_diagnostics_echo_cursor = 1
let g:lsp_diagnostics_echo_delay = 200
let g:lsp_diagnostics_enabled = 1
let g:lsp_diagnostics_float_cursor = 1
let g:lsp_diagnostics_float_delay = 200
let g:lsp_highlight_references_enabled = 0
"let g:lsp_log_file = expand('~/vim-lsp.log')
let g:lsp_log_verbose = 1
let g:lsp_semantic_enable = 1
let g:lsp_settings_filetype_javascript = ['typescript-language-server', 'eslint-language-server']
let g:lsp_settings_filetype_javascriptreact = ['typescript-language-server', 'eslint-language-server']
let g:lsp_settings_filetype_typescript = ['typescript-language-server', 'eslint-language-server']
let g:lsp_settings_filetype_typescriptreact = ['typescript-language-server', 'eslint-language-server']
let g:lsp_signs_error = {'text': '💩'}
let g:lsp_signs_warning = {'text': '🤔'}
let g:lsp_signs_information = {'text': '📘'}
let g:lsp_signs_hint = {'text': '❓'}
let g:lsp_text_edit_enabled = 1

" ranger-explorer
nnoremap [ranger] <Nop>
nmap <Leader>r [ranger]

nnoremap <silent> [ranger]r :RangerOpenCurrentDir<CR>
nnoremap <silent> [ranger]p :RangerOpenProjectRootDir<CR>

" tig-explorer
nnoremap [tig] <Nop>
nmap <Leader>t [tig]

nnoremap <silent> [tig]t :Tig<CR>
nnoremap <silent> [tig]s :TigStatus<CR>

set secure
