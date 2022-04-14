local M = {}

function M.setup()
  local packer_bootstrap = false

  -- packer.nvim configuration
  local conf = {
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
  }

  local function packer_init()
    local fn = vim.fn
    local install_path = fn.stdpath 'data' .. '/site/pack/packer/start/packer.nvim'
    if fn.empty(fn.glob(install_path)) > 0 then
      packer_bootstrap = fn.system {
        'git',
        'clone',
        '--depth',
        '1',
        'https://github.com/wbthomason/packer.nvim',
        install_path,
      }
      vim.cmd [[packadd packer.nvim]]
    end
    vim.cmd 'autocmd BufWritePost plugins.lua source <afile> | PackerCompile'
  end

  -- Plugins
  local function plugins(use)
    -- plugin manager
    use {
      'wbthomason/packer.nvim',
      -- opt = true,
    }

    -- colorscheme
    use {
      'shaunsingh/nord.nvim',
      config = function()
        require('config.nord').setup()
      end,
    }
    use { 'xiyaowong/nvim-transparent', config = [[require('config.nvim-transparent')]] }
    use { 'norcalli/nvim-colorizer.lua', config = [[require('config.nvim-colorizer')]] }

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
    use { 'folke/trouble.nvim', requires = 'kyazdani42/nvim-web-devicons', config = [[require('config.trouble')]] }
    use { 'j-hui/fidget.nvim', config = [[require('config.fidget')]] }
    use 'jubnzv/virtual-types.nvim'
    use { 'jose-elias-alvarez/null-ls.nvim', config = [[require('config.null-ls')]], requires = 'nvim-lua/plenary.nvim' }
    use { 'folke/lsp-colors.nvim', config = [[require('config.lsp-colors')]] }
    use { 'weilbith/nvim-code-action-menu', config = [[require('config.nvim-code-action-menu')]] }
    use { 'lukas-reineke/lsp-format.nvim', disable = true }

    -- completion
    use { 'hrsh7th/nvim-cmp', config = [[require('config.nvim-cmp')]], commit = '4f1358e659d51c69055ac935e618b684cf4f1429' }
    use { 'hrsh7th/cmp-nvim-lsp', requires = 'hrsh7th/nvim-cmp' }
    use { 'hrsh7th/cmp-nvim-lsp-signature-help', requires = 'hrsh7th/nvim-cmp' }
    use { 'hrsh7th/cmp-nvim-lsp-document-symbol', requires = 'hrsh7th/nvim-cmp' }
    use { 'hrsh7th/cmp-vsnip', requires = { 'hrsh7th/nvim-cmp', 'hrsh7th/vim-vsnip' } }
    use { 'onsails/lspkind-nvim', requires = 'hrsh7th/nvim-cmp' }
    use { 'tzachar/cmp-tabnine', run='./install.sh', requires = 'hrsh7th/nvim-cmp' }
    use { 'hrsh7th/cmp-buffer', requires = 'hrsh7th/nvim-cmp' }
    use { 'hrsh7th/cmp-cmdline', requires = 'hrsh7th/nvim-cmp' }
    use { 'ray-x/cmp-treesitter', requires = 'hrsh7th/nvim-cmp' }
    use { 'hrsh7th/cmp-path', requires = 'hrsh7th/nvim-cmp' }
    use { 'petertriho/cmp-git', requires = 'hrsh7th/nvim-cmp' }
    use { 'hrsh7th/cmp-emoji', requires = 'hrsh7th/nvim-cmp' }
    use { 'romgrk/nvim-treesitter-context', config = [[require('config.nvim-treesitter-context')]], requires = 'nvim-treesitter/nvim-treesitter' }
    use 'lukas-reineke/cmp-under-comparator'

    -- snippet
    use { 'hrsh7th/vim-vsnip' }
    use { 'hrsh7th/vim-vsnip-integ', requires = 'hrsh7th/vim-vsnip' }
    use { 'rafamadriz/friendly-snippets' }

    -- syntax hightlight
    use { 'nvim-treesitter/nvim-treesitter', config = [[require('config.treesitter')]], run = ':TSUpdate' }
    use { 'lewis6991/spellsitter.nvim', config = [[require('config.spellsitter')]], requires = 'nvim-treesitter/nvim-treesitter' }
    -- related treesitter
    use { 'nvim-treesitter/nvim-treesitter-refactor', requires = 'nvim-treesitter/nvim-treesitter' }
    use { 'RRethy/nvim-treesitter-textsubjects', requires = 'nvim-treesitter/nvim-treesitter' }
    use { 'RRethy/nvim-treesitter-endwise', requires = 'nvim-treesitter/nvim-treesitter' }
    use { 'SmiteshP/nvim-gps', config = [[require('config.nvim-gps')]], requires = 'nvim-treesitter/nvim-treesitter' }
    use { 'stevearc/aerial.nvim', config = [[require('config.aerial')]], requires = 'nvim-treesitter/nvim-treesitter' }
    use { 'nvim-treesitter/nvim-treesitter-textobjects', requires = 'nvim-treesitter/nvim-treesitter' }
    use { 'lukas-reineke/indent-blankline.nvim', event = 'BufReadPre', config = [[require('config.indent-blankline')]], requires = 'nvim-treesitter/nvim-treesitter' }
    use { 'yioneko/nvim-yati', requires = 'nvim-treesitter/nvim-treesitter' }
    use { 'm-demare/hlargs.nvim', config = [[require('config.hlargs')]], requires = 'nvim-treesitter/nvim-treesitter' }
    use { 'p00f/nvim-ts-rainbow', requires = 'nvim-treesitter/nvim-treesitter' }
    use { 'David-Kunz/treesitter-unit', requires = 'nvim-treesitter/nvim-treesitter' }

    -- marks
    use { 'chentau/marks.nvim', config = [[require('config.marks')]] }
    use { 'ThePrimeagen/harpoon', config = [[require('config.harpoon')]], requires = 'nvim-lua/plenary.nvim' }

    -- git
    use { 'lewis6991/gitsigns.nvim', config = [[require('config.gitsigns')]], requires = 'nvim-lua/plenary.nvim' }
    use { 'rhysd/git-messenger.vim', config = [[require('config.git-messenger')]] }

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
    use { 'akinsho/bufferline.nvim', config = [[require('config.bufferline')]], requires = 'kyazdani42/nvim-web-devicons' }

    -- search
    use { 'kevinhwang91/nvim-hlslens', config = [[require('config.nvim-hlslens')]] }
    use 'haya14busa/vim-asterisk'
    use {
      'nvim-telescope/telescope.nvim',
      config = function()
        require('config.telescope').setup()
      end,
      requires = 'nvim-lua/plenary.nvim',
    }
    use { 'nvim-telescope/telescope-frecency.nvim', requires = 'tami5/sqlite.lua' }
    use { 'nvim-telescope/telescope-project.nvim', requires = 'nvim-telescope/telescope.nvim' }
    use { 'cljoly/telescope-repo.nvim', requires = 'nvim-telescope/telescope.nvim' }
    use { 'nvim-telescope/telescope-file-browser.nvim', requires = 'nvim-telescope/telescope.nvim' }
    use { 'nvim-telescope/telescope-packer.nvim', requires = 'nvim-telescope/telescope.nvim' }
    use { 'nvim-telescope/telescope-fzf-native.nvim', run = 'make' }

    -- icon
    use { 'kyazdani42/nvim-web-devicons', config = [[require('config.nvim-web-devicons')]] }

    -- surround
    use {
      'machakann/vim-sandwich',
      config = function()
        require('config.vim-sandwich').setup()
      end,
    }

    -- comment
    use { 'numToStr/Comment.nvim', keys = { 'gc', 'gcc', 'gbc' }, config = [[require('config.comment')]] }
    use { 'JoosepAlviste/nvim-ts-context-commentstring', require = 'nvim-treesitter/nvim-treesitter' }

    -- auto pairs
    use { 'windwp/nvim-autopairs', config = [[require('config.nvim-autopairs')]], requires = 'nvim-treesitter' }

    -- auto tag
    use { 'windwp/nvim-ts-autotag', config = [[require('config.nvim-ts-autotag')]], requires = 'nvim-treesitter' }

    -- performance
    use 'lewis6991/impatient.nvim'
    use { 'nathom/filetype.nvim', config = [[vim.g.did_load_filetypes = 1]] }
    use { 'dstein64/vim-startuptime', cmd = 'StartupTime' }

    -- motion
    use {
      'unblevable/quick-scope',
      config = function()
        require('config.quick-scope').setup()
      end,
    }
    use { 'andymass/vim-matchup', config = [[require('config.matchup')]], event = 'User ActuallyEditing' }

    -- trim trailing space
    use { 'mcauley-penney/tidy.nvim', event = 'BufWritePre' }

    -- buffer
    use { 'kazhala/close-buffers.nvim', config = [[require('config.close-buffers')]] }

    -- IDE
    use { 'antoinemadec/FixCursorHold.nvim', event = 'BufReadPre', config = [[require('config.fix-cursor-hold')]] }
    use { 'max397574/better-escape.nvim', event = { 'InsertEnter' }, config = [[require('config.better-escape')]] }

    -- cursor
    use { 'farmergreg/vim-lastplace', config = [[require('config.vim-lastplace')]] }

    -- quickfix
    use { 'stevearc/qf_helper.nvim', config = [[require('config.qf_helper')]] }
    use { 'kevinhwang91/nvim-bqf', config = [[require('config.nvim-bqf')]], ft = 'qf', requires = 'nvim-treesitter/nvim-treesitter' }
    use { 'luukvbaal/stabilize.nvim', config = function() require('stabilize').setup() end }

    -- skk
    use { 'vim-skk/skkeleton', config = [[require('config.skkeleton')]], requires = 'vim-denops/denops.vim' }
    use { 'rinx/cmp-skkeleton', after = { 'nvim-cmp', 'skkeleton' } }
    use {
      'delphinus/skkeleton_indicator.nvim',
      config = function()
        require('config.skkeleton_indicator').setup()
      end,
      requires = 'vim-skk/skkeleton',
    }

    -- ranger
    use { 'kevinhwang91/rnvimr', config = [[require('config.rnvimr')]] }

    -- tig
    use {
      'iberianpig/tig-explorer.vim',
      requires = 'rbgrouleff/bclose.vim'
    }

    -- fzf
    -- use { 'junegunn/fzf.vim', config = [[require('config.fzf')]], requires = 'junegunn/fzf' }

    -- window manager
    use { 'simeji/winresizer', config = [[require('config.winresizer')]] }

    -- tmux
    use { 'christoomey/vim-tmux-navigator', config = [[require('config.vim-tmux-navigator')]] }

    -- todo
    use { 'folke/todo-comments.nvim', config = [[require('config.todo-comments')]], requires = 'nvim-lua/plenary.nvim' }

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
    use { 'tversteeg/registers.nvim', config = [[require('config.registers')]] }

    -- Scrollbar
    use {
      'petertriho/nvim-scrollbar',
      config = function()
        require('config.nvim-scrollbar').setup()
      end
    }

    -- Bootstrap Neovim
    if packer_bootstrap then
      print 'Restart Neovim required after installation!'
      require('packer').sync()
    end
  end

  -- Init and start packer
  packer_init()
  local packer = require('packer')

  -- Performance
  pcall(require, 'impatient')

  packer.init(conf)
  packer.startup(plugins)
end

return M
