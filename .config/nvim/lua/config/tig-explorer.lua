local opts = { noremap = true, silent = true }

vim.api.nvim_set_keymap('n', '<Leader>tt', '<cmd>Tig<CR>', opts)
vim.api.nvim_set_keymap('n', '<Leader>tc', '<cmd>TigOpenCurrentFile<CR>', opts)
vim.api.nvim_set_keymap('n', '<Leader>ts', '<cmd>TigStatus<CR>', opts)

vim.api.nvim_set_keymap('n', '<Leader>tS', '<cmd>split | TigStatus<CR>', opts)
vim.api.nvim_set_keymap('n', '<Leader>tv', '<cmd>vsplit | TigStatus<CR>', opts)
