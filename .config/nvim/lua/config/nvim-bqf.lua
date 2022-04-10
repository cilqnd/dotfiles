require('bqf').setup({
  auto_enable = true,
  auto_resize_height = true,
  preview = {
    border_chars = {'', '', '', '', '', '', '', '', ''},
  },
})

-- vim.cmd[[
-- " hi default link BqfPreviewFloat ToggleTermBG
-- " hi default link BqfPreviewBorder Normal
-- " hi default link BqfPreviewCursor Cursor
-- " hi default link BqfPreviewRange IncSearch
-- " hi default BqfSign ctermfg=14 guifg=Cyan
-- ]]
