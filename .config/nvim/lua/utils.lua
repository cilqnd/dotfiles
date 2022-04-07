local M = {}

function M.reloadconfig()
  local plenary = require('plenary')

  plenary.reload.reload_module('config')
  plenary.reload.reload_module('plugins')
  -- require('plugins').setup()
end

print('reloaded nvim config')

return M
