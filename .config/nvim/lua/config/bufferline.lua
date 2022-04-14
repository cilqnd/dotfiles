local M = {}

function M.setup()
  require('bufferline').setup({
    options = {
      mode = 'buffers',
      numbers = 'none',
      diagnostics = 'nvim_lsp',
      separator_style = 'thin',
      show_tab_indicators = false,
      show_buffer_close_icons = false,
      show_close_icon = false,
    },
  })
end

return M
