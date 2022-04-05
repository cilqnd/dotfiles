local cmp = require('cmp')
local lspkind = require('lspkind')

cmp.setup({
  snippet = {
    expand = function(args)
      vim.fn["vsnip#anonymous"](args.body)
    end,
  },
  formatting = {
    format = lspkind.cmp_format({
      mode = 'symbol_text',
      maxwidth = 50,
    })
  },
  sources = cmp.config.sources({
    { name = 'nvim_lsp' },
    { name = 'nvim_lsp_signature_help' },
    { name = 'vsnip' },
    { name = 'skkeleton' },
    -- { name = 'cmdline' },
    -- { name = 'cmp_tabnine' },
    -- { name = 'path' },
    -- { name = 'treesitter' },
  },{
    { name = 'buffer' },
  }),
  view = {
    entries = 'native'
  }
})
