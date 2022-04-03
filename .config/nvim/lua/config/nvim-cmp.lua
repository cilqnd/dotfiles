local cmp = require('cmp')
local lspkind = require('lspkind')

cmp.setup({
  formatting = {
    format = lspkind.cmp_format({
      mode = 'symbol_text',
      maxwidth = 50,
    })
  },
  sources = cmp.config.sources({
    -- { name = 'cmdline' },
    -- { name = 'cmp_tabnine' },
    { name = 'nvim_lsp' },
    -- { name = 'path' },
    -- { name = 'treesitter' },
    -- { name = 'vsnip' },
  },{
    { name = 'buffer' },
  }),
})

-- cmp.setup({
--   sources = {
--     { name = 'skkeleton' }
--   },
--   view = {
--     entries = 'native'
--   }
-- })
