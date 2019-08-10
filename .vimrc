syntax enable

filetype plugin indent on 

set nocompatible

set encoding=utf-8
set fileencodings=utf-8
set fileformats=unix,mac,dos

set hlsearch
set incsearch
set ignorecase
set smartcase
set nowrapscan

set expandtab
set tabstop=4
set shiftwidth=4
set softtabstop=4

set showtabline=2
set laststatus=2
set showcmd
set showmode

set splitbelow
set splitright

set nobackup
set noswapfile

set hidden

set backspace=indent,eol,start

set number
set ruler

set clipboard+=unnamed,autoselect

set tags+=~/tags

set wildmenu

set shortmess+=I

let g:netrw_banner = 0
let g:netrw_liststyle = 3
let g:netrw_altv = 1
let g:netrw_alto = 1
let g:netrw_list_hide = '.*\.swp$,.*\.swo$,.DS_Store,.*\.pyc$,__pycache__/'
let g:netrw_fastbrowse = 2
"autocmd FileType netrw setl bufhidden=wipe

let g:mapleader = "\<Space>"

inoremap jj <ESC>

nnoremap ; :
nnoremap <Esc><Esc> :nohlsearch<CR>
nnoremap <Leader>w :<C-u>w<CR>
nnoremap <Leader>c :<C-u>setlocal cursorline! cursorcolumn!<CR>
nnoremap <Leader>r :source ~/.vimrc<CR>:nohlsearch<CR>
nnoremap <Leader>t :!ctags -f $HOME/tags -R `pwd`<CR>
