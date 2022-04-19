local M = {}

function M.setup()
  require('tmux').setup({
    copy_sync = {
      -- NOTE: 有効にすると、tmux からのクリップボードをシステムより先に同期してブラウザから直接渡せなくなった。
      enable = false,
      ignore_buffers = { empty = false },
      redirect_to_clipboard = true,
      register_offset = 0,
      sync_clipboard = true,
      sync_deletes = true,
      sync_unnamed = true,
    },
    navigation = {
      cycle_navigation = true,
      enable_default_keybindings = false,
      persist_zoom = false,
    },
    resize = {
      enable_default_keybindings = false,
      resize_step_x = 1,
      resize_step_y = 1,
    }
  })
end

return M
