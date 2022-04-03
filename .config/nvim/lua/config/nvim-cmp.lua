local cmp = require('cmp')

cmp.setup({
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
