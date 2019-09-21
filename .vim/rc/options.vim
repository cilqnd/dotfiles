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
set shiftwidth=4
set softtabstop=4
set expandtab
set smarttab
set autoindent
"set smartindent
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
set undolevels=1000
set undoreload=10000
set viminfo& viminfo+=n$HOME/.vim/viminfo
"set patchmode=.orig
" }}}

" Wildmenu {{{
set wildcharm=<C-z>
set wildmenu
set wildmode=full
"set wildmode=list,full
"set wildmode=longest,full
set wildignorecase

" Git {{{
set wildignore& wildignore+=*/.git/*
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
set completeopt& completeopt+=menuone,longest,preview
" }}}

" Buffer {{{
set path=.,,**
set autoread
set autowrite
set hidden
set switchbuf=useopen
"set switchbuf=useopen,usetab
" }}}

" Session {{{
set sessionoptions& sessionoptions+=resize
" }}}

" Terminal {{{
set termwinkey=<C-w>
set termguicolors
" }}}

" Window {{{
set nonumber
set splitbelow
set splitright
set noequalalways
"set fillchars& fillchars+=vert:\ ,fold:-,diff:-
set fillchars& fillchars+=vert:\│,fold:-,diff:-
"set fillchars+=vert:\│
"set fillchars+=vert:\|
"set fillchars+=stl:^,stlnc:=,vert:\ ,fold:-,diff:-
" }}}

" Match {{{
set showmatch
set matchtime=1
" }}}

" Design {{{
set wrap
set textwidth=0
set laststatus=2
set statusline=%!StatusLine('')
set showtabline=2
set showcmd
set cmdheight=2
set showmode
set modeline
set ruler
"set rulerformat=%m%r%=%c\ (%l/%L)\ %p%%
set listchars=tab:>-,trail:-,nbsp:%,extends:>,precedes:<,eol:<
set signcolumn=auto
set display=lastline,uhex
" }}}

" Short Message {{{
set shortmess& shortmess+=I
" }}}

" Scroll {{{
set nostartofline
"set scrolloff=999
" }}}

" Grep {{{
if executable('rg')
    set grepprg=rg\ --vimgrep\ --no-heading\ --hidden\ --ignore-file\ ~/.gitconfig.d/.gitignore\ --glob\ '!.git'
    set grepformat=%f:%l:%c:%m
endif
" }}}

" Ctags {{{
"set tags&
set tags=./tags,tags;
" }}}

" Diff {{{
set diffopt& diffopt+=algorithm:histogram,indent-heuristic
" }}}

" Timeout {{{
set timeout
set timeoutlen=2000
set ttimeoutlen=50
" }}}

" Others {{{
"set background=dark
set whichwrap=b,s,h,l,<,>,[,]
set ttyfast
set lazyredraw
set confirm
set backspace=2
set clipboard& clipboard+=unnamed,autoselect
set history=100
set virtualedit& virtualedit+=block
set synmaxcol=256
set nojoinspaces
" }}}

"set noshowmode
"set noruler
"set laststatus=0
"set noshowcmd
"set cmdheight=1

" Netrw {{{
let g:netrw_banner = 0
let g:netrw_liststyle = 0
let g:netrw_preview = 1
let g:netrw_altfile = 1
" splitright, splitbelowを有効にしているため、preview時にnetrw_altv, netrw_altoを有効にすると逆になる？
let g:netrw_altv = 1
let g:netrw_alto = 1
let g:netrw_fastbrowse = 0
let g:netrw_hide = 1
let g:netrw_list_hide = netrw_gitignore#Hide($HOME . '/.gitconfig.d/.gitignore')
let g:netrw_sizestyle = 'H'
let g:netrw_menu = 0
"let g:netrw_winsize = 50
let g:netrw_special_syntax = 1
"let g:netrw_bufsettings = 'noma nomod nowrap ro nobl'
" }}}

" Leader {{{
" Space, ,, s, t, m
let g:mapleader = "\<Space>"
"let g:maplocalleader = ','
" }}}

" vim: foldmethod=marker
