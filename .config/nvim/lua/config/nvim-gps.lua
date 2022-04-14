local M = {}

function M.setup()
  require('nvim-gps').setup({
    depth = 0,
    depth_limit_indicator = '..',
    disable_icons = false,
    separator = ' > ',
  })
end

return M
