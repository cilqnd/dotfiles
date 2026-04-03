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

  -- skk
  -- {
  --   'delphinus/skkeleton_indicator.nvim',
  --   -- event = { 'InsertEnter' },
  --   config = function()
  --     require('config.skkeleton_indicator').setup()
  --   end,
  --   dependencies = {
  --     {
  --       'vim-skk/skkeleton',
  --       event = { 'InsertEnter' },
  --       config = function()
  --         require('config.skkeleton').setup()
  --       end,
  --       dependencies = {
  --         {
  --           'vim-denops/denops.vim',
  --           event = { 'InsertEnter' },
  --         },
  --       }
  --     }
  --   },
  -- },

  -- lsp
  {
    'neovim/nvim-lspconfig',
    dependencies = {
      {
        'williamboman/mason.nvim',
        config = function()
          require('config.mason').setup()
        end,
        dependencies = {
          {
            'RubixDev/mason-update-all',
            config = function()
              require('config.mason-update-all').setup()
            end,
            cmd = 'MasonUpdateAll',
          },
        },
      },
      {
        'williamboman/mason-lspconfig.nvim',
        config = function()
          require('config.mason-lspconfig').setup()
        end,
      },
      {
        'j-hui/fidget.nvim',
        tag = 'legacy',
        event = 'LspAttach',
        config = function()
          require('config.fidget').setup()
        end,
      },
    },
  },

  {
    'jose-elias-alvarez/null-ls.nvim',
    enabled = false,
    dependencies = { 'nvim-lua/plenary.nvim' },
    config = function()
      require('config.null-ls').setup()
    end,
  },
  {
    'nvimtools/none-ls.nvim',
    enabled = false,
    dependencies = { 'nvim-lua/plenary.nvim', 'vim-test/vim-test' },
    config = function()
      require('config.null-ls').setup()
    end,
  },

  -- color
  {
    'shaunsingh/nord.nvim',
    config = function()
      require('config.nord').setup()
    end,
  },

  -- treesitter
  {
    'nvim-treesitter/nvim-treesitter',
    config = function()
      require('config.treesitter').setup()
    end,
  },

  -- completion
  {
    'hrsh7th/nvim-cmp',
    lazy = true,
    dependencies = {
      {
        'hrsh7th/cmp-nvim-lsp',
        event = { 'InsertEnter' },
      },
      {
        -- 引数の情報を表示
        'hrsh7th/cmp-nvim-lsp-signature-help',
        event = { 'InsertEnter' },
      },
      {
        'hrsh7th/cmp-buffer',
        event = { 'CmdlineEnter', 'InsertEnter' },
      },
      {
        'hrsh7th/cmp-cmdline',
        event = { 'CmdlineEnter' },
      },
      {
        'hrsh7th/cmp-path',
        event = { 'CmdlineEnter' },
      },
      {
        'saadparwaiz1/cmp_luasnip',
        event = { 'InsertEnter' },
        dependencies = {
          'L3MON4D3/LuaSnip',
          event = { 'InsertEnter' },
          config = function()
            require('config.Luasnip').setup()
          end,
          dependencies = { 'rafamadriz/friendly-snippets' },
        },
      },
    },
    config = function()
      require('config.nvim-cmp').setup()
    end
  },

  -- ranger
  -- {
  --   'iberianpig/ranger-explorer.vim',
  --   enabled = false,
  --   keys = { '<Leader>r' },
  --   config = function()
  --     require('config.ranger-explorer').setup()
  --   end,
  --   dependencies = { 'rbgrouleff/bclose.vim' },
  -- },

  -- tig
  -- {
  --   'iberianpig/tig-explorer.vim',
  --   enabled = false,
  --   keys = { '<Leader>g' },
  --   config = function()
  --     require('config.tig-explorer').setup()
  --   end,
  --   dependencies = { 'rbgrouleff/bclose.vim' },
  -- },

  -- tmux
  {
    'aserowy/tmux.nvim',
    config = function()
      require('config.tmux').setup()
    end
  },

  -- surround
  {
    'kylechui/nvim-surround',
    config = function()
      require('config.nvim-surround').setup()
    end
  },

  -- git
  {
    'lewis6991/gitsigns.nvim',
    config = function()
      require('config.gitsigns').setup()
    end,
    dependencies = { 'shaunsingh/nord.nvim' },
  },

  -- git blame
  {
    'rhysd/git-messenger.vim',
    cmd = 'GitMessenger',
    keys = { '<Leader>gm' },
    config = function()
      require('config.git-messenger').setup()
    end,
  },

  -- code action
  {
    enabled = false,
    'weilbith/nvim-code-action-menu',
    keys = { '<Leader>a' },
    config = function()
      require('config.nvim-code-action-menu').setup()
    end
  },

  -- show color
  {
    'brenoprata10/nvim-highlight-colors',
    config = function()
      require('config.nvim-highlight-colors').setup()
    end
  },

  -- quickfix
  {
    'stevearc/qf_helper.nvim',
    ft = { 'qf' },
    config = function()
      require('config.qf_helper').setup()
    end
  },

  -- refactoring
  -- {
  --   'ThePrimeagen/refactoring.nvim',
  --   enabled = false,
  --   config = function()
  --     require('config.refactoring').setup()
  --   end,
  --   dependencies = {
  --     { "nvim-lua/plenary.nvim" },
  --     { "nvim-treesitter/nvim-treesitter" }
  --   }
  -- },

  -- import で size 確認
  -- {
  --   'yardnsm/vim-import-cost',
  --   enabled = false,
  --   build = 'npm install --production',
  -- },
  --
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
