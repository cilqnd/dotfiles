-- error diagnostics にとぶ
-- bufferline で [t, ]tできるように
-- [b, ]bでbookmark移動
-- move 系追加したい
local packer = nil

local function init()
  if packer == nil then
    packer = require('packer')
    packer.init({
      disable_commands = true,
      display = {
        open_fn = function()
          return require('packer.util').float({ border = 'rounded' })
        end
      },
    })
  end

  local use = packer.use
  packer.reset()

  -- plugin manager
  use { 'wbthomason/packer.nvim', opt = true }

  -- lsp
  use { 'neovim/nvim-lspconfig', config = [[require('config.nvim-lspconfig')]] }
  use { 'williamboman/nvim-lsp-installer', config = [[require('config.nvim-lsp-installer')]] }
  -- related lsp
  -- use { 'ray-x/lsp_signature.nvim', config = [[require('config.lsp_signature')]] }
  use { 'folke/trouble.nvim', requires = 'kyazdani42/nvim-web-devicons', config = [[require('config.trouble')]] }
  use { 'j-hui/fidget.nvim' }
  use 'jubnzv/virtual-types.nvim'
  use { 'jose-elias-alvarez/null-ls.nvim', config = [[require('config.null-ls')]], requires = 'nvim-lua/plenary.nvim' }
  use { 'RRethy/vim-illuminate' }

  -- completion
  use { 'hrsh7th/nvim-cmp', config = [[require('config.nvim-cmp')]] }
  use { 'hrsh7th/cmp-nvim-lsp', requires = 'hrsh7th/nvim-cmp' }
  use { 'hrsh7th/cmp-nvim-lsp-signature-help', requires = 'hrsh7th/nvim-cmp' }
  use { 'hrsh7th/cmp-vsnip', requires = { 'hrsh7th/nvim-cmp', 'hrsh7th/vim-vsnip' } }
  use { 'onsails/lspkind-nvim', requires = 'hrsh7th/nvim-cmp' }
  -- use { 'tzachar/cmp-tabnine', run = './install.sh', requires = 'hrsh7th/nvim-cmp' }
  -- use { 'hrsh7th/cmp-vsnip', requires = 'hrsh7th/nvim-cmp' }
  -- use { 'hrsh7th/cmp-path', requires = 'hrsh7th/nvim-cmp' }
  -- use { 'hrsh7th/cmp-cmdline', requires = 'hrsh7th/nvim-cmp' }
  -- use { 'vim-skk/skkeleton', requires = { 'vim-denops/denops.vim' } }
  -- use { 'rinx/cmp-skkeleton', after = { 'nvim-cmp', 'skkeleton' }, requires = 'vim-skk/skkeleton' }

  -- snippet
  use 'hrsh7th/vim-vsnip'
  use { 'hrsh7th/vim-vsnip-integ', requires = 'hrsh7th/vim-vsnip' }

  -- syntax hightlight
  use { 'nvim-treesitter/nvim-treesitter', config = [[require('config.treesitter')]], run = ':TSUpdate' }
  use { 'lewis6991/spellsitter.nvim', config = [[require('config.spellsitter')]], requires = 'nvim-treesitter/nvim-treesitter' }
  -- related treesitter
  -- use { 'nvim-treesitter/nvim-treesitter-textobjects', requires = 'nvim-treesitter/nvim-treesitter' }
  use { 'RRethy/nvim-treesitter-textsubjects', requires = 'nvim-treesitter/nvim-treesitter' }
  use { 'nvim-treesitter/nvim-treesitter-refactor', requires = 'nvim-treesitter/nvim-treesitter' }
  use { 'RRethy/nvim-treesitter-endwise', requires = 'nvim-treesitter/nvim-treesitter' }
  use { 'SmiteshP/nvim-gps', config = [[require('config.nvim-gps')]], requires = 'nvim-treesitter/nvim-treesitter' }
  use { 'stevearc/aerial.nvim', config = [[require('config.aerial')]], requires = 'nvim-treesitter/nvim-treesitter' }

  -- marks
  use { 'chentau/marks.nvim', config = [[require('config.marks')]] }

  -- git
  use { 'lewis6991/gitsigns.nvim', config = [[require('config.gitsigns')]], requires = 'nvim-lua/plenary.nvim' }

  -- colorscheme
  use { 'shaunsingh/nord.nvim', config = [[require('config.nord')]] }
  use { 'xiyaowong/nvim-transparent', config = [[require('config.nvim-transparent')]] }
  use { 'norcalli/nvim-colorizer.lua', config = [[require('config.nvim-colorizer')]] }

  -- statusline
  use { 'nvim-lualine/lualine.nvim', config = [[require('config.lualine')]], requires = { 'kyazdani42/nvim-web-devicons', opt = true } }
  use { 'akinsho/bufferline.nvim', config = [[require('config.bufferline')]], requires = 'kyazdani42/nvim-web-devicons' }

  -- search
  use { 'kevinhwang91/nvim-hlslens', config = [[require('config.nvim-hlslens')]] }

  -- other
  use 'lewis6991/impatient.nvim'
  use { 'nathom/filetype.nvim', config = [[vim.g.did_load_filetypes = 1]] }
  use {
    'lewis6991/spaceless.nvim',
    config = function()
      require'spaceless'.setup()
    end
  }
end

local plugins = setmetatable({}, {
  __index = function(_, key)
    init()
    return packer[key]
  end
})

return plugins
