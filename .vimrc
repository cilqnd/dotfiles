syntax enable
filetype plugin indent on
set nocompatible

" colorscheme desert

set encoding=utf-8
set termencoding=utf-8
set fileencoding=utf-8
set fileencodings=utf-8
scriptencoding utf-8
set fileformats=unix,mac,dos

set backup
set writebackup
set backupdir=$HOME/.vim/tmp/backup
set directory=$HOME/.vim/tmp/swap
set undofile
set undodir=$HOME/.vim/tmp/undo
set undolevels=1000
set undoreload=10000
set viminfo& viminfo+=n$HOME/.vim/tmp/viminfo

set ignorecase
set clipboard& clipboard+=unnamed
set cmdheight=2
set confirm
set grepformat=%f:%l:%c:%m
set grepprg=rg\ --vimgrep\ --no-heading\ --color=never\ --ignore-file=$XDG_CONFIG_HOME/git/.gitignore
set hidden
set mouse=a
set number
" set noshowmode
set pumheight=10
set scrolloff=3
set shortmess& shortmess+=I
set showmatch
set signcolumn=number
set smartcase
set splitbelow
set splitright
set timeoutlen=1500
set undofile
set updatetime=300

set hlsearch
set incsearch
set confirm
set autoread
set autowrite

let g:mapleader = "\<Space>"
let g:maplocalleader = ","

nnoremap Q <Nop>
nnoremap ZQ <Nop>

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
tnoremap <ESC> <C-\><C-n>

nnoremap <silent> <C-l> :<C-u>nohlsearch<CR><C-l>

nnoremap n nzz
nnoremap N Nzz
nnoremap * *Nzz
nnoremap # #Nzz
nnoremap g* g*Nzz
nnoremap g# g#Nzz

nnoremap [q :cprevious<CR>zz
nnoremap ]q :cnext<CR>zz

nnoremap [l :lprevious<CR>zz
nnoremap ]l :lnext<CR>zz

nnoremap [b :bprevious<CR>
nnoremap ]b :bnext<CR>

nnoremap x "_x
vnoremap x "_x

nnoremap [vim] <Nop>
nmap <Leader>v [vim]

nnoremap <silent> [vim]s :source $MYVIMRC<CR>

augroup AutoCmd
  autocmd!
augroup END

augroup Terminal
  autocmd TerminalOpen * setlocal nonumber norelativenumber
augroup END

augroup Cursor
  autocmd BufReadPost *
    \ if line("'\"") > 0 && line ("'\"") <= line("$") |
    \   exe "normal! g'\"" |
    \ endif

  autocmd VimEnter FileType gitcommit normal! gg0

  autocmd VimEnter COMMIT_EDITMSG  normal! gg0
augroup END

autocmd FileType * setlocal formatoptions-=ro

autocmd FileType gitcommit setlocal spell spelllang+=cjk

autocmd FileType qf setlocal nonumber norelativenumber

set secure
