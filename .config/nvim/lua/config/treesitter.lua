local M = {}

function M.setup()
  require('nvim-treesitter.configs').setup({
    ensure_installed = 'all',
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
      smart_rename = { enable = false },
      highlight_definitions = { enable = true, clear_on_cursor_move = true },
      -- めっちゃハイライトされる
      -- highlight_current_scope = { enable = true }
    },
    textsubjects = {
      enable = true,
        -- select mode のときに , がバッティングする
      prev_selection = '<localleader>,',
      keymaps = {
        ['<localleader>.'] = 'textsubjects-smart',
        -- select mode のときに ; がバッティングする
        ['<localleader>;'] = 'textsubjects-container-outer',
        ['<localleader>:'] = 'textsubjects-container-inner',
      },
    },
    autotag = {
      enable = true,
    },
    context_commentstring = {
      enable = true,
      enable_autocmd = false,
    },
    endwise = {
      enable = true,
    },
    matchup = {
      enable = true,
    },
    textobjects = {
      select = {
        enable = true,
        lookahead = true,
        -- keymaps = {
        --   ['il'] = '@block.inner',
        --   ['al'] = '@block.outer',
        -- },
      },
      lsp_interop = {
        enable = true,
        border = 'none',
        peek_definition_code = {
          ['<leader>df'] = '@function.outer',
          ['<leader>dF'] = '@class.outer',
        },
      },
    },
    yati = { enable = true },
    rainbow = {
      enable = true,
      extended_mode = true, -- Also highlight non-bracket delimiters like html tags, boolean or table: lang -> boolean
      max_file_lines = 100, -- Do not enable for files with more than n lines, int
    },
  })
end

return M
