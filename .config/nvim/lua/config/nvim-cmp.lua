local cmp = require('cmp')
local lspkind = require('lspkind')

cmp.setup({
  snippet = {
    expand = function(args)
      vim.fn['vsnip#anonymous'](args.body)
    end,
  },
  mapping = {
    ['<C-e>'] = cmp.mapping({
      i = cmp.mapping.abort(),
      c = cmp.mapping.close(),
    }),
    ['<CR>'] = cmp.mapping.confirm({ select = true }),
    -- ['<C-x><C-u>'] = cmp.mapping(cmp.mapping.scroll_docs(-4), { 'i', 'c' }),
    -- ['<C-x><C-f>'] = cmp.mapping(cmp.mapping.scroll_docs(4), { 'i', 'c' }),
    ['<C-x><C-b>'] = cmp.mapping(cmp.mapping.complete({
      config = {
        sources = {
          { name = 'buffer' },
        },
      },
    }), { 'i', 'c' }),
    ['<C-x><C-p>'] = cmp.mapping(cmp.mapping.complete({
      config = {
        sources = {
          { name = 'path' },
        },
      },
    }), { 'i', 'c' }),
    ['<C-x><C-t>'] = cmp.mapping(cmp.mapping.complete({
      config = {
        sources = {
          { name = 'treesitter' },
        },
      },
    }), { 'i', 'c' }),
    ['<C-x><C-c>'] = cmp.mapping(cmp.mapping.complete({
      config = {
        sources = {
          { name = 'cmp_tabnine' },
        },
      },
    }), { 'i', 'c' }),
    ['<C-x><C-l>'] = cmp.mapping(cmp.mapping.complete({
      config = {
        sources = {
          { name = 'nvim_lsp' },
        },
      },
    }), { 'i', 'c' }),
    ['<C-x><C-s>'] = cmp.mapping(cmp.mapping.complete({
      config = {
        sources = {
          { name = 'vsnip' },
        },
      },
    }), { 'i', 'c' }),
    ['<C-x><C-x>'] = cmp.mapping(cmp.mapping.complete(), { 'i', 'c' }),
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
