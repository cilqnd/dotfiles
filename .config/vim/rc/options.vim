set autoread
set autowrite
set backup
set backupdir=$XDG_DATA_HOME/vim/backup | call mkdir(&backupdir, 'p', 0700)
set clipboard& clipboard+=unnamed
set cmdheight=2
set colorcolumn=80
set completeopt=menuone,noinsert,noselect
set confirm
set diffopt&
set diffopt+=algorithm:histogram
set diffopt+=indent-heuristic
set diffopt+=iwhite
set directory=$XDG_DATA_HOME/vim/swap   | call mkdir(&directory, 'p', 0700)
set foldlevelstart=99
set grepformat=%f:%l:%c:%m
set grepprg=rg\ --vimgrep\ --no-heading\ --color=never\ --ignore-file=$XDG_CONFIG_HOME/git/.gitignore
set hidden
set hlsearch
set ignorecase
set incsearch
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
set numberwidth=1
set pumheight=10
set runtimepath=$XDG_CONFIG_HOME/vim,$VIMRUNTIME,$XDG_CONFIG_HOME/vim/after
set scrolloff=3
set shortmess& shortmess+=I
set showmatch
set signcolumn=yes
set smartcase
set splitbelow
set splitright
" set termguicolors
set timeoutlen=500
set undodir=$XDG_DATA_HOME/vim/undo     | call mkdir(&undodir, 'p', 0700)
set undofile
set undolevels=1000
set undoreload=10000
set updatetime=300
set viewdir=$XDG_DATA_HOME/vim/view     | call mkdir(&viewdir, 'p', 0700)
set viminfo+=n$XDG_DATA_HOME/vim/viminfo
set writebackup
