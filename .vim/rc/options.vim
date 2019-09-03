" Encoding {{{
set encoding=utf-8
set fileencodings=utf-8
set fileformats=unix,mac,dos
scriptencoding utf-8
" }}}

" Search {{{
set hlsearch
set incsearch
set ignorecase
set smartcase
set wrapscan
" }}}

" Tab {{{
set tabstop=4
set shiftwidth=2
set softtabstop=2
set expandtab
set nosmarttab
set autoindent
set smartindent
" }}}

" Fold {{{
set nofoldenable
set foldmethod=indent
set foldlevel=0
"set foldlevel=1
"set foldnestmax=2
"set foldcolumn=2
" }}}

" Backup {{{
set backup
set writebackup
set backupdir=$HOME/.vim/backup
set directory=$HOME/.vim/swap
set undofile
set undodir=$HOME/.vim/undo
set viminfo&
set viminfo+=n$HOME/.vim/viminfo
set patchmode=.orig
" }}}

" Wildmenu {{{
set wildcharm=<C-z>
set wildmenu
set wildmode=full
"set wildmode=list,full
"set wildmode=longest,full
set wildignorecase

" Git {{{
set wildignore&
set wildignore+=*/.git/*
" }}}
" Node {{{
set wildignore+=*/node_modules/*
" }}}
" Mac {{{
set wildignore+=.DS_Store
" }}}
" Vim {{{
set wildignore+=*/.vim/pack/*,*/.vim/undo/*,*/.vim/sessions/*
set wildignore+=viminfo,*~,*.tmp,*.un~,*.swp,*.swo,*.swn,*.orig,.netrwhist
" }}}
" Ctags {{{
set wildignore+=tags
" }}}

" }}}

" Bell {{{
set visualbell
"set errorbells
"set belloff=all
" }}}

" Completion {{{
set pumheight=10
"set pumwidth=15
set completeopt&
set completeopt+=menuone,longest,preview
" }}}

" Buffer {{{
set path=.,,**
set autoread
set autowrite
set hidden
set switchbuf=useopen,usetab
" }}}

" Session {{{
set sessionoptions&
set sessionoptions+=resize
" }}}

" Terminal {{{
set termwinkey=<C-w>
set termguicolors
" }}}

" Window {{{
"set number
set splitbelow
set splitright
set noequalalways
set fillchars&
set fillchars+=vert:\ ,fold:-,diff:-
"set fillchars+=vert:\│
"set fillchars+=vert:\|
"set fillchars+=stl:^,stlnc:=,vert:\ ,fold:-,diff:-
" }}}

" Design {{{
set wrap
set textwidth=0
set laststatus=2
"set statusline=%a%n%w%q%h%t%y%m%r%=%c\ %p%%\ (%l/%L)
"set statusline=%<%f%=\ [%1*%M%*%n%R%H]\ %-19(%3l,%02c%03V%)%O'%02b'
set showtabline=2
set showcmd
"set cmdheight=2
set showmode
set modeline
set ruler
set rulerformat=%m%r%=%c\ (%l/%L)\ %p%%
set showmatch
set listchars=tab:>-,trail:-,nbsp:%,extends:>,precedes:<,eol:<
set signcolumn=auto
set display=uhex
" }}}

" Short Message {{{
set shortmess&
set shortmess+=I
" }}}

" Scroll {{{
set nostartofline
"set scrolloff=3
" }}}

" Grep {{{
set grepprg=rg\ --vimgrep\ --no-heading\ --hidden\ --ignore-file\ ~/.gitconfig.d/.gitignore\ --glob\ '!.git'
set grepformat=%f:%l:%c:%m
" }}}

" Ctags {{{
"set tags&
set tags=./tags,tags;
" }}}

" Diff {{{
set diffopt&
set diffopt+=algorithm:histogram,indent-heuristic
" }}}

" Timeout {{{
set timeout
set timeoutlen=1000
set ttimeoutlen=1
" }}}

" Others {{{
set whichwrap=b,s,h,l,<,>,[,]
set ttyfast
set lazyredraw
set confirm
set backspace=indent,eol,start
set clipboard&
set clipboard+=unnamed,autoselect
set history=100
set virtualedit&
set virtualedit+=block
" }}}

" Netrw {{{
let g:netrw_banner = 0
let g:netrw_liststyle = 3
let g:netrw_altfile = 1
let g:netrw_altv = 1
let g:netrw_alto = 1
let g:netrw_fastbrowse = 0
"let g:netrw_bufsettings = 'noma nomod nowrap ro nobl'
"let g:netrw_hide = 1
let g:netrw_list_hide = netrw_gitignore#Hide('.gitconfig.d/.gitignore')
let g:netrw_sizestyle = 'H'
let g:netrw_menu = 0
let g:netrw_preview = 1
let g:netrw_winsize = 50
let g:netrw_special_syntax = 1
" }}}

" Leader {{{
" Space, ,, s, t, m
let g:mapleader = "\<Space>"
"let g:maplocalleader = ','
" }}}

" vim: foldmethod=marker
