set ignorecase
set clipboard& clipboard+=unnamed
set cmdheight=2
set confirm
set grepformat=%f:%l:%c:%m
set grepprg=rg\ --vimgrep\ --no-heading\ --hidden\ --ignore-file\ $XDG_CONFIG_HOME/git/.gitignore\ --glob\ '!.git'
set hidden
set mouse=a
set number
set noshowmode
set pumheight=10
set scrolloff=3
set shortmess& shortmess+=I
set showmatch
set signcolumn=auto:3
set smartcase
set splitbelow
set splitright
set timeoutlen=1500
set undofile
set updatetime=300

augroup Terminal
  autocmd!
  autocmd TermOpen * setlocal nonumber norelativenumber
augroup END
