-- NOTE: キー指定での遅延読み込みで対応できるように、lazy が認識できるように事前に設定しておく必要がある。

vim.g.mapleader = ' '

local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    'git',
    'clone',
    '--filter=blob:none',
    'https://github.com/folke/lazy.nvim.git',
    '--branch=stable',
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup({
  spec = {
    { import = "plugins.blink" },
    -- { import = "plugins.fidget" },
    { import = "plugins.gitsigns" },
    -- { import = "plugins.git-messenger" },
    { import = "plugins.im-select" },
    { import = "plugins.mason" },
    { import = "plugins.mason-lspconfig" },
    { import = "plugins.nord" },
    -- { import = "plugins.nvim-highlight-colors" },
    { import = "plugins.nvim-lspconfig" },
    -- { 'dstein64/vim-startuptime', cmd = 'StartupTime', },
    -- { import = "plugins.nvim-surround" },
    { import = "plugins.nvim-treesitter" },
    { import = "plugins.oil" },
    -- { 'nvim-lua/plenary.nvim', lazy = true },
    -- { import = "plugins.qf_helper" },
    -- { import = "plugins.tmux" },
  },
  change_detection = {
    enabled = false,
    notify = false,
  },
  ui = {
    border = 'rounded'
  }
})
