local bufferline = require('bufferline')

bufferline.setup({
  options = {
    numbers = 'none',
    diagnostics = 'nvim_lsp',
    separator_style = 'thin',
    show_tab_indicators = false,
    show_buffer_close_icons = false,
    show_close_icon = false,
  },
})

-- local opts = { noremap = true, silent = true }

-- vim.api.nvim_set_keymap('n', ']t', '<cmd>BufferLineCycleNext<CR>', opts)
-- vim.api.nvim_set_keymap('n', '[t', '<cmd>BufferLineCyclePrev<CR>', opts)

-- vim.api.nvim_set_keymap('n', '<Leader>]t', '<cmd>BufferLineMoveNext<CR>', opts)
-- vim.api.nvim_set_keymap('n', '<Leader>[t', '<cmd>BufferLineMovePrev<CR>', opts)

-- vim.api.nvim_set_keymap('n', '<Leader>se', '<cmd>lua require"bufferline".sort_buffers_by("extension")<CR>', opts)
-- vim.api.nvim_set_keymap('n', '<Leader>sd', '<cmd>lua require"bufferline".sort_buffers_by("directory")<CR>', opts)
-- vim.api.nvim_set_keymap('n', '<Leader>st', '<cmd>lua require"bufferline".sort_buffers_by("tabs")<CR>', opts)

-- vim.api.nvim_set_keymap('n', '<Leader>1', '<cmd>BufferLineGoToBuffer 1<CR>', opts)
-- vim.api.nvim_set_keymap('n', '<Leader>2', '<cmd>BufferLineGoToBuffer 2<CR>', opts)
-- vim.api.nvim_set_keymap('n', '<Leader>3', '<cmd>BufferLineGoToBuffer 3<CR>', opts)
-- vim.api.nvim_set_keymap('n', '<Leader>4', '<cmd>BufferLineGoToBuffer 4<CR>', opts)
-- vim.api.nvim_set_keymap('n', '<Leader>5', '<cmd>BufferLineGoToBuffer 5<CR>', opts)
-- vim.api.nvim_set_keymap('n', '<Leader>6', '<cmd>BufferLineGoToBuffer 6<CR>', opts)
-- vim.api.nvim_set_keymap('n', '<Leader>7', '<cmd>BufferLineGoToBuffer 7<CR>', opts)
-- vim.api.nvim_set_keymap('n', '<Leader>8', '<cmd>BufferLineGoToBuffer 8<CR>', opts)
-- vim.api.nvim_set_keymap('n', '<Leader>9', '<cmd>BufferLineGoToBuffer 9<CR>', opts)
