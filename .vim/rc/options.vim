set encoding=utf-8
set fileencodings=utf-8
set fileformats=unix,mac,dos

set hlsearch
set incsearch
set ignorecase
set smartcase
set nowrapscan

set tabstop=8
set shiftwidth=2
set softtabstop=2
set expandtab
set nosmarttab
set autoindent
set smartindent

set wrap
set textwidth=0
set formatoptions+=n

set laststatus=2
set showtabline=2
set showcmd
set showmode
set modeline

set splitbelow
set splitright

set ruler
set rulerformat=%m%r%=%c\ %p%%\ (%l/%L)

set foldmethod=indent
set foldlevel=1
set foldnestmax=2

set backup
set writebackup
set backupdir=$HOME/.vim/backup
set directory=$HOME/.vim/swap
set undofile
set undodir=$HOME/.vim/undo
set viminfo+=n$HOME/.vim/viminfo

set wildmenu
set wildmode=full

"helptags ~/.vim/bundle/vimdoc-ja/doc
set runtimepath+=$HOME/.vim/bundle/vimdoc-ja
set helplang=ja,en

set whichwrap=b,s,h,l,<,>,[,]
set ttyfast
set lazyredraw
set number
set listchars=tab:>-,trail:-,nbsp:%,extends:>,precedes:<,eol:<
set confirm
set hidden
set backspace=indent,eol,start
set clipboard+=unnamed,autoselect
set tags+=$HOME/.ctags.d/tags
set timeout timeoutlen=1000 ttimeoutlen=1
set shortmess+=I
set history=99
set autoread
set sessionoptions=blank,buffers,curdir,folds,help,options,tabpages,winsize,terminal
set termwinkey=<C-w>

let g:netrw_banner = 0
let g:netrw_liststyle = 3
let g:netrw_altfile = 1
let g:netrw_altv = 1
let g:netrw_alto = 1
let g:netrw_fastbrowse = 0
let g:netrw_hide = 1
let g:netrw_list_hide = netrw_gitignore#Hide()
let g:netrw_sizestyle = 'H'
let g:netrw_menu = 0
let g:netrw_bufsettings = 'noma nomod nowrap ro nobl'
let g:netrw_preview = 1
let g:netrw_winsize = 50

let g:mapleader = "\<Space>"
