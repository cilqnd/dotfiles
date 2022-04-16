local g = vim.g

g.did_install_default_menus = 1
g.did_install_syntax_menu = 1
g.loaded_shada_plugin = 1
g.loaded_2html_plugin = 1
g.loaded_gzip = 1
g.loaded_man = 1
g.loaded_matchit = 1
g.loaded_matchparen = 1
g.loaded_netrwPlugin = 1
g.loaded_remote_plugins = 1
g.loaded_spellfile_plugin = 1
g.loaded_tarPlugin = 1
g.loaded_tutor_mode_plugin = 1
g.loaded_zipPlugin = 1
g.skip_loading_mswin = 1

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
opt.relativenumber = true
opt.numberwidth = 1
opt.pumblend = 5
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
opt.winblend = 5

vim.cmd('colorscheme custom')

vim.cmd('set sessionoptions-=buffers')

-- quick-scope
-- ここで設定しないと遅延読み込みできなかった
vim.g.qs_enable = 1
vim.g.qs_highlight_on_keys = { 'f', 'F', 't', 'T' }
vim.g.qs_max_chars = 150
vim.g.qs_lazy_highlight = 1
vim.g.qs_ignorecase = 1
vim.g.qs_delay = 0
vim.g.qs_second_highlight = 1
vim.g.qs_hi_priority = 2
