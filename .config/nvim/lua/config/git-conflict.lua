local M = {}

function M.setup()
  require('config.git-conflict').setup({
    default_mappings = false,
    disable_diagnostics = true,
    highlights = {
      incoming = 'DiffText',
      current = 'DiffAdd',
    }
  })
end

return M
