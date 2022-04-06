local treesitter = require('nvim-treesitter.configs')

treesitter.setup({
  ensure_installed = 'maintained',
  sync_install = false,
  highlight = { enable = true, use_languagetree = true },
  indent = { enable = true },
  incremental_selection = {
    enable = true,
    keymaps = {
      init_selection = '<localleader>v',
      node_incremental = '<localleader>i',
      scope_incremental ='<localleader>s',
      node_decremental = '<localleader>d',
    },
  },
  refactor = {
    smart_rename = { enable = true, keymaps = { smart_rename = '<Leader>nsr' } },
    highlight_definitions = { enable = true, clear_on_cursor_move = true },
    -- めっちゃハイライトされる
    -- highlight_current_scope = { enable = true }
  },
  textsubjects = {
    enable = true,
      -- select mode のときに , がバッティングする
    -- prev_selection = ',',
    keymaps = {
      ['.'] = 'textsubjects-smart',
      -- select mode のときに ; がバッティングする
      -- [';'] = 'textsubjects-container-outer',
      -- ['i;'] = 'textsubjects-container-inner',
    },
  },
  endwise = { enable = true },
  matchup = {
    enable = true,
  },
  -- textobjects = {
  --   select = {
  --     enable = true,
  --     lookahead = true,
  --     keymaps = {
  --       ["af"] = "@function.outer",
  --       ["if"] = "@function.inner",
  --       ["ac"] = "@class.outer",
  --       ["ic"] = "@class.inner",
  --     },
  --   },
  -- },
})
