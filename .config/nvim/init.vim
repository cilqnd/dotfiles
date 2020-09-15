" base mappings
let g:mapleader = "\<Space>"
let g:maplocalleader = ","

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
tnoremap <ESC><ESC> <C-\><C-n>

nnoremap <silent> <C-l> :<C-u>nohlsearch<CR><C-l>

" base options
set ignorecase
set clipboard& clipboard+=unnamed
set cmdheight=2
set confirm
set fillchars& fillchars+=vert:\ 
set mouse=a
set noshowmode
set pumheight=10
set scrolloff=3
set shortmess& shortmess+=I
set showmatch
set smartcase
set splitbelow
set splitright
set timeoutlen=1500
set undofile
set updatetime=300
set virtualedit& virtualedit+=block

"set tabstop=2
"set shiftwidth=2
"set softtabstop=2
"set expandtab
"set autoindent
"set smarttab
"set smartindent
"set shiftround

" vim-plug
" install vim-plug
let autoload_plug_path = stdpath('config') . '/autoload/plug.vim'

if !filereadable(autoload_plug_path)
  silent execute '!curl -fL --create-dirs -o ' . autoload_plug_path .
    \ ' https://raw.github.com/junegunn/vim-plug/master/plug.vim'
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

unlet autoload_plug_path

" plugins
call plug#begin(stdpath('config') . '/plugged')
" essential plugins
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'iberianpig/ranger-explorer.vim'
Plug 'iberianpig/tig-explorer.vim'
Plug 'rbgrouleff/bclose.vim'

" vim-lsp
Plug 'mattn/vim-lsp-settings'
Plug 'prabirshrestha/async.vim'
Plug 'prabirshrestha/asyncomplete.vim'
Plug 'prabirshrestha/asyncomplete-buffer.vim'
Plug 'prabirshrestha/asyncomplete-lsp.vim'
Plug 'prabirshrestha/vim-lsp'

" syntax highlight
Plug 'sheerun/vim-polyglot'
"Plug 'delphinus/vim-firestore'
"Plug 'styled-components/vim-styled-components', { 'branch': 'main' }

" colorscheme
Plug 'cocopon/iceberg.vim'

" statusline
Plug 'itchyny/lightline.vim'

" snippet
Plug 'hrsh7th/vim-vsnip'
Plug 'hrsh7th/vim-vsnip-integ'

" others
Plug 'airblade/vim-gitgutter'
Plug 'jacquesbh/vim-showmarks'
Plug 'thinca/vim-quickrun'
Plug 'tpope/vim-fugitive'
"Plug 'junegunn/goyo.vim'
"Plug 'mattn/vim-sonictemplate'
"Plug 'tpope/vim-obsession'
"Plug 'vim-jp/vimdoc-ja'
call plug#end()

" colorscheme
colorscheme iceberg

" vim-lsp
nnoremap [lsp] <Nop>
nmap <Leader>l [lsp]

function! s:on_lsp_buffer_enabled() abort
  setlocal omnifunc=lsp#complete

  if exists('+tagfunc') | setlocal tagfunc=lsp#tagfunc | endif

  nmap <buffer> [lsp]<f2> <Plug>(lsp-rename)
  nmap <buffer> [lsp]c    <Plug>(lsp-code-action)
  nmap <buffer> [lsp]h    <Plug>(lsp-hover)
  nmap <buffer> [lsp]r    <Plug>(lsp-references)
  nmap <buffer> [lsp]dc   <Plug>(lsp-declaration)
  nmap <buffer> [lsp]df   <Plug>(lsp-definition)
  nmap <buffer> [lsp]dd   <Plug>(lsp-document-diagnostics)
  nmap <buffer> [lsp]i    <Plug>(lsp-implementation)
  nmap <buffer> [lsp]t    <Plug>(lsp-type-definition)
  nmap <buffer> [lsp]n    <Plug>(lsp-next-diagnostic)
  nmap <buffer> [lsp]p    <Plug>(lsp-previous-diagnostic)
endfunction

augroup Lsp
  autocmd!
  autocmd User lsp_buffer_enabled call s:on_lsp_buffer_enabled()
augroup END

let g:lsp_diagnostics_echo_cursor = 1
let g:lsp_highlight_references_enabled = 0
let g:lsp_semantic_enable = 1
let g:lsp_settings_filetype_javascript = ['typescript-language-server', 'eslint-language-server']
let g:lsp_settings_filetype_javascriptreact = ['typescript-language-server', 'eslint-language-server']
let g:lsp_settings_filetype_typescript = ['typescript-language-server', 'eslint-language-server']
let g:lsp_settings_filetype_typescriptreact = ['typescript-language-server', 'eslint-language-server']
let g:lsp_signs_error = {'text': '💩'}
let g:lsp_signs_warning = {'text': '🤔'}
let g:lsp_signs_information = {'text': '📘'}
let g:lsp_signs_hint = {'text': '❓'}

" vim-vsnip
let g:vsnip_snippet_dir = stdpath('config') . '/vsnip'

autocmd! CompleteDone * if pumvisible() == 0 | pclose | endif

if !has('vsvim')
  imap <expr> <Tab> vsnip#available(1) ? '<Plug>(vsnip-expand-or-jump)' : pumvisible() ? "\<C-n>" : "\<Tab>"
  smap <expr> <Tab> vsnip#available(1) ? '<Plug>(vsnip-expand-or-jump)' : pumvisible() ? "\<C-n>" : "\<Tab>"
  imap <expr> <S-Tab> vsnip#available(1) ? '<Plug>(vsnip-jump-prev)' : pumvisible() ? "\<C-p>" : "\<S-Tab>"
  smap <expr> <S-Tab> vsnip#available(1) ? '<Plug>(vsnip-jump-prev)' : pumvisible() ? "\<C-p>" : "\<S-Tab>"
  inoremap <expr> <CR> pumvisible() ? asyncomplete#close_popup() : "\<CR>"
  inoremap <expr> <C-y> pumvisible() ? asyncomplete#close_popup() : "\<C-y>"
  inoremap <expr> <C-e> pumvisible() ? asyncomplete#cancel_popup() : "\<C-e>"
endif

" ranger-explorer
nnoremap [ranger] <Nop>
nmap <Leader>r [ranger]

nnoremap <silent> [ranger]r :RangerOpenCurrentDir<CR>
nnoremap <silent> [ranger]p :RangerOpenProjectRootDir<CR>

" tig-explorer
nnoremap [tig] <Nop>
nmap <Leader>t [tig]

nnoremap <silent> [tig]t :Tig<CR>
nnoremap <silent> [tig]s :TigStatus<CR>

" lightline
"let g:lightline = { 'colorscheme': 'iceberg' }
let g:lightline = { 'colorscheme': 'jellybeans' }
let s:palette = g:lightline#colorscheme#{g:lightline.colorscheme}#palette
let s:palette.normal.middle = [ [ 'NONE', 'NONE', 'NONE', 'NONE' ] ]
let s:palette.inactive.middle = s:palette.normal.middle
let s:palette.tabline.middle = s:palette.normal.middle

" asyncomplete-buffer
call asyncomplete#register_source(asyncomplete#sources#buffer#get_source_options({
  \ 'name': 'buffer',
  \ 'allowlist': ['*'],
  \ 'blocklist': ['vim'],
  \ 'completor': function('asyncomplete#sources#buffer#completor'),
  \ 'config': {
  \    'max_buffer_size': 5000000,
  \  },
  \ }))

" fzf
function! s:find_git_root()
  return system('git rev-parse --show-toplevel 2> /dev/null')[:-2]
endfunction

command! -bang -nargs=? -complete=dir ProjectFiles call fzf#vim#files(<q-args>, fzf#vim#with_preview({'dir': s:find_git_root()}), <bang>0)

command! -bang -nargs=* ProjectRg
  \ call fzf#vim#grep(
  \   'rg --ignore-file $XDG_CONFIG_HOME/git/.gitignore --glob "!.git" --hidden --column --line-number --no-heading --color=always --smart-case '.shellescape(<q-args>),
  \   1, fzf#vim#with_preview({'dir': s:find_git_root()}), <bang>0)

command! -bang -nargs=* Rg
  \ call fzf#vim#grep(
  \   'rg --ignore-file $XDG_CONFIG_HOME/git/.gitignore --glob "!.git" --hidden --column --line-number --no-heading --color=always --smart-case '.shellescape(<q-args>),
  \   1, fzf#vim#with_preview(), <bang>0)

nnoremap [fzf] <Nop>
nmap <Leader>f [fzf]

nnoremap <silent> [fzf]a :Ag<CR>
nnoremap <silent> [fzf]b :Buffers<CR>
nnoremap <silent> [fzf]c :History:<CR>
nnoremap <silent> [fzf]f :Files<CR>
nnoremap <silent> [fzf]F :ProjectFiles<CR>
nnoremap <silent> [fzf]g :GFiles<CR>
nnoremap <silent> [fzf]h :History<CR>
nnoremap <silent> [fzf]m :Marks<CR>
nnoremap <silent> [fzf]r :Rg<CR>
nnoremap <silent> [fzf]R :ProjectRg<CR>
nnoremap <silent> [fzf]s :History/<CR>

" vim-fugitive
nnoremap [git] <Nop>
nmap <Leader>g [git]

nnoremap <silent> [git]d :Gdiffsplit<CR>

" vim-gitgutter
highlight GitGutterAdd ctermbg=NONE
highlight GitGutterChange ctermbg=NONE
highlight GitGutterChangeDelete ctermbg=NONE
highlight GitGutterDelete ctermbg=NONE

" showmarks
augroup ShowMarksSync
  autocmd!
  autocmd BufReadPost * silent! DoShowMarks
augroup END

" vim
nnoremap [vim] <Nop>
nmap <Leader>v [vim]

nnoremap <silent> [vim]s :source $MYVIMRC<CR>
nnoremap <silent> [vim]t :terminal<CR>

function! Memo()
    let l:memo_dir = $HOME . '/memo' . strftime('/%Y/%m')

    if !isdirectory(l:memo_dir)
        call mkdir(l:memo_dir, 'p')
    endif

    let l:filename = input('Set memo file extention: ', l:memo_dir.strftime('/%Y-%m-%d-%H%M%S.'))

    if l:filename != ''
        execute 'edit ' . l:filename
    endif
endfunction

nnoremap <silent> [vim]m :call Memo()<CR>

if executable('rg')
  "set grepprg=rg\ --no-heading\ --vimgrep
  set grepprg=rg\ --vimgrep\ --no-heading\ --hidden\ --ignore-file\ $XDG_CONFIG_HOME/git/.gitignore\ --glob\ '!.git'
  set grepformat=%f:%l:%c:%m
endif

" overwrite highlight
highlight EndOfBuffer ctermbg=NONE
highlight Folded ctermbg=NONE
highlight LineNr ctermbg=NONE
highlight NonText ctermbg=NONE
highlight Normal ctermbg=NONE
highlight SignColumn ctermbg=NONE
highlight VertSplit ctermbg=NONE
highlight Visual cterm=reverse

set secure
