vim.g.git_messenger_always_into_popup = true
vim.g.git_messenger_date_format = "%Y %b %d %X"
vim.g.git_messenger_no_default_mappings = true

local opts = { noremap = true }

vim.api.nvim_set_keymap('n', '<leader>gm', '<cmd>GitMessenger<CR>', opts)

vim.cmd[[highlight link gitmessengerHash Special]]
