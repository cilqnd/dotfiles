local M = {}

function M.setup()
  require('neoclip').setup({
    history = 10000,
    enable_persistent_history = true,
    continuous_sync = true,
    db_path = vim.fn.stdpath('data') .. '/databases/neoclip.sqlite3',
    filter = nil,
    preview = true,
    default_register = '"',
    default_register_macros = 'q',
    enable_macro_history = true,
    content_spec_column = true,
    on_paste = {
      set_reg = false,
    },
    on_replay = {
      set_reg = false,
    },
    keys = {
      telescope = {
        i = {
          select = '<cr>',
          paste = '<Nop>',
          paste_behind = '<Nop>',
          replay = '<Nop>',
          delete = '<Nop>',
          custom = {},
        },
        n = {
          select = '<cr>',
          paste = '<Nop>',
          paste_behind = '<Nop>',
          replay = '<Nop>',
          delete = '<Nop>',
          custom = {},
        },
      },
    },
  })
end

return M
