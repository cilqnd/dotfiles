vim.g.mapleader = ' '
vim.g.maplocalleader = ','

vim.cmd[[
augroup IncSearchColorScheme
  autocmd!
  autocmd ColorScheme * highlight! IncSearch gui=reverse guifg=reverse guibg=reverse
augroup END

tnoremap <ESC> <C-\><C-n>

cnoremap <expr> j getcmdline()[getcmdpos()-2] ==# 'j' ? '\<BS>\<C-c>' : 'j'

cnoremap <C-a> <Home>
cnoremap <C-e> <End>
cnoremap <C-f> <Right>
cnoremap <C-b> <Left>
cnoremap <C-d> <Del>

augroup Shape
  autocmd!
  autocmd ExitPre * set guicursor=a:ver25
augroup END

augroup highlight_yank
  autocmd!
  au TextYankPost * silent! lua vim.highlight.on_yank { higroup = 'IncSearch', timeout = 500 }
augroup END

set breakindent
set clipboard& clipboard+=unnamed
set cmdheight=1
" set colorcolumn=80
set completeopt=menuone,noinsert,noselect
set confirm
" set cursorcolumn
" set cursorline
set diffopt&
set diffopt+=algorithm:histogram
set diffopt+=indent-heuristic
set diffopt+=iwhite
set expandtab
set foldlevelstart=99
set grepformat=%f:%l:%c:%m
set grepprg=rg\ --vimgrep\ --no-heading\ --color=never\ --ignore-file=$XDG_CONFIG_HOME/git/.gitignore
set guicursor+=c:ver25
set hidden
set ignorecase
set list
set listchars=extends:>,precedes:<
set modelines=2
set mouse=a
set nofixendofline
set nojoinspaces
set noshowmode
set nostartofline
set nowrap
set number
set relativenumber
set numberwidth=1
set pumblend=10
set pumheight=10
set scrolloff=3
set shiftwidth=2
set shortmess&
set shortmess+=I
set showmatch
" set signcolumn=yes:1
set signcolumn=auto:2
set smartcase
set softtabstop=2
" set spell
set splitbelow
set splitright
set tabstop=2
set termguicolors
set timeoutlen=500
set undofile
set updatetime=300
set winblend=10
]]
