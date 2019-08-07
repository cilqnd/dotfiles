set nocompatible
syntax enable
filetype plugin indent on

set encoding=utf-8
set fileencodings=utf-8

set clipboard+=unnamed,autoselect

set hlsearch
set incsearch

set expandtab
set tabstop=4
set shiftwidth=4
set softtabstop=4

set laststatus=2
set showcmd
set showmode

set splitbelow
set splitright

set ignorecase
set smartcase

set nobackup
set noswapfile

let g:netrw_banner = 0
let g:netrw_liststyle=3
let g:netrw_altv = 1
let g:netrw_alto = 1

set backspace=indent,eol,start

inoremap <silent> jj <ESC>
nnoremap ; :

"let g:mapleader = "\<Space>"
"nmap <silent> <Esc><Esc> :nohlsearch<CR><Esc>
"nnoremap <Leader>w :w<CR>

" set shortmess+=I

" let g:netrw_sizestyle="H"
" let g:netrw_preview=1
" let g:netrw_timefmt="%Y/%m/%d(%a) %H:%M:%S"
" let g:netrw_list_hide = '.*\.swp$,.*\.swo$,.DS_Store,.*\.pyc$,__pycache__/'
" let g:netrw_bufsettings = 'cursorline noma nomod number nobl nowrap ro'
" let g:netrw_bufsettings = 'noma nomod number nobl nowrap ro'
" autocmd FileType netrw setl bufhidden=wipe

"if &compatible
"  set nocompatible
"endif
"filetype off
"set background=dark
"colorscheme solarized
"let g:solarized_termcolors=256
"filetype on
"filetype plugin indent on
 
"set wrap
"set visualbell
"set ttyfast
"set ttyscroll=3
"set fileformats=unix,mac,dos
"set hidden
"set autoread
"set autowrite
"set textwidth=0
"set antialias
"set lazyredraw
"set completeopt=menu,menuone
"set pumheight=10
"set ambiwidth=double
"set history=10000
 
"nnoremap <Leader>wq :wq<CR>
"nnoremap <Leader>q :q<CR>
 
"noremap j gj
"noremap k gk
"noremap gj j
"noremap gk k
 
"au BufReadPost * if line("'\"") > 1 && line("'\"") <= line("$") | exe "normal! g`\""
"
"set wrapscan
"set showmatch
 
"set ruler
"set number
" set relativenumber number
 
"map ` :set relativenumber!<CR>
"
"set showtabline=2
"set title
 
"augroup fileTypeIndent
"  autocmd!
"  autocmd BufWritePre * :%s/\s\+$//ge " 保存時に行末の空白を削除
"  autocmd BufNewFile,BufRead * setlocal expandtab tabstop=2 softtabstop=2 shiftwidth=2
"  autocmd BufNewFile,BufRead *.py setlocal tabstop=4 softtabstop=4 shiftwidth=4
"  autocmd BufNewFile,BufRead *.go.y setlocal noexpandtab tabstop=4 softtabstop=4 shiftwidth=4
"augroup END
"
"autocmd FileType * setlocal formatoptions-=ro
"
"highlight Pmenu guibg=#666666
"highlight PmenuSel guibg=#8cd0d3 guifg=#666666
"highlight PmenuSbar guibg=#333333
"
"set pastetoggle=<F2>
 
"set backup
"set backupdir=$HOME/.vim/tmp
"set writebackup
"set directory=$HOME/.vim/tmp/swap
 
" set cursorline
" set cursorcolumn
"
" execute "set colorcolumn=" . join(range(81, 9999), ',')
 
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
"
"augroup QfAutoCommands
"  autocmd!
"  autocmd WinEnter * if (winnr('$') == 1) && (getbufvar(winbufnr(0), '&buftype')) == 'quickfix' | quit | endif
"augroup END
