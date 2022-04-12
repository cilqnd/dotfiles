vim.api.nvim_set_option('breakindent', true)
vim.opt.clipboard:append({ 'unnamed' })
vim.api.nvim_set_option('cmdheight', 2)
vim.opt.completeopt = { 'menuone', 'noinsert', 'noselect' }
vim.api.nvim_set_option('confirm', true)
vim.opt.diffopt:append({ 'algorithm:histogram', 'indent-heuristic', 'iwhite' })
vim.api.nvim_set_option('expandtab', true)
vim.api.nvim_set_option('foldlevelstart', 99)
vim.api.nvim_set_option('grepformat', '%f:%l:%c:%m')
vim.api.nvim_set_option('grepprg', 'rg --vimgrep --no-heading --color=never --ignore-file=$XDG_CONFIG_HOME/git/.gitignore')
vim.opt.guicursor:append({ 'c:ver25' })

vim.api.nvim_set_option('pumblend', 0)
vim.api.nvim_set_option('winblend', 0)

vim.cmd[[
augroup IncSearchColorScheme
  autocmd!
  autocmd ColorScheme * highlight! IncSearch gui=reverse guifg=reverse guibg=reverse
augroup END

augroup Shape
  autocmd!
  autocmd ExitPre * set guicursor=a:ver25
augroup END

augroup highlight_yank
  autocmd!
  au TextYankPost * silent! lua vim.highlight.on_yank { higroup = 'IncSearch', timeout = 500 }
augroup END

" set breakindent
" set clipboard& clipboard+=unnamed
" set cmdheight=2
" " set colorcolumn=80
" set completeopt=menuone,noinsert,noselect
" set confirm
" set diffopt&
" set diffopt+=algorithm:histogram
" set diffopt+=indent-heuristic
" set diffopt+=iwhite
" set expandtab
" set foldlevelstart=99
" set grepformat=%f:%l:%c:%m
" set grepprg=rg\ --vimgrep\ --no-heading\ --color=never\ --ignore-file=$XDG_CONFIG_HOME/git/.gitignore
" set guicursor+=c:ver25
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
" set pumblend=10
set pumheight=10
set scrolloff=3
set shiftwidth=2
set shortmess&
set shortmess+=I
set showmatch
set signcolumn=yes:2
set smartcase
set softtabstop=2
set splitbelow
set splitright
set tabstop=2
set termguicolors
set timeoutlen=500
set undofile
set updatetime=300
" set winblend=10
]]
