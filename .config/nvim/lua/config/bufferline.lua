local bufferline = require('bufferline')

bufferline.setup {
  options = {
    numbers = 'none',
    diagnostics = 'nvim_lsp',
    separator_style = 'padded_slant',
    show_tab_indicators = false,
    show_buffer_close_icons = false,
    show_close_icon = false,
  },
}
