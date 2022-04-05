local nvim_autopairs = require('nvim-autopairs')

nvim_autopairs.setup({
  check_ts = true,
})

nvim_autopairs.add_rules(require('nvim-autopairs.rules.endwise-lua'))

local cmp_autopairs = require('nvim-autopairs.completion.cmp')
local cmp = require('cmp')

cmp.event:on('confirm_done', cmp_autopairs.on_confirm_done { map_char = { tex = '' } })
