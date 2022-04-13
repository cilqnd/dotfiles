local M = {}

function M.setup()
  vim.g.nord_borders = false
  vim.g.nord_contrast = true
  vim.g.nord_cursorline_transparent = true
  vim.g.nord_disable_background = true
  vim.g.nord_enable_sidebar_background = true
  vim.g.nord_italic = false

  require('nord').set()

  vim.cmd('colorscheme nord')
  vim.cmd('colorscheme colorscheme')
end

return M
