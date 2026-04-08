return {
  'nvim-telescope/telescope.nvim',
  version = '*',
  dependencies = {
    'nvim-lua/plenary.nvim',
    -- optional but recommended
    -- { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
  },
  config = function()
    local builtin = require('telescope.builtin')
    vim.keymap.set('n', '<Leader>F', builtin.find_files, { desc = 'find files' })
    vim.keymap.set('n', '<Leader>G', builtin.live_grep, { desc = 'live grep' })
    -- vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'buffers' })
    -- vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
  end,
}
