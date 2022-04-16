local M = {}

function M.setup()
  -- local packer_bootstrap = false

  -- local function packer_init()
  --   local fn = vim.fn
  --   local install_path = fn.stdpath 'data' .. '/site/pack/packer/start/packer.nvim'
  --   if fn.empty(fn.glob(install_path)) > 0 then
  --     packer_bootstrap = fn.system {
  --       'git',
  --       'clone',
  --       '--depth',
  --       '1',
  --       'https://github.com/wbthomason/packer.nvim',
  --       install_path,
  --     }
  --     vim.cmd [[packadd packer.nvim]]
  --   end
  --   vim.cmd 'autocmd BufWritePost plugins.lua source <afile> | PackerCompile'
  -- end

  -- Plugins
  local function plugins(use)
    -- plugin manager
    use { 'wbthomason/packer.nvim' }

    -- performance
    use 'lewis6991/impatient.nvim'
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
      event = 'VimEnter',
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
          after = 'nvim-lspconfig',
        },
        {
          'jubnzv/virtual-types.nvim',
          module = 'virtualtypes',
        },
        {
          'folke/lsp-colors.nvim',
          config = function()
            require('config.lsp-colors').setup()
          end,
          after = 'nvim-lspconfig',
        },
        {
          'weilbith/nvim-code-action-menu',
          cmd = { 'CodeActionMenu' },
          config = function()
            require('config.nvim-code-action-menu').setup()
          end,
        },
        {
          'b0o/schemastore.nvim',
          module = 'schemastore',
        },
        {
          'jose-elias-alvarez/nvim-lsp-ts-utils',
          cmd = { 'TSLspOrganize', 'TSLspRenameFile', 'TSLspImportAll', 'TSLspImportCurrent', 'TSLspToggleInlayHints' },
          module = 'nvim-lsp-ts-utils',
          requires = 'nvim-lua/plenary.nvim',
        },
        {
          'onsails/diaglist.nvim',
          config = function()
            require('config.diaglist').setup()
          end,
          module = 'diaglist',
        },
      },
    }

    use {
      'jose-elias-alvarez/null-ls.nvim',
      event = 'VimEnter',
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
      keys = { '/', ':' },
      event = 'InsertEnter',
      config = function ()
        require('config.nvim-cmp').setup()
      end,
      requires = {
        {
          'hrsh7th/cmp-nvim-lsp',
          module = 'cmp_nvim_lsp,',
          after = 'nvim-cmp',
        },
        {
          'hrsh7th/cmp-nvim-lsp-signature-help',
          after = 'nvim-cmp',
        },
        {
          'hrsh7th/cmp-nvim-lsp-document-symbol',
          after = 'nvim-cmp',
        },
        {
          'hrsh7th/cmp-vsnip',
          after = 'nvim-cmp',
        },
        {
          'tzachar/cmp-tabnine',
          run='./install.sh',
          after = 'nvim-cmp',
        },
        {
          'hrsh7th/cmp-buffer',
          after = 'nvim-cmp',
        },
        {
          'hrsh7th/cmp-cmdline',
          after = 'nvim-cmp',
        },
        {
          'ray-x/cmp-treesitter',
          after = 'nvim-cmp',
        },
        {
          'hrsh7th/cmp-path',
          after = 'nvim-cmp',
        },
        {
          'petertriho/cmp-git',
          module = 'cmp_git',
        },
        {
          'hrsh7th/cmp-emoji',
          after = 'nvim-cmp',
        },
        {
          'rinx/cmp-skkeleton',
          after = {
            'nvim-cmp',
            'skkeleton',
          },
        },
        {
          'onsails/lspkind-nvim',
          module = 'lspkind',
        },
        {
          'lukas-reineke/cmp-under-comparator',
          module = 'cmp-under-comparator',
        },
      },
    }

    -- snippet
    use {
      'hrsh7th/vim-vsnip',
       requires = {
        'hrsh7th/vim-vsnip-integ',
        'rafamadriz/friendly-snippets',
      },
      after = { 'nvim-cmp' },
    }

    -- Telescope
    use {
      'nvim-telescope/telescope.nvim',
      cmd = { 'Telescope' },
      module = 'telescope',
      config = function()
        require('config.telescope').setup()
      end,
      requires = {
        {
          'nvim-telescope/telescope-frecency.nvim',
          requires = 'tami5/sqlite.lua',
          after = 'telescope.nvim',
        },
        {
          'nvim-telescope/telescope-smart-history.nvim',
          requires = 'tami5/sqlite.lua',
        },
        {
          'nvim-telescope/telescope-project.nvim',
          after = 'telescope.nvim',
        },
        {
          'cljoly/telescope-repo.nvim',
          after = 'telescope.nvim',
        },
        {
          'nvim-telescope/telescope-packer.nvim',
          after = 'telescope.nvim',
        },
        {
          'nvim-telescope/telescope-fzf-native.nvim',
          run = 'make',
        },
        {
          'AckslD/nvim-neoclip.lua',
          -- event = 'TextYankPost',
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
      -- module = 'nvim-treesitter',
      event = 'BufRead',
      config = function()
        require('config.treesitter').setup()
      end,
      run = ':TSUpdate',
      requires = {
        {
          'romgrk/nvim-treesitter-context',
          event = 'CursorMoved',
          config = function()
            require('config.nvim-treesitter-context').setup()
          end,
        },
        {
          'lewis6991/spellsitter.nvim',
          event = 'InsertEnter',
          config = function()
            require('config.spellsitter').setup()
          end,
        },
        {
          'nvim-treesitter/nvim-treesitter-refactor',
          after = 'nvim-treesitter',
        },
        {
          'RRethy/nvim-treesitter-textsubjects',
          module = 'nvim-treesitter.textsubjects',
          -- after = 'nvim-treesitter',
        },
        {
          'RRethy/nvim-treesitter-endwise',
          event = 'InsertEnter',
        },
        {
          'SmiteshP/nvim-gps',
          module = 'nvim-gps',
          config = function()
            require('config.nvim-gps').setup()
          end,
        },
        {
          'stevearc/aerial.nvim',
          module = 'aerial',
          cmd = { 'AerialToggle', 'AerialNext', 'AerialPrev' },
          config = function()
            require('config.aerial').setup()
          end,
        },
        {
          'nvim-treesitter/nvim-treesitter-textobjects',
          module = 'nvim-treesitter.textobjects',
          -- after = 'nvim-treesitter',
        },
        {
          'lukas-reineke/indent-blankline.nvim',
          event = 'CursorMoved',
          config = function()
            require('config.indent-blankline').setup()
          end,
        },
        {
          'yioneko/nvim-yati',
          after = 'nvim-treesitter',
        },
        {
          'm-demare/hlargs.nvim',
          config = function()
            require('config.hlargs').setup()
          end,
          after = 'nvim-treesitter',
        },
        {
          'p00f/nvim-ts-rainbow',
          after = 'nvim-treesitter',
        },
        {
          'David-Kunz/treesitter-unit',
          module = 'treesitter-unit',
        },
        {
          'JoosepAlviste/nvim-ts-context-commentstring',
          after = 'Comment.nvim',
        },
        {
          'windwp/nvim-autopairs',
          config = function()
            require('config.nvim-autopairs').setup()
          end,
          after = 'nvim-treesitter',
        },
        {
          'windwp/nvim-ts-autotag',
          event = 'InsertEnter',
          config = function()
            require('config.nvim-ts-autotag').setup()
          end,
        },
        {
          'folke/todo-comments.nvim',
          cmd = { 'TodoTelescope', 'TodoTrouble', 'TodoQuickFix', 'TodoLocList' },
          config = function()
            require('config.todo-comments').setup()
          end,
          after = 'nvim-treesitter',
          requires = {
            'nvim-treesitter/nvim-treesitter',
            'nvim-telescope/telescope.nvim',
            'folke/trouble.nvim',
            'nvim-lua/plenary.nvim',
          },
        },
        {
          'andymass/vim-matchup',
          after = 'nvim-treesitter',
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
      event ='BufReadPre',
      cmd = { 'ColorizerToggle', 'ColorizerReloadAllBuffers' },
      config = function()
        require('config.nvim-colorizer').setup()
      end,
    }

    -- statusline
    use {
     'nvim-lualine/lualine.nvim',
      event = 'VimEnter',
      after = 'nvim-treesitter',
      config = function()
        require('config.lualine').setup()
      end,
      requires = 'kyazdani42/nvim-web-devicons',
    }

    use {
      'akinsho/bufferline.nvim',
      cmd = { 'BufferLineGoToBuffer', 'BufferLinePick' },
      event = 'BufReadPre',
      config = function()
        require('config.bufferline').setup()
      end,
      requires = {
        {
          'kazhala/close-buffers.nvim',
          module = 'close_buffers',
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
      cmd = { 'TroubleToggle', 'Trouble' },
      requires = 'kyazdani42/nvim-web-devicons',
      config = function()
        require('config.trouble').setup()
      end,
    }

    -- session
    use {
      'jedrzejboczar/possession.nvim',
      after = 'telescope.nvim',
      cmd = { 'PossessionSave', 'PossessionShow', 'PossessionLoad', 'PossessionListvim', 'PossessionDelete', 'PossessionMigrate' },
      config = function()
        require('config.possession').setup()
      end,
      requires = 'nvim-lua/plenary.nvim',
    }

    -- diff
    use {
      'sindrets/diffview.nvim',
      cmd = { 'DiffviewOpen', 'DiffviewClose', 'DiffviewToggleFiles', 'DiffviewFocusFiles', 'DiffviewFileHistory', 'DiffviewOpen', 'DiffviewRefresh' },
      config = function()
        require('config.diffview').setup()
      end,
      requires = 'nvim-lua/plenary.nvim',
    }

    -- marks
    use {
      'chentau/marks.nvim',
      event = 'VimEnter',
      config = function()
        require('config.marks').setup()
      end,
    }
    use {
      'ThePrimeagen/harpoon',
      after = 'telescope.nvim',
      module = { 'harpoon.mark', 'harpoon.ui' },
      config = function()
        require('config.harpoon').setup()
      end,
      requires = 'nvim-lua/plenary.nvim',
    }

    -- git
    use {
      'lewis6991/gitsigns.nvim',
      event = 'VimEnter',
      module = { 'gitsigns.actions' },
      config = function()
        require('config.gitsigns').setup()
      end,
      requires = 'nvim-lua/plenary.nvim',
    }
    use {
      'rhysd/git-messenger.vim',
      cmd = { 'GitMessenger' },
      config = function()
        require('config.git-messenger').setup()
      end,
    }
    use {
      'akinsho/git-conflict.nvim',
      cmd = { 'GitConflictNextConflict', 'GitConflictPrevConflict', 'GitConflictListQf' },
      config = function()
        require('config.git-conflict').setup()
      end,
    }

    -- search
    use {
      'kevinhwang91/nvim-hlslens',
      module = 'hlslens',
      event = { 'VimEnter', 'InsertEnter', 'CmdlineEnter' },
      config = function()
        require('config.nvim-hlslens').setup()
      end,
      requires = {
        {
          'haya14busa/vim-asterisk',
          keys = { '<Plug>(asterisk-z*)', '<Plug>(asterisk-z#)', '<Plug>(asterisk-gz*)', '<Plug>(asterisk-gz#)' },
          after = 'nvim-hlslens',
        },
        {
          'petertriho/nvim-scrollbar',
          config = function()
            require('config.nvim-scrollbar').setup()
          end,
          after = 'nvim-hlslens',
        }
      },
    }

    -- surround
    use {
      'machakann/vim-sandwich',
      event = 'CursorMoved',
      config = function()
        require('config.vim-sandwich').setup()
      end,
    }

    -- comment
    use {
      'numToStr/Comment.nvim',
      keys = { 'gc', 'gcc', 'gbc' },
      config = function()
        require('config.comment').setup()
      end,
    }

    -- motion
    use {
      'unblevable/quick-scope',
      -- event = 'CursorMoved',
      config = function()
        require('config.quick-scope').setup()
      end,
    }

    -- trim trailing space
    use {
      'mcauley-penney/tidy.nvim',
      event = 'BufWritePre',
    }

    -- IDE
    use {
      'antoinemadec/FixCursorHold.nvim',
      event = 'CursorMoved',
      config = function()
        require('config.fix-cursor-hold').setup()
      end,
    }
    use {
      'max397574/better-escape.nvim',
      event = 'InsertEnter',
      config = function()
        require('config.better-escape').setup()
      end,
    }

    -- cursor
    use {
      'farmergreg/vim-lastplace',
      event = 'CursorMoved',
      config = function()
        require('config.vim-lastplace').setup()
      end,
    }

    -- quickfix
    use {
      'stevearc/qf_helper.nvim',
      cmd = { 'QNext', 'QPrev', 'QFToggle', 'LLNext', 'LLPrev', 'LLToggle' },
      ft = { 'qf' },
      config = function()
        require('config.qf_helper').setup()
      end,
    }
    use {
      'kevinhwang91/nvim-bqf',
      ft = { 'qf' },
      config = function()
        require('config.nvim-bqf').setup()
      end,
      requires = 'nvim-treesitter/nvim-treesitter',
    }
    use {
      'luukvbaal/stabilize.nvim',
      ft = { 'qf' },
      config = function()
        require('stabilize').setup()
      end,
    }

    -- skk
    use {
      'vim-skk/skkeleton',
      event = 'VimEnter',
      config = function()
        require('config.skkeleton').setup()
      end,
      requires = {
        { 'vim-denops/denops.vim' },
        {
          'delphinus/skkeleton_indicator.nvim',
          config = function()
            require('config.skkeleton_indicator').setup()
          end,
          event = 'InsertEnter',
        }
      },
    }

    -- ranger
    use {
      'kevinhwang91/rnvimr',
      cmd = { 'RnvimrToggle' },
      config = function()
        require('config.rnvimr').setup()
      end,
    }

    -- tig
    use {
      'iberianpig/tig-explorer.vim',
      cmd = { 'Tig', 'TigStatus', 'TigOpenCurrentFile' },
      requires = 'rbgrouleff/bclose.vim'
    }

    -- tmux
    use {
      'aserowy/tmux.nvim',
      module = 'tmux',
      config = function()
        require('config.tmux').setup()
      end
    }

    -- key bindings
    use {
      'folke/which-key.nvim',
      keys = { '<Space>', ',' },
      -- keys = { vim.g.mapleader, vim.g.maplocalleader },
      module = 'which-key',
      config = function ()
        require('config.which-key').setup()
      end,
    }

    -- Terminal
    use {
      'akinsho/toggleterm.nvim',
      keys = { [[<C-\>]] },
      cmd = { 'ToggleTerm', 'TermExec', 'TigToggle' },
      module = { 'toggleterm', 'toggleterm.terminal' },
      config = function()
        require('config.toggleterm').setup()
      end,
    }

    -- Register
    use {
      'tversteeg/registers.nvim',
      keys = {
        { 'n', '"' },
        { 'i', '<C-R>' },
        { 'v', '"' },
      },
      config = function()
        require('config.registers').setup()
      end
    }

    -- Bootstrap Neovim
    -- if packer_bootstrap then
    --   print 'Restart Neovim required after installation!'
    --   require('packer').sync()
    -- end
  end

  -- Init and start packer
  -- packer_init()
  --
  -- Performance
  pcall(require, 'impatient')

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
