require('bqf').setup({
  auto_enable = true,
  auto_resize_height = true,
  preview = {
    border_chars = {'', '', '', '', '', '', '', '', ''},
  },
})

vim.cmd[[
augroup NvimBqfColorScheme
  autocmd!
  autocmd ColorScheme * highlight! BqfPreviewFloat guibg=#3B4252
augroup END
]]
