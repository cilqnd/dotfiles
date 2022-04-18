local M = {}

function M.setup()
  require('marks').setup({
    default_mappings = false,
    cyclic = true,
    force_write_shada = true,
    refresh_interval = 250,
    sign_priority = { lower=10, upper=15, builtin=8, bookmark=20 },
    excluded_filetypes = {},
    bookmark_0 = {
      sign = "",
      virt_text = "",
    },
    bookmark_1 = {
      sign = "",
      virt_text = "",
    },
    bookmark_2 = {
      sign = "",
      virt_text = "",
    },
    bookmark_3 = {
      sign = "",
      virt_text = "",
    },
    bookmark_4 = {
      sign = "",
      virt_text = "",
    },
    bookmark_5 = {
      sign = "",
      virt_text = "",
    },
    bookmark_6 = {
      sign = "",
      virt_text = "",
    },
    bookmark_7 = {
      sign = "",
      virt_text = "",
    },
    bookmark_8 = {
      sign = "",
      virt_text = "",
    },
    bookmark_9 = {
      sign = "",
      virt_text = "",
    },
    mappings = {},
  })
end

return M
