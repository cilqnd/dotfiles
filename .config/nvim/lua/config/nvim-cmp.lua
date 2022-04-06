local cmp = require('cmp')
local lspkind = require('lspkind')

cmp.setup({
  snippet = {
    expand = function(args)
      vim.fn['vsnip#anonymous'](args.body)
    end,
  },
  formatting = {
    format = lspkind.cmp_format({
      mode = 'symbol_text',
      maxwidth = 50,
      before = function (entry, vim_item)
        vim_item.menu = ({
          buffer = '[BUF]',
          cmdline = '[CMD]',
          nvim_lsp = '[LSP]',
          nvim_lsp_signature_help = '[SIGN]',
          -- path = '[PATH]',
          cmp_tabnine = '[T9]',
          vsnip = '[SNIP]',
          -- treesitter = '[TREESITTER]',
        })[entry.source.name]

        return vim_item
      end,
    })
  },
  sources = {
    { name = 'cmp_tabnine' },
    { name = 'nvim_lsp' },
    { name = 'nvim_lsp_signature_help' },
    { name = 'vsnip' },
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
  },
})
