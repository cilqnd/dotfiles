" Powerline
python from powerline.vim import setup as powerline_setup
python powerline_setup()
python del powerline_setup
set laststatus=2
set showtabline=2
set noshowmode


syntax on
"colorscheme solarized


set antialias


set expandtab
set shiftwidth=2
set softtabstop=2
set tabstop=2
"set shiftwidth=4
"set softtabstop=4
"set tabstop=4


set background=dark


set encoding=utf-8
set fileencodings=utf-8
"set fileencodings=utf-8,euc-jp,sjis,cp932,iso-2022-jp


set hlsearch
set incsearch
set wrapscan
set showmatch
set ignorecase
set smartcase

nmap <Esc><Esc> :nohlsearch<CR><Esc>


set wrap
set visualbell t_vb=


set ttyfast
set hidden
set autoread


set number
set relativenumber number

map ` :set relativenumber!<CR>

set title
set showcmd


highlight Comment ctermfg=DarkCyan


set directory=$HOME/.vim/tmp/swap
"set directory-=.


"set list
"set lcs=tab:>-,trail:-
"set listchars=tab:»-,trail:-,eol:↲,extends:»,precedes:«,nbsp:%


set clipboard=unnamed
set clipboard+=unnamed
set clipboard+=autoselect


autocmd VimEnter,Colorscheme * :hi IndentGuidesOdd ctermbg=darkblue
autocmd VimEnter,Colorscheme * :hi IndentGuidesEven ctermbg=darkblue
let g:indent_guides_guide_size = 1


"noremap <CR> o<ESC>


set cursorline
"hi clear CursorLine
set cursorcolumn


set backup
set writebackup


highlight ZenkakuSpace cterm=underline ctermfg=lightblue guibg=darkgray
match ZenkakuSpace /　/


set textwidth=0


set shortmess+=I


let g:netrw_list_hide = '.*\.swp$,.DS_Store,.*\.pyc$,__pycache__/'
let g:netrw_liststyle=3
let g:netrw_altv = 1
let g:netrw_alto = 1
let g:netrw_banner = 0

let g:netrw_altv = 1
let g:netrw_alto = 1


set splitbelow
set splitright


let g:netrw_bufsettings = 'cursorline noma nomod number nobl nowrap ro'


"set scrollbind


"set smartindent
"set smarttab
"set wildmenu
"set wildmode=longest,list,full

augroup fileTypeIndent
  autocmd!
  autocmd BufNewFile,BufRead *.py setlocal tabstop=4 softtabstop=4 shiftwidth=4
  autocmd BufNewFile,BufRead *.go setlocal noexpandtab tabstop=4 softtabstop=4 shiftwidth=4
  "autocmd BufNewFile,BufRead *.vue set filetype=html
  "autocmd BufNewFile,BufRead *.js noremap ' ''<LEFT>
  "autocmd BufNewFile,BufRead *.vue inoremap ' ''<LEFT>
augroup END

set autoindent

set pastetoggle=<F2>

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

" ~ファイル作成場所
set backupdir=/tmp
