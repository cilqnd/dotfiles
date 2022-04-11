require('bqf').setup({
  auto_enable = true,
  auto_resize_height = true,
  preview = {
    border_chars = {'', '', '', '', '', '', '', '', ''},
  },
})

vim.cmd[[highlight default link BqfPreviewFloat CursorLine]]
