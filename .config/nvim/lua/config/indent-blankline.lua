vim.opt.list = true
vim.opt.listchars:append('space:⋅')
vim.opt.listchars:append('eol:↴')

require('indent_blankline').setup({
  char = '┃',
  char_highlight_list = {
    'IndentBlanklineIndent1',
    'IndentBlanklineIndent2',
  },
  space_char_highlight_list = {
    'IndentBlanklineIndent1',
    'IndentBlanklineIndent2',
  },
  show_current_context = true,
  show_current_context_start = false,
  show_end_of_line = true,
  show_first_indent_level = false,
  show_trailing_blankline_indent = false,
  space_char_blankline =' ',
  use_treesitter = true,
})
