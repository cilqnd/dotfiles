" init
set nocompatible
syntax enable
filetype off
filetype plugin indent off
set background=dark
colorscheme solarized
let g:solarized_termcolors=256
filetype on
filetype plugin indent on

" default settings
set wrap
set visualbell
set ttyfast
set ttyscroll=3
set fileformats=unix,mac,dos
set hidden
set autoread
set autowrite
set textwidth=0
set shortmess+=I
set antialias
set lazyredraw
set completeopt=menu,menuone
set pumheight=10
set ambiwidth=double

let mapleader = "\<Space>"

nnoremap <Leader>wq :wq<CR>
nnoremap <Leader>w :w<CR>
nnoremap <Leader>q :q<CR>

noremap ; :

" move final edit pos when open a file
au BufReadPost * if line("'\"") > 1 && line("'\"") <= line("$") | exe "normal! g`\""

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

nmap <silent> <Esc><Esc> :nohlsearch<CR><Esc>

" ruler settings
set ruler
set number
set relativenumber number

" unlock relativenumber
map ` :set relativenumber!<CR>

" status settings
set laststatus=2
set showtabline=2
set showcmd
set showmode
set title

" tab settings
set expandtab
set tabstop=2
set shiftwidth=2
set softtabstop=2

" indent settings

set autoindent

augroup fileTypeIndent
  autocmd!
  autocmd BufWritePre * :%s/\s\+$//ge " 保存時に行末の空白を削除
  autocmd BufNewFile,BufRead * setlocal expandtab tabstop=2 softtabstop=2 shiftwidth=2
  autocmd BufNewFile,BufRead *.py setlocal tabstop=4 softtabstop=4 shiftwidth=4
  autocmd BufNewFile,BufRead *.go.y setlocal noexpandtab tabstop=4 softtabstop=4 shiftwidth=4
augroup END

autocmd FileType * setlocal formatoptions-=ro

" popup
highlight Pmenu guibg=#666666
highlight PmenuSel guibg=#8cd0d3 guifg=#666666
highlight PmenuSbar guibg=#333333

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
set backupdir=$HOME/.vim/tmp
set writebackup
set directory=$HOME/.vim/tmp/swap

" netrw settings
let g:netrw_list_hide = '.*\.swp$,.*\.swo$,.DS_Store,.*\.pyc$,__pycache__/'
let g:netrw_liststyle=3
let g:netrw_altv = 1
let g:netrw_alto = 1
let g:netrw_banner = 0
let g:netrw_bufsettings = 'cursorline noma nomod number nobl nowrap ro'
autocmd FileType netrw setl bufhidden=wipe

" ペインの開き方
set splitbelow
set splitright

" cursor settings
set cursorline
set cursorcolumn

" 81桁目以降の色を変える
execute "set colorcolumn=" . join(range(81, 9999), ',')

" OSとクリップボード共有
set clipboard+=unnamed,autoselect

" ctags
nnoremap <C-]> g<C-]>
"nnoremap <C-h> :vsp<CR> :exe("tjump ".expand('<cword>'))<CR>
"nnoremap <C-k> :split<CR> :exe("tjump ".expand('<cword>'))<CR>

" wildmenu
set wildmenu
set wildmode=list:full

" insertモードでjjでコマンドモードに
inoremap <silent> jj <ESC>

" インサートモードでbackspaceとctrl-hを有効化
set backspace=indent,eol,start

" fold settings
set foldmethod=indent
set foldlevel=1
set foldnestmax=2
" augroup remember_folds
"   autocmd!
"   autocmd BufWinLeave *.* mkview
"   autocmd BufWinEnter *.* silent loadview
" augroup END

" for vim help

set helplang=ja,en

" quickfix
augroup QfAutoCommands
  autocmd!
  " Auto-close quickfix window
  autocmd WinEnter * if (winnr('$') == 1) && (getbufvar(winbufnr(0), '&buftype')) == 'quickfix' | quit | endif
augroup END

" plugin

" golang
function! GoSettings()
  setlocal noexpandtab tabstop=4 softtabstop=4 shiftwidth=4
  " vim-goが<Tab>を入れてくれるため*.goの場合は必要ない
  inoremap {<Enter> {}<Left><CR><ESC><S-o>
  inoremap [<Enter> []<Left><CR><ESC><S-o>
  inoremap (<Enter> ()<Left><CR><ESC><S-o>
  " vim-go
  let g:go_fmt_command = "goimports"
  let g:go_autodetect_gopath = 1
  let g:go_list_type = "quickfix"

  "let g:go_highlight_types = 1
  "let g:go_highlight_fields = 1
  let g:go_highlight_functions = 1
  let g:go_highlight_methods = 1
  "let g:go_highlight_extra_types = 1
  let g:go_highlight_generate_tags = 1
endfunction

augroup go
  autocmd!
  autocmd BufNewFile,BufRead *.go call GoSettings()
augroup END

" java
function! JavaSettings()
  autocmd BufNewFile,BufRead *.java setlocal noexpandtab tabstop=4 softtabstop=4 shiftwidth=4
  autocmd FileType java setlocal omnifunc=javacomplete#Complete
  autocmd FileType java setlocal completefunc=javacomplete#CompleteParamsInfo
  " javacomplete2が<Tab>を入れてくれるため*.javaの場合は必要ない
  inoremap {<Enter> {}<Left><CR><ESC><S-o>
  inoremap [<Enter> []<Left><CR><ESC><S-o>
  inoremap (<Enter> ()<Left><CR><ESC><S-o>
  nmap <F4> <Plug>(JavaComplete-Imports-AddSmart)
  nmap <F5> <Plug>(JavaComplete-Imports-Add)
  nmap <F6> <Plug>(JavaComplete-Imports-AddMissing)
  nmap <F7> <Plug>(JavaComplete-Imports-RemoveUnused)
  imap <F4> <Plug>(JavaComplete-Imports-AddSmart)
  imap <F5> <Plug>(JavaComplete-Imports-Add)
  imap <F6> <Plug>(JavaComplete-Imports-AddMissing)
  imap <F7> <Plug>(JavaComplete-Imports-RemoveUnused)
endfunction

augroup java
  autocmd!
  autocmd BufNewFile,BufRead *.java call JavaSettings()
augroup END

" vim-syntastic
set statusline+=%#warningmsg#
set statusline+=%{SyntasticStatuslineFlag()}
set statusline+=%*
let g:syntastic_always_populate_loc_list = 1
let g:syntastic_auto_loc_list = 1
let g:syntastic_check_on_open = 1
let g:syntastic_check_on_wq = 1
silent! nmap <C-w>E :SyntasticToggleMode<CR>
silent! nmap <C-w>C :SyntasticCheck<CR>

" nerdtree
let NERDTreeMinimalUI=1
let NERDTreeDirArrows = 1
let NERDTreeQuitOnOpen = 1
let NERDTreeAutoDeleteBuffer = 1
map <C-n> :NERDTreeToggle<CR>

" vim-markdown
" function! s:Toc()
"   if &filetype == 'markdown'
"     :Toc
"   endif
" endfunction
" autocmd BufWinEnter * call s:Toc()
let g:vim_markdown_toc_autofit = 0
let g:vim_markdown_folding_disabled = 1
