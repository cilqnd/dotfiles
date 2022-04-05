local opts = { noremap = true, silent = true }

vim.g.ranger_map_keys = 0
vim.api.nvim_set_keymap('n', '<Leader>rr', '<cmd>RangerCurrentDirectory<CR>', opts)
vim.api.nvim_set_keymap('n', '<Leader>rc', '<cmd>RangerCurrentFile<CR>', opts)
vim.api.nvim_set_keymap('n', '<Leader>rp', '<cmd>RangerWorkingDirectory<CR>', opts)

vim.api.nvim_set_keymap('n', '<Leader>rs', '<cmd>split | RangerCurrentDirectory<CR>', opts)
vim.api.nvim_set_keymap('n', '<Leader>rv', '<cmd>vsplit | RangerCurrentDirectory<CR>', opts)
