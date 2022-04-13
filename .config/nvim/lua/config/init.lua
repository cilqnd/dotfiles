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
vim.api.nvim_set_option('hidden', true)
vim.api.nvim_set_option('ignorecase', true)
vim.api.nvim_set_option('list', true)
vim.opt.listchars = { extends = '>', precedes = '<' }
vim.api.nvim_set_option('modelines', 2)
vim.api.nvim_set_option('mouse', 'a')
vim.api.nvim_set_option('fixendofline', false)
vim.api.nvim_set_option('joinspaces', false)
vim.api.nvim_set_option('showmode', false)
vim.api.nvim_set_option('startofline', false)
vim.api.nvim_set_option('wrap', false)
vim.api.nvim_set_option('number', false)
vim.api.nvim_set_option('relativenumber', false)
vim.api.nvim_set_option('numberwidth', 1)
vim.api.nvim_set_option('pumblend', 10)
vim.api.nvim_set_option('pumheight', 10)
vim.api.nvim_set_option('scrolloff', 3)
vim.api.nvim_set_option('shiftwidth', 2)
vim.opt.shortmess:append({ I = true })
vim.api.nvim_set_option('showmatch', true)
vim.api.nvim_set_option('signcolumn', 'yes:2')
vim.api.nvim_set_option('smartcase', true)
vim.api.nvim_set_option('softtabstop', 2)
vim.api.nvim_set_option('splitbelow', true)
vim.api.nvim_set_option('splitright', true)
vim.api.nvim_set_option('tabstop', 2)
vim.api.nvim_set_option('termguicolors', true)
vim.api.nvim_set_option('timeoutlen', 500)
vim.api.nvim_set_option('undofile', true)
vim.api.nvim_set_option('updatetime', 500)
vim.api.nvim_set_option('winblend', 10)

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
]]
