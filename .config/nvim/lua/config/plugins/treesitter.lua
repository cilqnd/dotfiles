local M = {}

function M.setup()
  require('nvim-treesitter.configs').setup({
    auto_install = true,
    ensure_installed = 'all',
    highlight = {
      enable = true,
      use_languagetree = true,
    },
    indent = {
      enable = true,
    },
    sync_install = false,
  })
end

return M
