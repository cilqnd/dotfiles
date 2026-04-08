return {
  'nvim-telescope/telescope.nvim',
  version = '*',
  dependencies = {
    'nvim-lua/plenary.nvim',
    -- optional but recommended
    -- { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
  },
  config = function()
    -- local telescope = require("telescope")
    -- local themes = require("telescope.themes")

    -- telescope.setup({
    --   defaults = {
    --     layout_strategy = "horizontal",
    --     layout_config = {
    --       width = 0.90,
    --       height = 0.85,
    --       -- prompt_position = "top",
    --     },
    --     sorting_strategy = "ascending",
    --     border = true,
    --   },
    -- })

    -- local dropdown = themes.get_dropdown({
    --   border = true,
    --   previewer = true,
    --   prompt_title = false,
    --   results_title = false,
    --   width = 0.80,
    --   height = 0.80,
    -- })

    local builtin = require('telescope.builtin')
    vim.keymap.set('n', '<Leader>F', builtin.find_files, { desc = 'find files' })
    vim.keymap.set('n', '<Leader>G', builtin.live_grep, { desc = 'live grep' })
    -- vim.keymap.set('n', '<Leader>F', function() builtin.find_files(dropdown) end, { desc = 'find files' })
    -- vim.keymap.set('n', '<Leader>G', function() builtin.live_grep(dropdown) end, { desc = 'live grep' })
    -- vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'buffers' })
    -- vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })

    local color = "#575c66"
    vim.api.nvim_set_hl(0, "TelescopeNormal", { bg = "none" })
    vim.api.nvim_set_hl(0, "TelescopeBorder", { fg = color })
    vim.api.nvim_set_hl(0, "TelescopePromptBorder", { fg = color })
    vim.api.nvim_set_hl(0, "TelescopeResultsBorder", { fg = color })
    vim.api.nvim_set_hl(0, "TelescopePreviewBorder", { fg = color })
    vim.api.nvim_set_hl(0, "TelescopeNormal", { bg = "none" })
    vim.api.nvim_set_hl(0, "TelescopePromptNormal", { bg = "none" })
    vim.api.nvim_set_hl(0, "TelescopeResultsNormal", { bg = "none" })
    vim.api.nvim_set_hl(0, "TelescopePreviewNormal", { bg = "none" })
  end,
}
