syntax enable

filetype plugin indent on 

set nocompatible

set confirm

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

set history=99

set autoread

let g:netrw_banner = 0
let g:netrw_liststyle = 3
let g:netrw_altv = 1
let g:netrw_alto = 1
let g:netrw_list_hide = '.*\.swp$,.*\.swo$,.DS_Store,.*\.pyc$,__pycache__/'
let g:netrw_fastbrowse = 2

let g:mapleader = "\<Space>"

inoremap jj <ESC>

nnoremap ; :

nnoremap <Esc><Esc> :<C-u>nohlsearch<CR>

nnoremap <silent> <Leader>ev :<C-u>edit $MYVIMRC<CR>
nnoremap <silent> <Leader>rv :<C-u>source $MYVIMRC<CR>:<C-u>nohlsearch<CR>

nnoremap <Leader>rt :<C-u>!ctags -f $HOME/tags `pwd`<CR><CR>

nnoremap <Leader>w :<C-u>w<CR>
nnoremap <Leader>q :<C-u>q<CR>
nnoremap <Leader>l :<C-u>setlocal cursorline! cursorcolumn!<CR>
