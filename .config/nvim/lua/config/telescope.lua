local M = {}

local telescope_custom_actions = {}

local actions = require('telescope.actions')
local action_state = require('telescope.actions.state')

function telescope_custom_actions._multiopen(prompt_bufnr, open_cmd)
  local picker = action_state.get_current_picker(prompt_bufnr)
  -- local selected_entry = action_state.get_selected_entry()
  local num_selections = #picker:get_multi_selection()
  if not num_selections or num_selections <= 1 then
    actions.add_selection(prompt_bufnr)
  end
  actions.send_selected_to_qflist(prompt_bufnr)
  vim.cmd("cfdo " .. open_cmd)
end

function telescope_custom_actions.multi_selection_open_vsplit(prompt_bufnr)
  telescope_custom_actions._multiopen(prompt_bufnr, "vsplit")
end

function telescope_custom_actions.multi_selection_open_split(prompt_bufnr)
  telescope_custom_actions._multiopen(prompt_bufnr, "split")
end

function telescope_custom_actions.multi_selection_open_tab(prompt_bufnr)
  telescope_custom_actions._multiopen(prompt_bufnr, "tabe")
end

function telescope_custom_actions.multi_selection_open(prompt_bufnr)
  telescope_custom_actions._multiopen(prompt_bufnr, "edit")
end

function M.setup()
  local telescope = require('telescope')
  local trouble = require('trouble.providers.telescope')

  local mappings = {
    -- ['<C-n>'] = actions.move_selection_next,
    -- ['<C-p>'] = actions.move_selection_previous,
    ['<DOWN>'] = actions.cycle_history_next,
    ['<UP>'] = actions.cycle_history_prev,
    ['<C-T>'] = trouble.open_with_trouble,
    ['<CR>'] = telescope_custom_actions.multi_selection_open,
    -- ['<C-v>'] = telescope_custom_actions.multi_selection_open_vsplit,
    -- ['<C-s>'] = telescope_custom_actions.multi_selection_open_split,
    -- ['<C-t>'] = telescope_custom_actions.multi_selection_open_tab,
  }

  telescope.setup({
    defaults = {
      mappings = {
        i = mappings,
        n = mappings,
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
      winblend = 10,
      border = {},
      -- borderchars = { '─', '│', '─', '│', '╭', '╮', '╯', '╰' },
      borderchars = {
        prompt  = { ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ' },
        results = { ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ' },
        preview = { ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ' },
      },
      color_devicons = true,
      use_less = true,
      set_env = { ['COLORTERM'] = 'truecolor' },
      file_previewer = require('telescope.previewers').vim_buffer_cat.new,
      grep_previewer = require('telescope.previewers').vim_buffer_vimgrep.new,
      qflist_previewer = require('telescope.previewers').vim_buffer_qflist.new,
      buffer_previewer_maker = require('telescope.previewers').buffer_previewer_maker,
    },
    pickers = {},
    extensions = {
      fzf = {
        fuzzy = true,
        override_generic_sorter = true,
        override_file_sorter = true,
        case_mode = 'smart_case',
      }
    },
  })

  telescope.load_extension('frecency')
  telescope.load_extension('project')
  telescope.load_extension('repo')
  telescope.load_extension('file_browser')
  telescope.load_extension('packer')
  telescope.load_extension('harpoon')
  telescope.load_extension('fzf')

  local darker_black = '#2a2f3a'
  local black = '#2a2f3a'
  local black2 = '#3B4252'
  local red = "#B48EAD"
  local green = "#A3BE8C"
  local white = "#ffffff"

  vim.cmd("highlight! TelescopeNormal guibg=" .. darker_black)
  vim.cmd("highlight! TelescopeSelection guibg=" .. black2)

  vim.cmd("highlight! TelescopePromptNormal guifg=" .. white .. " guibg=" .. black2)
  vim.cmd("highlight! TelescopePromptPrefix guifg=" .. red .. " guibg=" .. black2)
  vim.cmd("highlight! TelescopePromptCounter guifg=" .. white)

  vim.cmd("highlight! TelescopeBorder guifg=" .. darker_black .. " guibg=" .. darker_black)
  vim.cmd("highlight! TelescopePromptBorder guifg=" .. black2 .. " guibg=" .. black2)
  vim.cmd("highlight! TelescopeResultsBorder guifg=" .. darker_black .. " guibg=" .. darker_black)
  vim.cmd("highlight! TelescopePreviewBorder guifg=" .. darker_black .. " guibg=" .. darker_black)

  vim.cmd("highlight! TelescopePreviewTitle guifg=" .. black .. " guibg=" .. green)
  vim.cmd("highlight! TelescopePromptTitle guifg="  .. black .. " guibg=" .. red)
  vim.cmd("highlight! TelescopeResultsTitle guifg=" .. darker_black .. " guibg=" .. darker_black)
end

return M
