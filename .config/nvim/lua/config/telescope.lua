local telescope = require('telescope')
local actions = require('telescope.actions')
local trouble = require('trouble.providers.telescope')

vim.cmd[[hi default link TelescopeNormal ToggleTermBG]]

telescope.setup{
  defaults = {
    mappings = {
      i = {
        ['<C-j>'] = actions.move_selection_next,
        ['<C-k>'] = actions.move_selection_previous,
        ['<C-n>'] = actions.cycle_history_next,
        ['<C-p>'] = actions.cycle_history_prev,
        ['<c-t>'] = trouble.open_with_trouble,
      },
    },
    -- vimgrep_arguments = {
    --   "rg",
    --   "--color=never",
    --   "--no-heading",
    --   "--with-filename",
    --   "--line-number",
    --   "--column",
    --   "--smart-case",
    -- },
    -- prompt_prefix = "   ",
    -- selection_caret = "  ",
    -- entry_prefix = "  ",
    -- initial_mode = "insert",
    -- selection_strategy = "reset",
    scroll_strategy = 'cycle',
    sorting_strategy = 'ascending',
    layout_strategy = 'horizontal',
    layout_config = {
      horizontal = {
        prompt_position = 'top',
        preview_width = 0.55,
        results_width = 0.8,
      },
      vertical = {
        mirror = false,
      },
      width = 0.87,
      height = 0.80,
      preview_cutoff = 120,
    },
    -- file_sorter = require("telescope.sorters").get_fuzzy_file,
    -- file_ignore_patterns = { "node_modules" },
    -- generic_sorter = require("telescope.sorters").get_generic_fuzzy_sorter,
    -- path_display = { "truncate" },
    winblend = 0,
    border = {},
    borderchars = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
    color_devicons = true,
    -- use_less = true,
    -- set_env = { ["COLORTERM"] = "truecolor" }, -- default = nil,
    -- file_previewer = require("telescope.previewers").vim_buffer_cat.new,
    -- grep_previewer = require("telescope.previewers").vim_buffer_vimgrep.new,
    -- qflist_previewer = require("telescope.previewers").vim_buffer_qflist.new,
    -- buffer_previewer_maker = require("telescope.previewers").buffer_previewer_maker,
  },
  pickers = {
    -- lsp_references = { theme = 'dropdown' },
    -- lsp_code_actions = { theme = 'dropdown' },
    -- lsp_definitions = { theme = 'dropdown' },
    -- lsp_implementations = { theme = 'dropdown' },
    -- buffers = {
    --   sort_lastused = true,
    --   previewer = false,
    -- },
    -- find_files = {
    --   -- theme = 'ivy',
    -- },
    -- git_files = {
    --   -- theme = 'dropdown',
    -- },
  },
  extensions = {},
}

telescope.load_extension('frecency')
telescope.load_extension('project')
telescope.load_extension('repo')
telescope.load_extension('file_browser')
telescope.load_extension('packer')
telescope.load_extension('harpoon')
