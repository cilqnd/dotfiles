local cmp = require('cmp')
local lspkind = require('lspkind')

cmp.setup({
  snippet = {
    expand = function(args)
      vim.fn["vsnip#anonymous"](args.body)
    end,
  },
  -- mapping = {
  --   ['<C-M-p>'] = cmp.mapping(cmp.mapping.select_prev_item(), { 'i', 'c' }),
  --   ['<C-M-n>'] = cmp.mapping(cmp.mapping.select_next_item(), { 'i', 'c' }),
  --   ['<C-b>'] = cmp.mapping(cmp.mapping.scroll_docs(-4), { 'i', 'c' }),
  --   ['<C-f>'] = cmp.mapping(cmp.mapping.scroll_docs(4), { 'i', 'c' }),
  --   ['<C-Space>'] = cmp.mapping(cmp.mapping.complete(), { 'i', 'c' }),
  --   ['<C-y>'] = cmp.config.disable,
  --   ['<C-e>'] = cmp.mapping({
  --     i = cmp.mapping.abort(),
  --     c = cmp.mapping.close(),
  --   }),
  --   ['<CR>'] = cmp.mapping.confirm({ select = true }),
  -- },
  formatting = {
    format = lspkind.cmp_format({
      mode = 'symbol_text',
      maxwidth = 50,
    })
  },
  sources = {
    { name = 'nvim_lsp' },
    { name = 'nvim_lsp_signature_help' },
    { name = 'vsnip' },
    -- { name = 'skkeleton' },
  },
  -- view = {
  --   entries = 'native'
  -- },
})

-- native を使用しているため使えない
cmp.setup.cmdline('/', {
  sources = {
    { name = 'buffer' },
  }
})
