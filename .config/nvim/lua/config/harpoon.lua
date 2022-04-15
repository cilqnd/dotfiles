local M = {}

function M.setup()
  require('harpoon').setup({
    menu = {
      width = 50,
      height = 8,
      borderchars = { ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ' },
    },
    global_settings = {
      -- save_on_toggle = true,
      -- enter_on_sendcmd = true,
    },
  })
end

return M
