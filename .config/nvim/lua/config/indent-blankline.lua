-- vim.opt.list = true
-- vim.opt.listchars:append('space:⋅')
-- vim.opt.listchars:append('eol:↴')

require('indent_blankline').setup({
  char = '',
  context_char = '┃',
  context_char_blankline = '',
  char_blankline = '',
  show_current_context = true,
  show_current_context_start = false,
  show_end_of_line = false,
  show_first_indent_level = true,
  show_trailing_blankline_indent = false,
  space_char_blankline =' ',
  use_treesitter = true,
})
