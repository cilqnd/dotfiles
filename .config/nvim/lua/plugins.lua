local packer = nil

local function init()
  if packer == nil then
    packer = require('packer')
    packer.init({
      disable_commands = true,
      display = {
        open_fn = function()
          return require('packer.util').float({ border = 'single' })
        end
      },
    })
  end

  local use = packer.use
  packer.reset()

  packer.use({
    {
      'wbthomason/packer.nvim',
      opt = true,
    },
    {
      'neovim/nvim-lspconfig',
    },
    {
      'williamboman/nvim-lsp-installer',
    },
    {
      'nvim-treesitter/nvim-treesitter',
      config = [[require('config.treesitter')]],
      -- run = ':TSUpdate'
    },
    {
      'chentau/marks.nvim',
      config = [[require('config.marks')]],
    },
    -- use { 'lewis6991/gitsigns.nvim' }
  })
end

local plugins = setmetatable({}, {
  __index = function(_, key)
    init()
    return packer[key]
  end
})

return plugins
