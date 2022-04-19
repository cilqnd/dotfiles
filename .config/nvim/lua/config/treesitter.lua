local M = {}

function M.setup()
  require('nvim-treesitter.configs').setup({
    ensure_installed = 'all',
    sync_install = false,
    highlight = {
      enable = true,
      use_languagetree = true,
    },
    indent = {
      enable = true,
    },
    incremental_selection = {
      enable = true,
    },
    refactor = {
      smart_rename = {
        enable = false,
      },
      highlight_definitions = {
        -- FIX: これが変なハイライトの原因だった
        enable = false,
        clear_on_cursor_move = false,
      },
      -- めっちゃハイライトされる
      -- highlight_current_scope = { enable = true }
    },
    textsubjects = {
      enable = true,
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
      },
      lsp_interop = {
        enable = true,
        border = 'none',
      },
    },
    yati = {
      enable = true,
    },
    rainbow = {
      enable = true,
      extended_mode = true,
      max_file_lines = 100,
    },
  })
end

return M
