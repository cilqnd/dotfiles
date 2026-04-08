return {
  "keaising/im-select.nvim",
  config = function()
    require("im_select").setup({
      default_im_select = "com.google.inputmethod.Japanese.Roman",
      default_command = "macism",   -- default
      set_previous_events = { "InsertEnter" },
      set_default_events = { "InsertLeave", "CmdlineLeave" },
      async_switch_im = true
    })
  end
}
