local qf_helper = require('qf_helper')

qf_helper.setup({
  prefer_loclist = true,
  sort_lsp_diagnostics = true,
  quickfix = {
    autoclose = true,
    default_bindings = true,
    default_options = true,
    max_height = 10,
    min_height = 1,
    track_location = 'cursor',
  },
  loclist = {
    autoclose = true,
    default_bindings = true,
    default_options = true,
    max_height = 10,
    min_height = 1,
    track_location = 'cursor',
  },
})

local opts = { noremap = true, silent = true }
vim.api.nvim_set_keymap('n', '<C-N>', '<cmd>QNext<CR>', opts)
vim.api.nvim_set_keymap('n', '<C-P>', '<cmd>QPrev<CR>', opts)
vim.api.nvim_set_keymap('n', '<localleader>q', '<cmd>QFToggle!<CR>', opts)
vim.api.nvim_set_keymap('n', '<localleader>l', '<cmd>LLToggle!<CR>', opts)
