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
tnoremap <C-w>: <C-w>;
tnoremap <C-w>; <C-w>:
tnoremap <C-w>q; <C-w>:<C-f>

nnoremap <silent> <C-l> :<C-u>nohlsearch<CR><C-l>

" vim-plug
" install vim-plug
let plug_install = 0

let autoload_plug_path = stdpath('data') . '/autoload/plug.vim'

if !filereadable(autoload_plug_path)
  silent execute '!curl -fL --create-dirs -o ' . autoload_plug_path .
    \ ' https://raw.github.com/junegunn/vim-plug/master/plug.vim'
  "autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
  execute 'source ' . fnameescape(autoload_plug_path)
  let plug_install = 1
endif

unlet autoload_plug_path

" plugins
call plug#begin(stdpath('config') . '/plugins')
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
"Plug 'delphinus/vim-firestore'
"Plug 'styled-components/vim-styled-components', { 'branch': 'main' }

" others
Plug 'thinca/vim-quickrun'
Plug 'tpope/vim-obsession'
"Plug 'hrsh7th/vim-vsnip'
"Plug 'hrsh7th/vim-vsnip-integ'
"Plug 'mattn/vim-sonictemplate'

"Plug 'vim-jp/vimdoc-ja'
call plug#end()

if plug_install
  PlugInstall --sync
endif

unlet plug_install

set secure
