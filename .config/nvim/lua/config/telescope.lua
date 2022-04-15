local M = {}

function M.setup()
  local telescope = require('telescope')
  local actions = require('telescope.actions')
  local actions_layout = require('telescope.actions.layout')
  local actions_state = require('telescope.actions.state')

  local custom_actions = {}

  function custom_actions._multiopen(prompt_bufnr, open_cmd)
    local picker = actions_state.get_current_picker(prompt_bufnr)
    local num_selections = #picker:get_multi_selection()
    if num_selections > 1 then
      vim.cmd('bw!')
      for _, entry in ipairs(picker:get_multi_selection()) do
        vim.cmd(string.format('%s %s', open_cmd, entry.value))
      end
      vim.cmd('stopinsert')
    else
      if open_cmd == 'vsplit' then
        actions.file_vsplit(prompt_bufnr)
      elseif open_cmd == 'split' then
        actions.file_split(prompt_bufnr)
      elseif open_cmd == 'tabe' then
        actions.file_tab(prompt_bufnr)
      else
        actions.file_edit(prompt_bufnr)
      end
    end
  end

  function custom_actions.multi_selection_open_vsplit(prompt_bufnr)
    custom_actions._multiopen(prompt_bufnr, 'vsplit')
  end

  function custom_actions.multi_selection_open_split(prompt_bufnr)
    custom_actions._multiopen(prompt_bufnr, 'split')
  end

  function custom_actions.multi_selection_open_tab(prompt_bufnr)
    custom_actions._multiopen(prompt_bufnr, 'tabe')
  end

  function custom_actions.multi_selection_open(prompt_bufnr)
    custom_actions._multiopen(prompt_bufnr, 'edit')
  end

  local mappings = {
    ['<ESC>'] = actions.close,
    ['<TAB>'] = actions.toggle_selection + actions.move_selection_next,
    ['<S-TAB>'] = actions.toggle_selection + actions.move_selection_previous,
    ['<DOWN>'] = actions.cycle_history_next,
    ['<UP>'] = actions.cycle_history_prev,
    ['<C-N>'] = actions.move_selection_next,
    ['<C-P>'] = actions.move_selection_previous,
    ['<C-\\>'] = actions_layout.toggle_preview,
    ['<C-B>'] = custom_actions.multi_selection_open,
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
      borderchars = {
        prompt  = { ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ' },
        results = { ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ' },
        preview = { ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ' },
      },
      history = {
        path = '~/.local/share/nvim/databases/telescope_history.sqlite3',
        limit = 100,
      },
      color_devicons = true,
      use_less = true,
      set_env = { ['COLORTERM'] = 'truecolor' },
      file_previewer = require('telescope.previewers').vim_buffer_cat.new,
      grep_previewer = require('telescope.previewers').vim_buffer_vimgrep.new,
      qflist_previewer = require('telescope.previewers').vim_buffer_qflist.new,
      buffer_previewer_maker = require('telescope.previewers').buffer_previewer_maker,
      dynamic_preview_title = true,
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
  telescope.load_extension('smart_history')
  telescope.load_extension('possession')
  -- telescope.load_extension('neoclip')
end

return M
