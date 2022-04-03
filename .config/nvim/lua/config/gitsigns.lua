local gitsigns = require('gitsigns')

gitsigns.setup({
  keymaps = {
    noremap = true,
    buffer = true,
    ['n <Leader>g]'] = { expr = true, "&diff ? ']c' : '<cmd>lua require\"gitsigns.actions\".next_hunk()<CR>'"},
    ['n <Leader>g['] = { expr = true, "&diff ? '[c' : '<cmd>lua require\"gitsigns.actions\".prev_hunk()<CR>'"},
  },
})
