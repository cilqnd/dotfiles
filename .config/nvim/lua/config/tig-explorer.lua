local opts = { noremap = true, silent = true }

vim.api.nvim_set_keymap('n', '<Leader>gg', '<cmd>Tig<CR>', opts)
vim.api.nvim_set_keymap('n', '<Leader>gc', '<cmd>TigOpenCurrentFile<CR>', opts)
vim.api.nvim_set_keymap('n', '<Leader>gs', '<cmd>TigStatus<CR>', opts)

vim.api.nvim_set_keymap('n', '<Leader>gS', '<cmd>split | TigStatus<CR>', opts)
vim.api.nvim_set_keymap('n', '<Leader>gv', '<cmd>vsplit | TigStatus<CR>', opts)
