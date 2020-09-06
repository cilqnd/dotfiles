" Encoding {{{
set encoding=utf-8
set termencoding=utf-8
set fileencoding=utf-8
set fileencodings=utf-8
scriptencoding utf-8
set fileformats=unix,mac,dos
" }}}

" Search {{{
set hlsearch
set incsearch
set ignorecase
set smartcase
set wrapscan
" }}}

" Tab {{{
set tabstop=2
set shiftwidth=2
set softtabstop=2
set expandtab
set autoindent
set smarttab
set smartindent
set shiftround
" }}}

" Fold {{{
"set nofoldenable
"set foldmethod=indent
"set foldmethod=marker
"set foldmarker={{{,}}}
"set foldlevel=0
"set foldlevel=1
"set foldnestmax=2
"set foldcolumn=2
" }}}

" Backup {{{
set backup
set writebackup
set backupdir=$XDG_CONFIG_HOME/nvim/tmp/backup
set directory=$XDG_CONFIG_HOME/nvim/tmp/swap
set undofile
set undodir=$XDG_CONFIG_HOME/nvim/tmp/undo
set undolevels=1000
set undoreload=10000
set viminfo& viminfo+=n$XDG_CONFIG_HOME/nvim/tmp/viminfo
set updatetime=100
"set patchmode=.orig
" }}}

" Wildmenu {{{
set wildcharm=<C-z>
set wildmenu
set wildmode=full
set wildignorecase
set wildoptions=tagfile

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
set wildignore+=*/nvim/pack/*,*/nvim/tmp/undo/*
set wildignore+=viminfo,*~,*.tmp,*.un~,*.swp,*.swo,*.swn,*.orig,.netrwhist
" }}}
" Ctags {{{
set wildignore+=.tags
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
" }}}

" Session {{{
set sessionoptions& sessionoptions+=resize
" }}}

" Terminal {{{
"set termwinkey=<C-w> " neovimだとtermkey
set termguicolors
" }}}

" Window {{{
set nonumber
set splitbelow
set splitright
set equalalways
set fillchars& fillchars+=vert:\ ,fold:-,diff:-
" }}}

" Cmd window {{{
set cmdwinheight=5
set noimcmdline
" }}}

" Match {{{
set showmatch
set matchtime=1
" }}}

" Design {{{
set ambiwidth=double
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
set listchars=tab:>-,trail:-,nbsp:%,extends:>,precedes:<,eol:<
set signcolumn=number
set display=lastline,uhex
" }}}

" Mouse {{{
" set ttymouse=xterm2
set mouse=a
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
set tags=./.tags,.tags;
" }}}

" Diff {{{
set diffopt& diffopt+=algorithm:histogram,indent-heuristic
" }}}

" Timeout {{{
set timeout
set timeoutlen=2000
set ttimeoutlen=50
" }}}

" Cursor {{{
let &t_SI .= "\e[6 q"
let &t_EI .= "\e[2 q"
let &t_SR .= "\e[4 q"
" }}}

" Others {{{
set background=dark
set whichwrap=b,s,h,l,<,>,[,]
set ttyfast
set lazyredraw
set confirm
set backspace=2
set clipboard& clipboard+=unnamed
set history=100
set virtualedit& virtualedit+=block
set synmaxcol=256
set nojoinspaces
"set breakindent
"set breakindentopt=shift:-4
set spelllang& spelllang+=cjk
"set autochdir
set helplang=ja,en
" }}}

"let g:tex_fast= ""
"syntax sync minlines=500
"set redrawtime=10000

" vim: foldmethod=marker
