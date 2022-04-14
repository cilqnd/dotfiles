local M = {}

function M.setup()
  vim.cmd [[highlight IndentBlanklineIndent1 gui=nocombine guifg=#3B4252]]
  vim.cmd [[highlight IndentBlanklineIndent2 gui=nocombine guifg=#3B4252]]
  vim.cmd [[highlight IndentBlanklineIndent3 gui=nocombine guifg=#3B4252]]
  vim.cmd [[highlight IndentBlanklineIndent4 gui=nocombine guifg=#3B4252]]
  vim.cmd [[highlight IndentBlanklineIndent5 gui=nocombine guifg=#3B4252]]
  vim.cmd [[highlight IndentBlanklineIndent6 gui=nocombine guifg=#3B4252]]
  vim.cmd [[highlight IndentBlanklineIndent7 gui=nocombine guifg=#3B4252]]
  vim.cmd [[highlight IndentBlanklineIndent8 gui=nocombine guifg=#3B4252]]
  vim.cmd [[highlight IndentBlanklineIndent9 gui=nocombine guifg=#3B4252]]

  require('indent_blankline').setup({
    char = '',
    char_highlight_list = {
      'IndentBlanklineIndent1',
      'IndentBlanklineIndent2',
      'IndentBlanklineIndent3',
      'IndentBlanklineIndent4',
      'IndentBlanklineIndent5',
      'IndentBlanklineIndent6',
      'IndentBlanklineIndent7',
      'IndentBlanklineIndent8',
      'IndentBlanklineIndent9',
    },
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
end

return M
