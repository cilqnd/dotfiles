let autoload_plug_path = stdpath('config') . '/autoload/plug.vim'

if !filereadable(autoload_plug_path)
  silent execute '!curl -fL --create-dirs -o ' . autoload_plug_path .
    \ ' https://raw.github.com/junegunn/vim-plug/master/plug.vim'
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

unlet autoload_plug_path

call plug#begin(stdpath('config') . '/plugged')
" essential plugins
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'iberianpig/ranger-explorer.vim'
Plug 'iberianpig/tig-explorer.vim'
Plug 'rbgrouleff/bclose.vim'

" lsp
Plug 'mattn/vim-lsp-settings'
Plug 'prabirshrestha/async.vim'
Plug 'prabirshrestha/asyncomplete.vim'
Plug 'prabirshrestha/asyncomplete-buffer.vim'
Plug 'prabirshrestha/asyncomplete-lsp.vim'
Plug 'prabirshrestha/vim-lsp'

" syntax highlight
Plug 'sheerun/vim-polyglot'
"Plug 'delphinus/vim-firestore'
"Plug 'styled-components/vim-styled-components', { 'branch': 'main' }

" colorscheme
Plug 'cocopon/iceberg.vim'

" status and tabline
Plug 'itchyny/lightline.vim'

" snippet
Plug 'hrsh7th/vim-vsnip'
Plug 'hrsh7th/vim-vsnip-integ'

" others
Plug 'airblade/vim-gitgutter'
Plug 'easymotion/vim-easymotion'
Plug 'jacquesbh/vim-showmarks'
Plug 'thinca/vim-quickrun'
Plug 'tpope/vim-fugitive'
"Plug 'junegunn/goyo.vim'
"Plug 'mattn/vim-sonictemplate'
"Plug 'tpope/vim-obsession'
"Plug 'vim-jp/vimdoc-ja'
call plug#end()
