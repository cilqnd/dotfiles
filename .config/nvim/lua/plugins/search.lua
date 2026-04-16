return {
  'nvim-telescope/telescope.nvim',
  version = '*',
  dependencies = {
    'nvim-lua/plenary.nvim',
  },
  config = function()
    local builtin = require('telescope.builtin')
    vim.keymap.set('n', '<Leader>F', builtin.find_files, { desc = 'find files' })
    vim.keymap.set('n', '<Leader>G', builtin.live_grep, { desc = 'live grep' })

    local color = "#575c66"
    vim.api.nvim_set_hl(0, "TelescopeNormal", { bg = "none" })
    vim.api.nvim_set_hl(0, "TelescopeBorder", { fg = color })
    vim.api.nvim_set_hl(0, "TelescopePromptBorder", { fg = color })
    vim.api.nvim_set_hl(0, "TelescopeResultsBorder", { fg = color })
    vim.api.nvim_set_hl(0, "TelescopePreviewBorder", { fg = color })
    vim.api.nvim_set_hl(0, "TelescopePromptNormal", { bg = "none" })
    vim.api.nvim_set_hl(0, "TelescopeResultsNormal", { bg = "none" })
    vim.api.nvim_set_hl(0, "TelescopePreviewNormal", { bg = "none" })
  end,
}
