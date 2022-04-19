local M = {}

function M.setup()
  require('bufferline').setup({
    options = {
      mode = 'buffers',
      -- numbers = 'buffer_id',
      -- indicator_icon = '▎',
      diagnostics = 'nvim_lsp',
      separator_style = 'thin',
      -- show_buffer_icons = true,
      show_buffer_close_icons = false,
      -- show_buffer_default_icon = true,
      show_close_icon = false,
      -- show_tab_indicators = true,
      -- enforce_regular_tabs = true,
      -- always_show_bufferline = true,
    },
  })
end

return M
