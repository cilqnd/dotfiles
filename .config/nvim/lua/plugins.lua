local M = {}

function M.setup()
  -- Indicate first time installation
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
      threshold = 0, -- the amount in ms that a plugins load time must be over for it to be included in the profile
    },
    max_jobs = 10,
  }

  -- Check if packer.nvim is installed
  -- Run PackerCompile if there are changes in this file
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
    use { 'wbthomason/packer.nvim' }

    -- lsp
    use {
      'neovim/nvim-lspconfig',
      event = 'VimEnter',
      config = function()
        require('config.nvim-lspconfig').setup()
      end,
    }
    use { 'williamboman/nvim-lsp-installer', config = [[require('config.nvim-lsp-installer')]] }
    -- related lsp
    -- use { 'ray-x/lsp_signature.nvim', config = [[require('config.lsp_signature')]] }
    use { 'folke/trouble.nvim', requires = 'kyazdani42/nvim-web-devicons', config = [[require('config.trouble')]] }
    use { 'j-hui/fidget.nvim', config = [[require('config.fidget')]] }
    use 'jubnzv/virtual-types.nvim'
    use { 'jose-elias-alvarez/null-ls.nvim', config = [[require('config.null-ls')]], requires = 'nvim-lua/plenary.nvim' }
    use { 'RRethy/vim-illuminate', disable = true }

    -- completion
    use { 'hrsh7th/nvim-cmp', config = [[require('config.nvim-cmp')]] }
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
    -- use { 'hrsh7th/vim-vsnip', config = [[require('config.vim-vsnip')]] }
    use { 'hrsh7th/vim-vsnip' }
    use { 'hrsh7th/vim-vsnip-integ', requires = 'hrsh7th/vim-vsnip' }
    use { 'rafamadriz/friendly-snippets' }

    -- syntax hightlight
    use { 'nvim-treesitter/nvim-treesitter', config = [[require('config.treesitter')]], run = ':TSUpdate' }
    use { 'lewis6991/spellsitter.nvim', config = [[require('config.spellsitter')]], requires = 'nvim-treesitter/nvim-treesitter' }
    -- related treesitter
    use { 'RRethy/nvim-treesitter-textsubjects', requires = 'nvim-treesitter/nvim-treesitter' }
    use { 'nvim-treesitter/nvim-treesitter-refactor', requires = 'nvim-treesitter/nvim-treesitter' }
    use { 'RRethy/nvim-treesitter-endwise', requires = 'nvim-treesitter/nvim-treesitter' }
    use { 'SmiteshP/nvim-gps', config = [[require('config.nvim-gps')]], requires = 'nvim-treesitter/nvim-treesitter' }
    use { 'stevearc/aerial.nvim', config = [[require('config.aerial')]], requires = 'nvim-treesitter/nvim-treesitter' }
    use { 'nvim-treesitter/nvim-treesitter-textobjects', requires = 'nvim-treesitter/nvim-treesitter' }
    use { 'lukas-reineke/indent-blankline.nvim', event = 'BufReadPre', config = [[require('config.indent-blankline')]], requires = 'nvim-treesitter/nvim-treesitter' }

    -- marks
    use { 'chentau/marks.nvim', config = [[require('config.marks')]] }
    use { 'ThePrimeagen/harpoon', config = [[require('config.harpoon')]], requires = 'nvim-lua/plenary.nvim' }

    -- git
    use { 'lewis6991/gitsigns.nvim', config = [[require('config.gitsigns')]], requires = 'nvim-lua/plenary.nvim' }
    use { 'rhysd/git-messenger.vim', config = [[require('config.git-messenger')]] }

    -- colorscheme
    use { 'shaunsingh/nord.nvim', config = [[require('config.nord')]] }
    use { 'xiyaowong/nvim-transparent', config = [[require('config.nvim-transparent')]] }
    use { 'norcalli/nvim-colorizer.lua', config = [[require('config.nvim-colorizer')]] }

    -- statusline
    use { 'nvim-lualine/lualine.nvim', config = [[require('config.lualine')]], requires = { 'kyazdani42/nvim-web-devicons', opt = true } }
    use { 'akinsho/bufferline.nvim', config = [[require('config.bufferline')]], requires = 'kyazdani42/nvim-web-devicons' }

    -- search
    use { 'kevinhwang91/nvim-hlslens', config = [[require('config.nvim-hlslens')]] }
    use 'haya14busa/vim-asterisk'
    use { 'nvim-telescope/telescope.nvim', config = [[require('config.telescope')]], requires = 'nvim-lua/plenary.nvim' }
    use { 'nvim-telescope/telescope-frecency.nvim', requires = 'tami5/sqlite.lua' }
    use { 'nvim-telescope/telescope-project.nvim', requires = 'nvim-telescope/telescope.nvim' }
    use { 'cljoly/telescope-repo.nvim', requires = 'nvim-telescope/telescope.nvim' }
    use { 'nvim-telescope/telescope-file-browser.nvim', requires = 'nvim-telescope/telescope.nvim' }
    use { 'nvim-telescope/telescope-packer.nvim', requires = 'nvim-telescope/telescope.nvim' }

    -- icon
    use { 'kyazdani42/nvim-web-devicons', config = [[require('config.nvim-web-devicons')]] }

    -- surround
    use { 'ur4ltz/surround.nvim', config = [[require('config.surround')]], wants = 'tpope/vim-repeat' }
    use 'tpope/vim-repeat'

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
    use { 'unblevable/quick-scope', event = 'CursorMoved', config = [[require('config.quick-scope')]] }
    use 'andymass/vim-matchup'
    -- 'wellle/targets.vim'
    -- 'chaoren/vim-wordmotion'

    -- trim trailing space
    use { 'lewis6991/spaceless.nvim', config = [[require('config.spaceless')]] }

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

    -- skk
    use { 'vim-skk/skkeleton', config = [[require('config.skkeleton')]], requires = 'vim-denops/denops.vim' }
    use { 'rinx/cmp-skkeleton', after = { 'nvim-cmp', 'skkeleton' } }
    use { 'delphinus/skkeleton_indicator.nvim', config = [[require('config.skkeleton_indicator')]], requires = 'vim-skk/skkeleton' }

    -- ranger
    use {
      'francoiscabrol/ranger.vim',
      config = [[require('config.ranger')]],
      -- cmd = { 'RangerCurrentDirectory', 'RangerCurrentFile', 'RangerWorkingDirectory' },
      requires = 'rbgrouleff/bclose.vim',
    }
    use { 'kevinhwang91/rnvimr', config = [[require('config.rnvimr')]] }

    -- tig
    use {
      'iberianpig/tig-explorer.vim',
      config = [[require('config.tig-explorer')]],
      -- cmd = { 'Tig', 'TigOpenCurrentFile', 'TigStatus' },
      requires = 'rbgrouleff/bclose.vim'
    }

    -- fzf
    use { 'junegunn/fzf.vim', config = [[require('config.fzf')]], requires = 'junegunn/fzf' }

    -- window manager
    use { 'simeji/winresizer', config = [[require('config.winresizer')]] }

    -- tmux
    use { 'christoomey/vim-tmux-navigator', config = [[require('config.vim-tmux-navigator')]] }

    -- todo
    use { 'folke/todo-comments.nvim', config = [[require('config.todo-comments')]], requires = 'nvim-lua/plenary.nvim' }

    -- refactoring
    use {
      'ThePrimeagen/refactoring.nvim',
      config = [[require('config.refactoring')]],
      requires = {
        { 'nvim-lua/plenary.nvim' },
        { 'nvim-treesitter/nvim-treesitter' },
      },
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
      keys = { [[<C-\>]] },
      cmd = { 'ToggleTerm', 'TermExec' },
      config = [[require('config.toggleterm')]],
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
