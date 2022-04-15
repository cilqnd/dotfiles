local opt = vim.opt

opt.breakindent = true
opt.clipboard:append('unnamedplus')
opt.cmdheight = 2
opt.completeopt = 'menuone,noinsert,noselect'
opt.confirm = true
opt.diffopt:append('algorithm:histogram,indent-heuristic,iwhite')
opt.expandtab = true
opt.foldlevelstart = 99
opt.grepformat = '%f:%l:%c:%m'
opt.grepprg = 'rg --vimgrep --no-heading --color=never --ignore-file=$XDG_CONFIG_HOME/git/.gitignore'
opt.guicursor:append('c:ver25')
opt.hidden = true
opt.ignorecase = true
opt.list = true
opt.listchars = 'extends:>,precedes:<'
opt.modelines = 2
opt.mouse = 'a'
opt.fixendofline = false
opt.joinspaces = false
opt.showmode = false
opt.startofline = false
opt.wrap = false
opt.number = true
opt.relativenumber = false
opt.numberwidth = 1
opt.pumblend = 10
opt.pumheight = 10
opt.scrolloff = 3
opt.shiftwidth = 2
opt.shortmess:append('sI')
opt.showmatch = true
opt.signcolumn = 'yes:1'
opt.smartcase = true
opt.softtabstop = 2
opt.splitbelow = true
opt.splitright = true
opt.tabstop = 2
opt.termguicolors = true
opt.timeoutlen = 500
opt.undofile = true
opt.updatetime = 500
opt.winblend = 10

vim.cmd('colorscheme custom')

vim.cmd('set sessionoptions-=buffers')
