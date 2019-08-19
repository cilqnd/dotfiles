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

set tabstop=8
set shiftwidth=2
set softtabstop=2
set expandtab
set nosmarttab
set autoindent
set smartindent

set wrap
set textwidth=99
set formatoptions+=n

set laststatus=2
set showtabline=2
set showcmd
set showmode

set splitbelow
set splitright

set number
set ruler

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

set confirm
set hidden
"set buftype=nofile
"set buflisted
"set termwinsize=10x0
set backspace=indent,eol,start
set clipboard+=unnamed,autoselect
set tags+=$HOME/.ctags.d/tags
set timeout timeoutlen=1000 ttimeoutlen=0
set wildmenu
set shortmess+=I
set history=99
set autoread
set sessionoptions=blank,buffers,curdir,folds,help,options,tabpages,winsize,terminal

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
"let g:netrw_bufsettings = 'buflisted noma nomod nowrap ro nobl'
let g:netrw_bufsettings = 'noma nomod nowrap ro nobl'
let g:netrw_preview = 1
let g:netrw_winsize = 50

let g:mapleader = "\<Space>"

inoremap jj <ESC>

nnoremap ; :

nnoremap <silent> <Esc><Esc> :<C-u>nohlsearch<CR>

nnoremap <silent> <Leader>ev :<C-u>edit $MYVIMRC<CR>
nnoremap <silent> <Leader>ei :<C-u>edit $HOME/.inputrc<CR>
nnoremap <silent> <Leader>eb :<C-u>edit $HOME/.bashrc<CR><CR>
nnoremap <silent> <Leader>eg :<C-u>edit $HOME/gitconfig<CR>
nnoremap <silent> <Leader>egi :<C-u>edit $HOME/.gitignore<CR>
nnoremap <silent> <Leader>et :<C-u>edit $HOME/.tmux.conf<CR>
nnoremap <silent> <Leader>etig :<C-u>edit $HOME/.tigrc<CR>

nnoremap <silent> <Leader>rt :<C-u>!ctags -f $HOME/.ctags.d/tags `pwd`<CR><CR>
nnoremap <silent> <Leader>rv :<C-u>source $MYVIMRC<CR>:<C-u>nohlsearch<CR>
nnoremap <silent> <Leader>ri :<C-u>!bind -p $HOME/.inputrc<CR><CR>
nnoremap <silent> <Leader>rb :<C-u>!source $HOME/.bashrc<CR><CR>

nnoremap <silent> <Leader>w :<C-u>w<CR>
nnoremap <silent> <Leader>wq :<C-u>wq<CR>
nnoremap <silent> <Leader>q :<C-u>q<CR>

nnoremap <silent> <Leader>l :<C-u>setlocal cursorline! cursorcolumn!<CR>

nnoremap <silent> <Leader>bash :terminal ++curwin ++close<CR>
nnoremap <silent> <Leader>sh :terminal ++close<CR>
nnoremap <silent> <Leader>vsh :vertical terminal ++close<CR>
nnoremap <silent> <Leader>tig :vertical terminal ++close tig --all<CR>

nnoremap <Leader>> <C-w>10>
nnoremap <Leader>< <C-w>10<
nnoremap <Leader>+ <C-w>10+
nnoremap <Leader>- <C-w>10-

nnoremap <Leader>ms :<C-u>mksession! $HOME/.vim/sessions/session.vim
nnoremap <Leader>ss :<C-u>source $HOME/.vim/sessions/session.vim

nnoremap <C-s>n gt
nnoremap <C-s>p gT

tnoremap <C-s>n <C-w>:tabprevious<CR>
tnoremap <C-s>p <C-w>:tabnext<CR>

highlight StatusLineNC cterm=bold ctermfg=white ctermbg=darkgray

augroup VimStartup
  autocmd!
  autocmd VimEnter * if expand("%") == "" | e . | endif
augroup END

augroup FileTypeDetect
  autocmd!
  autocmd BufRead,BufNewFile *.py setfiletype python
  autocmd BufRead,BufNewFile *.go setfiletype go
  autocmd BufRead,BufNewFile *.rs setfiletype rust
  autocmd BufRead,BufNewFile *.js,*.jsx,*.ts,*.tsx,*.json setfiletype javascript
  autocmd BufRead,BufNewFile *.md setfiletype markdown
  autocmd BufRead,BufNewFile Makefile setfiletype make
  autocmd BufRead,BufNewFile *.yml,*.yaml setfiletype yaml
augroup END
