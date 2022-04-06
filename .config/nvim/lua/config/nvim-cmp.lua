local cmp = require('cmp')
local lspkind = require('lspkind')

cmp.setup({
  snippet = {
    expand = function(args)
      vim.fn['vsnip#anonymous'](args.body)
    end,
  },
  mapping = {
    ['<C-d>'] = cmp.mapping(cmp.mapping.scroll_docs(-4), { 'i', 'c' }),
    ['<C-f>'] = cmp.mapping(cmp.mapping.scroll_docs(4), { 'i', 'c' }),
    ['<C-l>'] = cmp.mapping(cmp.mapping.complete({
      config = {
        sources = {
          { name = 'nvim_lsp' },
        },
      },
    }), { 'i', 'c' }),
    ['<C-c>'] = cmp.mapping(cmp.mapping.complete(), { 'i', 'c' }),
    ['<C-e>'] = cmp.mapping({
      i = cmp.mapping.abort(),
      c = cmp.mapping.close(),
    }),
    ['<CR>'] = cmp.mapping.confirm({ select = true }),
  },
  formatting = {
    format = lspkind.cmp_format({
      mode = 'symbol_text',
      maxwidth = 50,
      before = function (entry, vim_item)
        vim_item.menu = ({
          buffer = '[BUF]',
          cmdline = '[CMD]',
          cmp_tabnine = '[T9]',
          nvim_lsp = '[LSP]',
          nvim_lsp_signature_help = '[SIGN]',
          path = '[PATH]',
          treesitter = '[T]',
          vsnip = '[SNIP]',
        })[entry.source.name]

        return vim_item
      end,
    })
  },
  sources = {
    { name = 'nvim_lsp' },
    { name = 'nvim_lsp_signature_help' },
    { name = 'treesitter' },
    { name = 'vsnip' },
    { name = 'cmp_tabnine' },
  },
})

-- skkeleton のために native を使用していると使えない
cmp.setup.cmdline('/', {
  sources = {
    { name = 'buffer' },
  },
})

cmp.setup.cmdline(':', {
  sources = {
    { name = 'cmdline' },
    { name = 'path' },
  },
})
