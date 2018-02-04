" init
if &compatible
  set nocompatible
endif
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
set history=10000

let g:mapleader = "\<Space>"

nnoremap <Leader>wq :wq<CR>
nnoremap <Leader>w :w<CR>
nnoremap <Leader>q :q<CR>

"nnoremap ; :

noremap j gj
noremap k gk
noremap gj j
noremap gk k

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
" set relativenumber number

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

" set autoindent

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
inoremap {<Enter> {}<Left><CR><ESC><S-o>
inoremap [<Enter> []<Left><CR><ESC><S-o>
inoremap (<Enter> ()<Left><CR><ESC><S-o>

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
" let g:netrw_bufsettings = 'cursorline noma nomod number nobl nowrap ro'
let g:netrw_bufsettings = 'noma nomod number nobl nowrap ro'
autocmd FileType netrw setl bufhidden=wipe

" ペインの開き方
set splitbelow
set splitright

" cursor settings
" set cursorline
" set cursorcolumn

" 81桁目以降の色を変える
" execute "set colorcolumn=" . join(range(81, 9999), ',')

" OSとクリップボード共有
set clipboard+=unnamed,autoselect

" ctags
nnoremap <C-]> g<C-]>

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
" let NERDTreeMinimalUI=1
" let NERDTreeDirArrows = 1
" let NERDTreeQuitOnOpen = 1
" let NERDTreeAutoDeleteBuffer = 1
" map <C-n> :NERDTreeToggle<CR>

" vim-markdown
let g:vim_markdown_toc_autofit = 0
let g:vim_markdown_folding_disabled = 1

" ctrlp
" let g:ctrlp_map = '<c-p>'
" let g:ctrlp_working_path_mode = 'ra'
" let g:ctrlp_open_new_file = 'r'
" let g:ctrlp_extensions = ['tag', 'quickfix', 'dir', 'line', 'mixed']
" let g:ctrlp_match_window = 'bottom,order:btt,min:1,max:18'

"function! MigemoMatch(items, str, limit, mmode, ispath, crfile, regex)
"  let tmp = tempname()
"  try
"    if a:str =~ '^\s*$'
"      return a:items
"    endif
"    call writefile(split(iconv(join(a:items, "\n"), &encoding, 'utf-8'), "\n"), tmp)
"    return split(iconv(system(
"    \  printf('migemogrep %s %s',
"    \    shellescape(a:str),
"    \    shellescape(tmp))), 'utf-8', &encoding), "\n")
"  catch
"    return []
"  finally
"    call delete(tmp)
"  endtry
"endfunction
"let g:ctrlp_match_func = {'match' : 'MigemoMatch' }


" fzf

set rtp+=/usr/local/opt/fzf

nnoremap [Fzf] <Nop>
nmap <Leader>f [Fzf]
nnoremap [Fzf]f :<C-u>Files<CR>
nnoremap [Fzf]g :<C-u>GFiles<CR>
nnoremap [Fzf]G :<C-u>GFiles?<CR>
nnoremap [Fzf]b :<C-u>Buffers<CR>

" This is the default extra key bindings
let g:fzf_action = {
  \ 'ctrl-t': 'tab split',
  \ 'ctrl-x': 'split',
  \ 'ctrl-v': 'vsplit' }

" An action can be a reference to a function that processes selected lines
function! s:build_quickfix_list(lines)
  call setqflist(map(copy(a:lines), '{ "filename": v:val }'))
  copen
  cc
endfunction

let g:fzf_action = {
  \ 'ctrl-q': function('s:build_quickfix_list'),
  \ 'ctrl-t': 'tab split',
  \ 'ctrl-x': 'split',
  \ 'ctrl-v': 'vsplit' }

" Default fzf layout
" - down / up / left / right
let g:fzf_layout = { 'down': '~40%' }

" You can set up fzf window using a Vim command (Neovim or latest Vim 8 required)
let g:fzf_layout = { 'window': 'enew' }
let g:fzf_layout = { 'window': '-tabnew' }
let g:fzf_layout = { 'window': '10split enew' }

" Customize fzf colors to match your color scheme
let g:fzf_colors =
\ { 'fg':      ['fg', 'Normal'],
  \ 'bg':      ['bg', 'Normal'],
  \ 'hl':      ['fg', 'Comment'],
  \ 'fg+':     ['fg', 'CursorLine', 'CursorColumn', 'Normal'],
  \ 'bg+':     ['bg', 'CursorLine', 'CursorColumn'],
  \ 'hl+':     ['fg', 'Statement'],
  \ 'info':    ['fg', 'PreProc'],
  \ 'border':  ['fg', 'Ignore'],
  \ 'prompt':  ['fg', 'Conditional'],
  \ 'pointer': ['fg', 'Exception'],
  \ 'marker':  ['fg', 'Keyword'],
  \ 'spinner': ['fg', 'Label'],
  \ 'header':  ['fg', 'Comment'] }

" Enable per-command history.
" CTRL-N and CTRL-P will be automatically bound to next-history and
" previous-history instead of down and up. If you don't like the change,
" explicitly bind the keys to down and up in your $FZF_DEFAULT_OPTS.
let g:fzf_history_dir = '~/.local/share/fzf-history'

" [Buffers] Jump to the existing window if possible
let g:fzf_buffers_jump = 1

" [[B]Commits] Customize the options used by 'git log':
let g:fzf_commits_log_options = '--graph --color=always --format="%C(auto)%h%d %s %C(black)%C(bold)%cr"'

" [Tags] Command to generate tags file
let g:fzf_tags_command = 'ctags -R'

" [Commands] --expect expression for directly executing the command
let g:fzf_commands_expect = 'alt-enter,ctrl-x'
