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
    use {
      'wbthomason/packer.nvim',
      opt = true,
    }

    -- colorscheme
    use {
      'shaunsingh/nord.nvim',
      config = function()
        require('config.nord').setup()
      end,
    }
    use {
      'xiyaowong/nvim-transparent',
      config = function()
        require('config.nvim-transparent').setup()
      end,
    }
    use {
      'norcalli/nvim-colorizer.lua',
      config = function()
        require('config.nvim-colorizer').setup()
      end,
    }

    -- lsp
    use {
      'neovim/nvim-lspconfig',
      event = 'VimEnter',
      config = function()
        require('config.nvim-lspconfig').setup()
      end,
    }
    use { 'williamboman/nvim-lsp-installer' }

    -- related lsp
    use {
      'folke/trouble.nvim',
      requires = 'kyazdani42/nvim-web-devicons',
      config = function()
        require('config.trouble').setup()
      end,
    }
    use {
      'j-hui/fidget.nvim',
      config = function()
        require('config.fidget').setup()
      end,
    }
    use { 'jubnzv/virtual-types.nvim' }
    use {
      'jose-elias-alvarez/null-ls.nvim',
      config = function()
        require('config.null-ls').setup()
      end,
      requires = 'nvim-lua/plenary.nvim',
    }
    use {
      'folke/lsp-colors.nvim',
      config = function()
        require('config.lsp-colors').setup()
      end,
    }
    use {
      'weilbith/nvim-code-action-menu',
      config = function()
        require('config.nvim-code-action-menu').setup()
      end,
    }
    use {
      'lukas-reineke/lsp-format.nvim',
      disable = true,
    }

    -- completion
    use {
      'hrsh7th/nvim-cmp',
      config = function ()
        require('config.nvim-cmp').setup()
      end,
    }
    use {
      'hrsh7th/cmp-nvim-lsp',
      requires = 'hrsh7th/nvim-cmp',
    }
    use {
      'hrsh7th/cmp-nvim-lsp-signature-help',
      requires = 'hrsh7th/nvim-cmp',
    }
    use {
      'hrsh7th/cmp-nvim-lsp-document-symbol',
      requires = 'hrsh7th/nvim-cmp',
    }
    use {
      'hrsh7th/cmp-vsnip',
      requires = {
        'hrsh7th/nvim-cmp',
        'hrsh7th/vim-vsnip',
      },
    }
    use {
      'onsails/lspkind-nvim',
      requires = 'hrsh7th/nvim-cmp',
    }
    use {
      'tzachar/cmp-tabnine',
      run='./install.sh',
      requires = 'hrsh7th/nvim-cmp',
    }
    use {
      'hrsh7th/cmp-buffer',
      requires = 'hrsh7th/nvim-cmp',
    }
    use {
      'hrsh7th/cmp-cmdline',
      requires = 'hrsh7th/nvim-cmp',
    }
    use {
      'ray-x/cmp-treesitter',
      requires = 'hrsh7th/nvim-cmp',
    }
    use {
      'hrsh7th/cmp-path',
      requires = 'hrsh7th/nvim-cmp',
    }
    use {
      'petertriho/cmp-git',
      requires = 'hrsh7th/nvim-cmp',
    }
    use {
      'hrsh7th/cmp-emoji',
      requires = 'hrsh7th/nvim-cmp',
    }
    use {
      'romgrk/nvim-treesitter-context',
      config = function()
        require('config.nvim-treesitter-context').setup()
      end,
      requires = 'nvim-treesitter/nvim-treesitter',
    }
    use 'lukas-reineke/cmp-under-comparator'

    -- snippet
    use { 'hrsh7th/vim-vsnip' }
    use {
      'hrsh7th/vim-vsnip-integ',
      requires = 'hrsh7th/vim-vsnip',
    }
    use { 'rafamadriz/friendly-snippets' }

    -- syntax hightlight
    use {
      'nvim-treesitter/nvim-treesitter',
      config = function()
        require('config.treesitter').setup()
      end,
      run = ':TSUpdate',
    }
    use {
      'lewis6991/spellsitter.nvim',
      config = function()
        require('config.spellsitter').setup()
      end,
      requires = 'nvim-treesitter/nvim-treesitter',
    }

    -- related treesitter
    use {
      'nvim-treesitter/nvim-treesitter-refactor',
      requires = 'nvim-treesitter/nvim-treesitter',
    }
    use {
      'RRethy/nvim-treesitter-textsubjects',
      requires = 'nvim-treesitter/nvim-treesitter',
    }
    use {
      'RRethy/nvim-treesitter-endwise',
      requires = 'nvim-treesitter/nvim-treesitter',
    }
    use {
      'SmiteshP/nvim-gps',
      config = function()
        require('config.nvim-gps').setup()
      end,
      requires = 'nvim-treesitter/nvim-treesitter',
    }
    use {
      'stevearc/aerial.nvim',
      config = function()
        require('config.aerial').setup()
      end,
      requires = 'nvim-treesitter/nvim-treesitter',
    }
    use {
      'nvim-treesitter/nvim-treesitter-textobjects',
      requires = 'nvim-treesitter/nvim-treesitter',
    }
    use {
      'lukas-reineke/indent-blankline.nvim',
      event ='BufReadPre',
      config = function()
        require('config.indent-blankline').setup()
      end,
      requires = 'nvim-treesitter/nvim-treesitter',
    }
    use {
      'yioneko/nvim-yati',
      requires = 'nvim-treesitter/nvim-treesitter',
    }
    use {
      'm-demare/hlargs.nvim',
      config = function()
        require('config.hlargs').setup()
      end,
      requires = 'nvim-treesitter/nvim-treesitter',
    }
    use {
      'p00f/nvim-ts-rainbow',
      requires = 'nvim-treesitter/nvim-treesitter',
    }
    use {
      'David-Kunz/treesitter-unit',
      requires = 'nvim-treesitter/nvim-treesitter',
    }

    -- marks
    use {
      'chentau/marks.nvim',
      config = function()
        require('config.marks').setup()
      end,
    }
    use {
      'ThePrimeagen/harpoon',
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

    -- statusline
    use {
     'nvim-lualine/lualine.nvim',
      config = function()
        require('config.lualine').setup()
      end,
      requires = {
        'kyazdani42/nvim-web-devicons',
        opt = true,
      },
    }
    use {
      'akinsho/bufferline.nvim',
      config = function()
        require('config.bufferline').setup()
      end,
      requires = 'kyazdani42/nvim-web-devicons',
    }

    -- search
    use {
      'kevinhwang91/nvim-hlslens',
      config = function()
        require('config.nvim-hlslens').setup()
      end,
    }
    use { 'haya14busa/vim-asterisk' }
    use {
      'nvim-telescope/telescope.nvim',
      config = function()
        require('config.telescope').setup()
      end,
      requires = 'nvim-lua/plenary.nvim',
    }
    use {
      'nvim-telescope/telescope-frecency.nvim',
      requires = 'tami5/sqlite.lua',
    }
    use {
      'nvim-telescope/telescope-project.nvim',
      requires = 'nvim-telescope/telescope.nvim',
    }
    use {
      'cljoly/telescope-repo.nvim',
      requires = 'nvim-telescope/telescope.nvim',
    }
    use {
      'nvim-telescope/telescope-file-browser.nvim',
      requires = 'nvim-telescope/telescope.nvim',
    }
    use {
      'nvim-telescope/telescope-packer.nvim',
      requires = 'nvim-telescope/telescope.nvim',
    }
    use {
      'nvim-telescope/telescope-fzf-native.nvim',
      run = 'make',
    }

    -- icon
    use {
      'kyazdani42/nvim-web-devicons',
      config = function()
        require('config.nvim-web-devicons').setup()
      end,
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
      keys = { 'gc', 'gcc', 'gbc' },
      config = function()
        require('config.comment').setup()
      end,
    }
    use {
      'JoosepAlviste/nvim-ts-context-commentstring',
      require = 'nvim-treesitter/nvim-treesitter',
    }

    -- auto pairs
    use {
      'windwp/nvim-autopairs',
      config = function()
        require('config.nvim-autopairs').setup()
      end,
      requires = 'nvim-treesitter',
    }

    -- auto tag
    use {
      'windwp/nvim-ts-autotag',
      config = function()
        require('config.nvim-ts-autotag').setup()
      end,
      requires = 'nvim-treesitter',
    }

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

    -- motion
    use {
      'unblevable/quick-scope',
      config = function()
        require('config.quick-scope').setup()
      end,
    }
    use {
      'andymass/vim-matchup',
      config = function()
        require('config.matchup').setup()
      end,
      event = 'User ActuallyEditing',
    }

    -- trim trailing space
    use {
      'mcauley-penney/tidy.nvim',
      event = 'BufWritePre',
    }

    -- buffer
    use {
      'kazhala/close-buffers.nvim',
      config = function()
        require('config.close-buffers').setup()
      end,
    }

    -- IDE
    use {
      'antoinemadec/FixCursorHold.nvim',
      event = 'BufReadPre',
      config = function()
        require('config.fix-cursor-hold').setup()
      end,
    }
    use {
      'max397574/better-escape.nvim',
      event = { 'InsertEnter' },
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
      ft = 'qf',
      requires = 'nvim-treesitter/nvim-treesitter',
    }
    use {
      'luukvbaal/stabilize.nvim',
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
      requires = 'vim-denops/denops.vim',
    }
    use {
      'rinx/cmp-skkeleton',
      after = { 'nvim-cmp', 'skkeleton' },
    }
    use {
      'delphinus/skkeleton_indicator.nvim',
      config = function()
        require('config.skkeleton_indicator').setup()
      end,
      requires = 'vim-skk/skkeleton',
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
      requires = 'rbgrouleff/bclose.vim'
    }

    -- window manager
    use {
      'simeji/winresizer',
      config = function()
        require('config.winresizer').setup()
      end,
    }

    -- tmux
    use {
      'christoomey/vim-tmux-navigator',
      config = function()
        require('config.vim-tmux-navigator').setup()
      end,
    }

    -- todo
    use {
      'folke/todo-comments.nvim',
      config = function()
        require('config.todo-comments').setup()
      end,
      requires = 'nvim-lua/plenary.nvim',
    }

    -- key bindings
    use {
      'folke/which-key.nvim',
      event = 'VimEnter',
      config = function ()
        require('config.which-key').setup()
      end,
    }

    -- Terminal
    use {
      'akinsho/toggleterm.nvim',
      config = function()
        require('config.toggleterm').setup()
      end,
    }

    -- Register
    use {
      'tversteeg/registers.nvim',
      config = function()
        require('config.registers').setup()
      end
    }

    -- Scrollbar
    use {
      'petertriho/nvim-scrollbar',
      config = function()
        require('config.nvim-scrollbar').setup()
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
