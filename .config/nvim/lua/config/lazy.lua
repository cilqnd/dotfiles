-- NOTE: キー指定での遅延読み込みで対応できるように、lazy が認識できるように事前に設定しておく必要がある。

vim.g.mapleader = ' '

local M = {}

local plugins = {
  {
    'nvim-lua/plenary.nvim',
    lazy = true,
  },

  -- nvim の読み込み速度計測
  {
    'dstein64/vim-startuptime',
    cmd = 'StartupTime',
  },

  -- lsp
  {
    'neovim/nvim-lspconfig',
    dependencies = {
      {
        'williamboman/mason.nvim',
        config = function()
          require('config.plugins.mason').setup()
        end,
        dependencies = {
          {
            'RubixDev/mason-update-all',
            config = function()
              require('config.plugins.mason-update-all').setup()
            end,
            cmd = 'MasonUpdateAll',
          },
        },
      },
      {
        'williamboman/mason-lspconfig.nvim',
        config = function()
          require('config.plugins.mason-lspconfig').setup()
        end,
      },
      {
        'j-hui/fidget.nvim',
        tag = 'legacy',
        event = 'LspAttach',
        config = function()
          require('config.plugins.fidget').setup()
        end,
      },
    },
  },

  -- color
  {
    'shaunsingh/nord.nvim',
    config = function()
      require('config.plugins.nord').setup()
    end,
  },

  -- treesitter
  {
    'nvim-treesitter/nvim-treesitter',
    config = function()
      require('config.plugins.treesitter').setup()
    end,
  },

  -- tmux
  {
    'aserowy/tmux.nvim',
    config = function()
      require('config.plugins.tmux').setup()
    end
  },

  -- surround
  {
    'kylechui/nvim-surround',
    config = function()
      require('config.plugins.nvim-surround').setup()
    end
  },

  -- git
  {
    'lewis6991/gitsigns.nvim',
    config = function()
      require('config.plugins.gitsigns').setup()
    end,
    dependencies = { 'shaunsingh/nord.nvim' },
  },

  -- git blame
  {
    'rhysd/git-messenger.vim',
    cmd = 'GitMessenger',
    keys = { '<Leader>gm' },
    config = function()
      require('config.plugins.git-messenger').setup()
    end,
  },

  -- show color
  {
    'brenoprata10/nvim-highlight-colors',
    config = function()
      require('config.plugins.nvim-highlight-colors').setup()
    end
  },

  -- quickfix
  {
    'stevearc/qf_helper.nvim',
    ft = { 'qf' },
    config = function()
      require('config.plugins.qf_helper').setup()
    end
  },

  -- InsertLeaveでIME OFF
  {
    "keaising/im-select.nvim",
    config = function()
      require("im_select").setup({
        default_im_select = "com.google.inputmethod.Japanese.Roman",
        default_command = "macism", -- default
        set_previous_events = { "InsertEnter" },
        set_default_events = { "InsertLeave", "CmdlineLeave" },
        async_switch_im = true
      })
    end
  },

  -- file explorer
  {
    "stevearc/oil.nvim",
    opts = {},
    config = function()
      require('config.plugins.oil').setup()
    end,
  }
}

function M.setup()
  local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'

  -- lazy が無い場合は自動でインストール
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

  local opts = {
    ui = {
      border = 'rounded',
    },
  }

  require('lazy').setup(plugins, opts)
end

return M
