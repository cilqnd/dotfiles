set nocompatible
syntax enable
filetype plugin indent on 

set encoding=utf-8
set fileencodings=utf-8

set hlsearch
set incsearch
set ignorecase
set smartcase
set wrapscan

set expandtab
set tabstop=4
set shiftwidth=4
set softtabstop=4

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

let g:netrw_banner = 0
let g:netrw_liststyle = 3
let g:netrw_altv = 1
let g:netrw_alto = 1
let g:netrw_list_hide = '.*\.swp$,.*\.swo$,.DS_Store,.*\.pyc$,__pycache__/'

let g:mapleader = "\<Space>"

inoremap jj <ESC>

nnoremap ; :
nnoremap <Leader>w :w<CR>
nnoremap <Esc><Esc> :nohlsearch<CR>
nnoremap <Leader>c :<C-u>setlocal cursorline! cursorcolumn!<CR>

" let g:netrw_bufsettings = 'cursorline noma nomod number nobl nowrap ro'
" let g:netrw_bufsettings = 'noma nomod number nobl nowrap ro'
" autocmd FileType netrw setl bufhidden=wipe
 
"set wrap
"set visualbell
"set ttyfast
"set ttyscroll=3
"set fileformats=unix,mac,dos
"set autoread
"set autowrite
"set textwidth=0
"set antialias
"set lazyredraw
"set completeopt=menu,menuone
"set pumheight=10
"set ambiwidth=double
"set history=10000
 
"au BufReadPost * if line("'\"") > 1 && line("'\"") <= line("$") | exe "normal! g`\""
 
"set showmatch
 
" set relativenumber number
 
"set showtabline=2
"set title
 
"autocmd FileType * setlocal formatoptions-=ro
"
"highlight Pmenu guibg=#666666
"highlight PmenuSel guibg=#8cd0d3 guifg=#666666
"highlight PmenuSbar guibg=#333333
"
"set pastetoggle=<F2>
 
"nnoremap <C-]> g<C-]>
"
"set wildmenu
"set wildmode=list:full
"
"set foldmethod=indent
"set foldlevel=1
"set foldnestmax=2
"
"set helplang=ja,en
