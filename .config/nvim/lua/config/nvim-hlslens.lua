require('hlslens').setup({
  calm_down = true,
})

vim.cmd[[
  highlight IncSearch cterm=reverse gui=reverse guifg=reverse guibg=reverse
  " highlight Search cterm=reverse gui=reverse guifg=reverse guibg=reverse
  hi default link HlSearchNear IncSearch
  hi default link HlSearchLens WildMenu
  hi default link HlSearchLensNear IncSearch
  hi default link HlSearchFloat IncSearch
]]
