local M = {}

local function plugins(use)
  -- plugin manager
  use { 'wbthomason/packer.nvim' }

  -- performance
  use { 'lewis6991/impatient.nvim' }
  use {
    'nathom/filetype.nvim',
    config = function()
      vim.g.did_load_filetypes = 1
    end,
  }
  use {
    'dstein64/vim-startuptime',
    cmd = 'StartupTime',
  }

  -- for lazy-load
  use {
    'nvim-lua/plenary.nvim',
    module = 'plenary',
  }
  use {
    'tami5/sqlite.lua',
    module = 'sqlite',
  }
  use {
    'kyazdani42/nvim-web-devicons',
    module = 'nvim-web-devicons',
    config = function()
      require('config.nvim-web-devicons').setup()
    end,
  }

  -- lsp
  use {
    'neovim/nvim-lspconfig',
    config = function()
      require('config.nvim-lspconfig').setup()
    end,
    requires = {
      { 'williamboman/nvim-lsp-installer' },
      {
        'j-hui/fidget.nvim',
        config = function()
          require('config.fidget').setup()
        end,
      },
      {
        'jubnzv/virtual-types.nvim',
      },
      {
        'folke/lsp-colors.nvim',
        config = function()
          require('config.lsp-colors').setup()
        end,
      },
      {
        'weilbith/nvim-code-action-menu',
        config = function()
          require('config.nvim-code-action-menu').setup()
        end,
      },
      {
        'b0o/schemastore.nvim',
      },
      {
        'jose-elias-alvarez/nvim-lsp-ts-utils',
        requires = 'nvim-lua/plenary.nvim',
      },
      {
        'onsails/diaglist.nvim',
        disable = true,
        config = function()
          require('config.diaglist').setup()
        end,
      },
    },
  }

  use {
    'jose-elias-alvarez/null-ls.nvim',
    config = function()
      require('config.null-ls').setup()
    end,
    requires = {
      'neovim/nvim-lspconfig',
      'nvim-lua/plenary.nvim',
    },
  }

  -- completion
  use {
    'hrsh7th/nvim-cmp',
    config = function ()
      require('config.nvim-cmp').setup()
    end,
    requires = {
      {
        'hrsh7th/cmp-nvim-lsp',
      },
      {
        'hrsh7th/cmp-nvim-lsp-signature-help',
      },
      {
        'hrsh7th/cmp-nvim-lsp-document-symbol',
      },
      {
        'saadparwaiz1/cmp_luasnip',
      },
      {
        'tzachar/cmp-tabnine',
        run='./install.sh',
      },
      {
        'hrsh7th/cmp-buffer',
      },
      {
        'hrsh7th/cmp-cmdline',
      },
      {
        'ray-x/cmp-treesitter',
      },
      {
        'hrsh7th/cmp-path',
      },
      {
        'petertriho/cmp-git',
      },
      {
        'hrsh7th/cmp-emoji',
      },
      {
        'rinx/cmp-skkeleton',
        disable = true,
      },
      {
        'onsails/lspkind-nvim',
      },
      {
        'lukas-reineke/cmp-under-comparator',
      },
    },
  }

  -- snippet
  use {
    'L3MON4D3/LuaSnip',
    requires = {
      {
        'rafamadriz/friendly-snippets',
      },
      {
        'kevinhwang91/nvim-hclipboard',
        disable = true,
        -- コマンドからその都度 start しないと有効にならないため、InsertEnter で start するようにしたら有効になった。
        event = 'InsertEnter',
        config = function()
          require('config.nvim-hclipboard').setup()
        end,
      },
    },
    config = function()
      require('config.LuaSnip').setup()
    end
  }

  -- Telescope
  use {
    'nvim-telescope/telescope.nvim',
    config = function()
      require('config.telescope').setup()
    end,
    requires = {
      {
        'nvim-telescope/telescope-frecency.nvim',
        requires = 'tami5/sqlite.lua',
      },
      {
        'nvim-telescope/telescope-smart-history.nvim',
        requires = 'tami5/sqlite.lua',
      },
      {
        'nvim-telescope/telescope-project.nvim',
        disable = true,
      },
      {
        'cljoly/telescope-repo.nvim',
        disable = true,
      },
      {
        'nvim-telescope/telescope-packer.nvim',
        disable = true,
      },
      {
        'nvim-telescope/telescope-fzf-native.nvim',
        run = 'make',
      },
      {
        'jvgrootveld/telescope-zoxide',
        config = function()
          require('config.telescope-zoxide').setup()
        end,
        requires = {
          'nvim-lua/popup.nvim',
          'nvim-lua/plenary.nvim',
        },
      },
      {
        'AckslD/nvim-neoclip.lua',
        disable = true,
        requires = 'tami5/sqlite.lua',
        config = function()
          require('config.nvim-neoclip').setup()
        end,
      },
      { 'nvim-lua/plenary.nvim' },
    },
  }

  -- treesitter
  use {
    'nvim-treesitter/nvim-treesitter',
    config = function()
      require('config.treesitter').setup()
    end,
    run = ':TSUpdate',
    requires = {
      {
        'romgrk/nvim-treesitter-context',
        -- disable = true,
        config = function()
          require('config.nvim-treesitter-context').setup()
        end,
      },
      {
        'lewis6991/spellsitter.nvim',
        disable = true,
        config = function()
          require('config.spellsitter').setup()
        end,
      },
      {
        'nvim-treesitter/nvim-treesitter-refactor',
        disable = true,
      },
      {
        'RRethy/nvim-treesitter-textsubjects',
        -- disable = true,
      },
      {
        'RRethy/nvim-treesitter-endwise',
        -- disable = true,
      },
      {
        'SmiteshP/nvim-gps',
        config = function()
          require('config.nvim-gps').setup()
        end,
      },
      {
        'stevearc/aerial.nvim',
        disable = true,
        config = function()
          require('config.aerial').setup()
        end,
      },
      {
        'nvim-treesitter/nvim-treesitter-textobjects',
      },
      {
        'lukas-reineke/indent-blankline.nvim',
        disable = true,
        config = function()
          require('config.indent-blankline').setup()
        end,
      },
      {
        'yioneko/nvim-yati',
        -- disable = true,
      },
      {
        'm-demare/hlargs.nvim',
        disable = true,
        config = function()
          require('config.hlargs').setup()
        end,
      },
      {
        'p00f/nvim-ts-rainbow',
        -- disable = true,
      },
      {
        'David-Kunz/treesitter-unit',
        -- disable = true,
      },
      {
        'JoosepAlviste/nvim-ts-context-commentstring',
      },
      {
        'windwp/nvim-autopairs',
        -- disable = true,
        config = function()
          require('config.nvim-autopairs').setup()
        end,
      },
      {
        'windwp/nvim-ts-autotag',
        -- disable = true,
      },
      {
        'folke/todo-comments.nvim',
        config = function()
          require('config.todo-comments').setup()
        end,
        requires = {
          'nvim-treesitter/nvim-treesitter',
          'nvim-telescope/telescope.nvim',
          'folke/trouble.nvim',
          'nvim-lua/plenary.nvim',
        },
      },
      {
        'andymass/vim-matchup',
        -- disable = true,
        config = function()
          require('config.matchup').setup()
        end,
      }
    },
  }

  -- color
  use {
    'shaunsingh/nord.nvim',
    config = function()
      require('config.nord').setup()
    end,
  }
  use {
    'norcalli/nvim-colorizer.lua',
    config = function()
      require('config.nvim-colorizer').setup()
    end,
  }

  -- statusline
  use {
   'nvim-lualine/lualine.nvim',
    config = function()
      require('config.lualine').setup()
    end,
    requires = 'kyazdani42/nvim-web-devicons',
  }

  use {
    'akinsho/bufferline.nvim',
    config = function()
      require('config.bufferline').setup()
    end,
    requires = {
      {
        'kazhala/close-buffers.nvim',
        config = function()
          require('config.close-buffers').setup()
        end,
      },
      { 'kyazdani42/nvim-web-devicons' },
    },
  }

  -- trouble
  use {
    'folke/trouble.nvim',
    disable = true,
    requires = 'kyazdani42/nvim-web-devicons',
    config = function()
      require('config.trouble').setup()
    end,
  }

  -- session
  use {
    'jedrzejboczar/possession.nvim',
    disable = true,
    config = function()
      require('config.possession').setup()
    end,
    requires = 'nvim-lua/plenary.nvim',
  }

  -- diff
  use {
    'sindrets/diffview.nvim',
    disable = true,
    config = function()
      require('config.diffview').setup()
    end,
    requires = 'nvim-lua/plenary.nvim',
  }

  -- marks
  use {
    'chentoast/marks.nvim',
    disable = true,
    config = function()
      require('config.marks').setup()
    end,
  }
  use {
    'ThePrimeagen/harpoon',
    disable = true,
    config = function()
      require('config.harpoon').setup()
    end,
    requires = 'nvim-lua/plenary.nvim',
  }

  -- git
  use {
    'lewis6991/gitsigns.nvim',
    config = function()
      require('config.gitsigns').setup()
    end,
    requires = 'nvim-lua/plenary.nvim',
  }
  use {
    'rhysd/git-messenger.vim',
    config = function()
      require('config.git-messenger').setup()
    end,
  }
  use {
    'akinsho/git-conflict.nvim',
    -- TODO: 行削除の位置がおかしくなる
    disable = true,
    config = function()
      require('config.git-conflict').setup()
    end,
  }

  -- search
  use {
    'kevinhwang91/nvim-hlslens',
    config = function()
      require('config.nvim-hlslens').setup()
    end,
    requires = {
      {
        'haya14busa/vim-asterisk',
      },
      {
        'petertriho/nvim-scrollbar',
        config = function()
          require('config.nvim-scrollbar').setup()
        end,
      }
    },
  }

  -- surround
  use {
    'machakann/vim-sandwich',
    config = function()
      require('config.vim-sandwich').setup()
    end,
  }

  -- comment
  use {
    'numToStr/Comment.nvim',
    config = function()
      require('config.comment').setup()
    end,
  }

  -- motion
  use {
    'unblevable/quick-scope',
    config = function()
      require('config.quick-scope').setup()
    end,
  }

  -- trim trailing space
  use {
    'mcauley-penney/tidy.nvim',
    config = function()
      require('tidy').setup()
    end,
  }

  -- IDE
  use {
    'antoinemadec/FixCursorHold.nvim',
    config = function()
      require('config.fix-cursor-hold').setup()
    end,
  }
  use {
    'max397574/better-escape.nvim',
    config = function()
      require('config.better-escape').setup()
    end,
  }

  -- cursor
  use {
    'farmergreg/vim-lastplace',
    config = function()
      require('config.vim-lastplace').setup()
    end,
  }

  -- quickfix
  use {
    'stevearc/qf_helper.nvim',
    config = function()
      require('config.qf_helper').setup()
    end,
  }
  use {
    'kevinhwang91/nvim-bqf',
    config = function()
      require('config.nvim-bqf').setup()
    end,
    requires = 'nvim-treesitter/nvim-treesitter',
  }
  use {
    'luukvbaal/stabilize.nvim',
    disable = true,
    config = function()
      require('stabilize').setup()
    end,
  }

  -- skk
  use {
    'vim-skk/skkeleton',
    config = function()
      require('config.skkeleton').setup()
    end,
    requires = {
      {
        'vim-denops/denops.vim',
      },
      {
        'delphinus/skkeleton_indicator.nvim',
        config = function()
          require('config.skkeleton_indicator').setup()
        end,
      }
    },
  }

  -- ranger
  use {
    'kevinhwang91/rnvimr',
    config = function()
      require('config.rnvimr').setup()
    end,
  }

  -- tig
  use {
    'iberianpig/tig-explorer.vim',
    requires = {
      'rbgrouleff/bclose.vim',
    }
  }

  -- tmux
  use {
    'aserowy/tmux.nvim',
    config = function()
      require('config.tmux').setup()
    end
  }

  -- keymap
  use {
    'folke/which-key.nvim',
    config = function ()
      require('config.which-key').setup()
    end,
  }

  -- terminal
  use {
    'akinsho/toggleterm.nvim',
    config = function()
      require('config.toggleterm').setup()
    end,
  }

  -- register
  use {
    'tversteeg/registers.nvim',
    disable = true,
    config = function()
      require('config.registers').setup()
    end
  }
  use {
    'gbprod/yanky.nvim',
    -- disable = true,
    config = function()
      require('config.yanky').setup()
    end
  }
end


function M.setup()
  -- performance
  require('impatient')

  local packer = require('packer')

  packer.init({
    display = {
      open_fn = function()
        return require('packer.util').float({ border = 'none' })
      end,
    },
    profile = {
      enable = true,
      threshold = 0,
    },
    max_jobs = 10,
  })

  packer.startup(plugins)
end

return M
