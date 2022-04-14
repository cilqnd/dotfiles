local M = {}

function M.setup()
  local nvim_autopairs = require('nvim-autopairs')

  nvim_autopairs.setup({
    check_ts = true,
  })

  nvim_autopairs.add_rules(require('nvim-autopairs.rules.endwise-lua'))

  require('cmp').event:on('confirm_done', require('nvim-autopairs.completion.cmp').on_confirm_done { map_char = { tex = '' } })
end

return M
