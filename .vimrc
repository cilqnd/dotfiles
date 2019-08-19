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
set foldmethod=indent
set foldlevel=1
set foldnestmax=2
set timeout timeoutlen=1000 ttimeoutlen=0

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

inoremap jj <ESC>

nnoremap ; :
nnoremap <silent> <Esc><Esc> :<C-u>nohlsearch<CR>
nnoremap <silent> <Leader>ev :<C-u>edit $MYVIMRC<CR>
nnoremap <silent> <Leader>ei :<C-u>edit ~/.inputrc<CR>
nnoremap <silent> <Leader>eb :<C-u>edit ~/.bashrc<CR><CR>
nnoremap <silent> <Leader>eg :<C-u>edit ~/.gitconfig<CR>
nnoremap <silent> <Leader>egi :<C-u>edit ~/.gitignore<CR>
nnoremap <silent> <Leader>et :<C-u>edit ~/.tmux.conf<CR>
nnoremap <silent> <Leader>etig :<C-u>edit ~/.tigrc<CR>
nnoremap <silent> <Leader>rt :<C-u>!ctags -f $HOME/tags `pwd`<CR><CR>
nnoremap <silent> <Leader>rv :<C-u>source $MYVIMRC<CR>:<C-u>nohlsearch<CR>
nnoremap <silent> <Leader>ri :<C-u>!bind -p ~/.inputrc<CR><CR>
nnoremap <silent> <Leader>rb :<C-u>!source ~/.bashrc<CR><CR>
nnoremap <silent> <Leader>w :<C-u>w<CR>
nnoremap <silent> <Leader>wq :<C-u>wq<CR>
nnoremap <silent> <Leader>q :<C-u>q<CR>
nnoremap <silent> <Leader>l :<C-u>setlocal cursorline! cursorcolumn!<CR>
nnoremap <silent> <Leader>sh :terminal<CR>
nnoremap <silent> <Leader>vsh :vert terminal<CR>

nnoremap <Leader>> <C-w>10>
nnoremap <Leader>< <C-w>10<
nnoremap <Leader>+ <C-w>10+
nnoremap <Leader>- <C-w>10-

augroup VimStartup
  au!
  au VimEnter * if expand("%") == "" | e . | endif
augroup END

highlight StatusLineNC cterm=bold ctermfg=white ctermbg=darkgray
