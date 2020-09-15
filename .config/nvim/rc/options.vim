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

if executable('rg')
  set grepprg=rg\ --vimgrep\ --no-heading\ --hidden\ --ignore-file\ $XDG_CONFIG_HOME/git/.gitignore\ --glob\ '!.git'
  set grepformat=%f:%l:%c:%m
endif

"set tabstop=2
"set shiftwidth=2
"set softtabstop=2
"set expandtab
"set autoindent
"set smarttab
"set smartindent
"set shiftround
