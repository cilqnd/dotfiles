local M = {}

function M.setup()
  vim.api.nvim_set_hl(0, 'CmpPmenuBorder', { link = 'FloatBorder' })
  vim.api.nvim_set_hl(0, 'CmpItemAbbrMatch', { bold = true, fg = '#81a1c1', bg = 'NONE' })
  vim.api.nvim_set_hl(0, 'CmpItemAbbrMatchFuzzy', { link = 'CmpItemAbbrMatch' })

  local cmp = require('cmp')
  local luasnip = require('luasnip')

  local has_words_before = function()
    unpack = unpack or table.unpack
    local line, col = unpack(vim.api.nvim_win_get_cursor(0))
    return col ~= 0 and vim.api.nvim_buf_get_lines(0, line - 1, line, true)[1]:sub(col, col):match("%s") == nil
  end

  cmp.setup({
    experimental = { ghost_text = true },
    formatting = {
      format = function(entry, vim_item)
        -- 候補の重複排除
        vim_item.dup = ({
          buffer = 0,
          cmdline = 0,
          luasnip = 0,
          nvim_lsp = 0,
          nvim_lsp_signature_help = 0,
          path = 0,
        })[entry.source.name] or 0

        return vim_item
      end,
    },
    mapping = cmp.mapping.preset.insert({
      ['<C-b>'] = cmp.mapping.scroll_docs(-4),
      ['<C-f>'] = cmp.mapping.scroll_docs(4),
      ['<C-Space>'] = cmp.mapping.complete(),
      ['<C-e>'] = cmp.mapping.abort(),
      ['<CR>'] = cmp.mapping.confirm({ select = true }),
      ['<C-X><C-L>'] = cmp.mapping(cmp.mapping.complete({
        config = {
          sources = {
            { name = 'nvim_lsp' },
          },
        },
      }), { 'i' }),

      ['<Tab>'] = cmp.mapping(function(fallback)
        if cmp.visible() then
          cmp.select_next_item()
        elseif luasnip.expand_or_jumpable() then
          luasnip.expand_or_jump()
        elseif has_words_before() then
          cmp.complete()
        else
          fallback()
        end
      end, { 'i', 's' }),
      ['<S-Tab>'] = cmp.mapping(function(fallback)
        if cmp.visible() then
          cmp.select_prev_item()
        elseif luasnip.jumpable(-1) then
          luasnip.jump(-1)
        else
          fallback()
        end
      end, { 'i', 's' }),
    }),
    snippet = {
      expand = function(args)
        luasnip.lsp_expand(args.body)
      end
    },
    -- 候補のソート
    sorting = {
      priority_weight = 1.0, -- ???
      comparators = {
        cmp.config.compare.locality,
        cmp.config.compare.recently_used,
        cmp.config.compare.score,
        cmp.config.compare.offset,
        cmp.config.compare.order,
        cmp.config.compare.sort_text,
        cmp.config.compare.exact,
        cmp.config.compare.kind,
      },
    },
    sources = cmp.config.sources({
      { name = 'nvim_lsp' },
      { name = 'nvim_lsp_signature_help' },
      { name = 'luasnip' },
      { name = 'path' },
    }, {
      { name = 'buffer' },
    }),
    window = {
      completion = cmp.config.window.bordered({
        winhighlight = 'FloatBorder:CmpPmenuBorder',
      }),
      documentation = cmp.config.window.bordered({
        winhighlight = 'FloatBorder:CmpPmenuBorder',
      }),
    },
  })

  cmp.setup.cmdline('/', {
    mapping = cmp.mapping.preset.cmdline(),
    sources = cmp.config.sources({
      { name = 'buffer' },
    }),
  })

  cmp.setup.cmdline(':', {
    mapping = cmp.mapping.preset.cmdline(),
    sources = cmp.config.sources({
      {
        name = 'path',
        option = {
          label_trailing_slash = false,
        },
      },
    }, {
      { name = 'cmdline' },
    }),
  })

  cmp.setup.filetype('gitcommit', {
    sources = cmp.config.sources({
      { name = 'luasnip' },
    }, {
      { name = 'buffer' },
    })
  })

  -- skkeleton を開始したら cmp を無効にし、skkeleton を終了したら cmp を有効に
  vim.cmd[[
    augroup skkeleton-toggle-cmp
      autocmd!
      autocmd User skkeleton-enable-pre lua require('cmp').setup.buffer({ enabled = false })
      autocmd User skkeleton-disable-pre lua require('cmp').setup.buffer({ enabled = true })
    augroup END
  ]]
end

return M
