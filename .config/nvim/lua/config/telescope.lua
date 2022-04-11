local M = {}

function M.setup()
  local telescope = require('telescope')
  local actions = require('telescope.actions')
  local trouble = require('trouble.providers.telescope')

  telescope.setup({
    -- defaults = {
    --   initial_mode = 'insert',
    --   selection_strategy = 'reset',
    --   prompt_prefix = ' + ',
    --   selection_caret = '> ',
    --   entry_prefix    = '  ',
    --   sorting_strategy = 'ascending',
    --   borderchars = {
    --     prompt  = { " ", " ", " ", " ", " ", " ", " ", " " },
    --     results = { " ", " ", " ", " ", " ", " ", " ", " " },
    --     preview = { " ", " ", " ", " ", " ", " ", " ", " " },
    --   },
    --   layout_strategy = 'vertical',
    --   preview = {
    --     hide_on_startup = true,
    --   },
    --   layout_config = {
    --     preview_cutoff = 1,
    --     prompt_position = 'top',
    --     vertical = {
    --       width = 0.99,
    --       height = 0.9,
    --       preview_height = 0.5,
    --       mirror = true,
    --     },
    --   },
    -- },
    defaults = {
      mappings = {
        i = {
          ['<C-n>'] = actions.move_selection_next,
          ['<C-p>'] = actions.move_selection_previous,
          ['<C-f>'] = actions.cycle_history_next,
          ['<C-u>'] = actions.cycle_history_prev,
          ['<c-t>'] = trouble.open_with_trouble,
        },
      },
      vimgrep_arguments = {
        'rg',
        '--color=never',
        '--no-heading',
        '--with-filename',
        '--line-number',
        '--column',
        '--smart-case',
      },
      prompt_prefix = '   ',
      selection_caret = '  ',
      entry_prefix = '  ',
      initial_mode = 'insert',
      selection_strategy = 'reset',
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
      file_sorter = require('telescope.sorters').get_fuzzy_file,
      file_ignore_patterns = { 'node_modules' },
      generic_sorter = require('telescope.sorters').get_generic_fuzzy_sorter,
      path_display = { 'truncate' },
      winblend = 0,
      border = {},
      borderchars = { '─', '│', '─', '│', '╭', '╮', '╯', '╰' },
      -- borderchars = {
      --   prompt  = { ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ' },
      --   results = { ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ' },
      --   preview = { ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ' },
      -- },
      color_devicons = true,
      use_less = true,
      set_env = { ['COLORTERM'] = 'truecolor' },
      file_previewer = require('telescope.previewers').vim_buffer_cat.new,
      grep_previewer = require('telescope.previewers').vim_buffer_vimgrep.new,
      qflist_previewer = require('telescope.previewers').vim_buffer_qflist.new,
      buffer_previewer_maker = require('telescope.previewers').buffer_previewer_maker,
    },
    pickers = {},
    extensions = {},
  })

  telescope.load_extension('frecency')
  telescope.load_extension('project')
  telescope.load_extension('repo')
  telescope.load_extension('file_browser')
  telescope.load_extension('packer')
  telescope.load_extension('harpoon')

  local darker_black = '#2a2f3a'
  local black = '#2a2f3a'
  local black2 = '#3B4252'
  local red = "#B48EAD"
  local green = "#A3BE8C"
  local white = "#ffffff"

  vim.cmd("hi! TelescopeNormal guibg=" .. darker_black)
  vim.cmd("hi! TelescopeSelection guibg=" .. black2)

  vim.cmd("hi! TelescopePromptNormal guifg=" .. white .. " guibg=" .. black2)
  vim.cmd("hi! TelescopePromptPrefix guifg=" .. red .. " guibg=" .. black2)
  vim.cmd("hi! TelescopePromptCounter guifg=" .. white)

  vim.cmd("hi! TelescopeBorder guifg=" .. darker_black .. " guibg=" .. darker_black)
  vim.cmd("hi! TelescopePromptBorder guifg=" .. black2 .. " guibg=" .. black2)
  vim.cmd("hi! TelescopeResultsBorder guifg=" .. darker_black .. " guibg=" .. darker_black)
  vim.cmd("hi! TelescopePreviewBorder guifg=" .. darker_black .. " guibg=" .. darker_black)

  vim.cmd("hi! TelescopePreviewTitle guifg=" .. black .. " guibg=" .. green)
  vim.cmd("hi! TelescopePromptTitle guifg="  .. black .. " guibg=" .. red)
  vim.cmd("hi! TelescopeResultsTitle guifg=" .. darker_black .. " guibg=" .. darker_black)
end

return M
