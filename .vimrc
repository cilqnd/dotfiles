" init
syntax enable
set background=dark
colorscheme solarized
let g:solarized_termcolors=256

set wrap
set visualbell t_vb=
set ttyfast
set hidden
set autoread
set textwidth=0
set shortmess+=I
set antialias

" encoding settings
set encoding=utf-8
set fileencodings=utf-8

" search settings
set hlsearch
set incsearch
set wrapscan
set showmatch
set ignorecase
set smartcase

nmap <Esc><Esc> :nohlsearch<CR><Esc>

" ruler settings
set number
set relativenumber number

map ` :set relativenumber!<CR>

" status settings
set laststatus=2
set showtabline=2
set noshowmode
set title
set showcmd

" tab settings
set expandtab
set shiftwidth=2
set softtabstop=2
set tabstop=2

" indent settings
augroup fileTypeIndent
  autocmd!
  autocmd BufNewFile,BufRead *.py setlocal tabstop=4 softtabstop=4 shiftwidth=4
  autocmd BufNewFile,BufRead *.go setlocal noexpandtab tabstop=4 softtabstop=4 shiftwidth=4
augroup END

set autoindent

" 保存時にvim-goでgoimports実行
let g:go_fmt_command = "goimports"

" paste settings
set pastetoggle=<F2>

" カッコの設定
inoremap { {}<LEFT>
inoremap [ []<LEFT>
inoremap ( ()<LEFT>
inoremap " ""<LEFT>
inoremap ' ''<LEFT>
inoremap ` ``<LEFT>

" 閉じカッコが一定時間入力されないと反応しない。
inoremap {<Enter> {}<Left><CR><ESC><S-o><Tab>
inoremap [<Enter> []<Left><CR><ESC><S-o><Tab>
inoremap (<Enter> ()<Left><CR><ESC><S-o><Tab>

" backup settings
set backup
set backupdir=/tmp
set writebackup
set directory=$HOME/.vim/tmp/swap

" netrw settings
let g:netrw_list_hide = '.*\.swp$,.*\.swo$,.DS_Store,.*\.pyc$,__pycache__/'
let g:netrw_liststyle=3
let g:netrw_altv = 1
let g:netrw_alto = 1
let g:netrw_banner = 0

let g:netrw_altv = 1
let g:netrw_alto = 1

let g:netrw_bufsettings = 'cursorline noma nomod number nobl nowrap ro'

" ペインの開き方
set splitbelow
set splitright

" cursor settings
set cursorline
set cursorcolumn

" OSとクリップボード共有
set clipboard+=unnamed,autoselect
