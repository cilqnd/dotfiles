local M = {}

function M.setup()
  require('spellsitter').setup({ enable = true })
end

return M
