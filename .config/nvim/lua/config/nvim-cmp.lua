local M = {}

function M.setup()
  local cmp = require('cmp')
  local luasnip = require('luasnip')

  local has_words_before = function()
    local line, col = unpack(vim.api.nvim_win_get_cursor(0))
    return col ~= 0 and vim.api.nvim_buf_get_lines(0, line - 1, line, true)[1]:sub(col, col):match("%s") == nil
  end

  cmp.setup({
    -- preselect = cmp.PreselectMode.None,
    experimental = { ghost_text = true },
    snippet = {
      expand = function(args)
        require('luasnip').lsp_expand(args.body)
      end,
    },
    sorting = {
      comparators = {
        cmp.config.compare.offset,
        cmp.config.compare.exact,
        cmp.config.compare.score,
        require('cmp-under-comparator').under,
        cmp.config.compare.kind,
        cmp.config.compare.sort_text,
        cmp.config.compare.length,
        cmp.config.compare.order,
      },
    },
    mapping = {
      -- ['<C-o>'] = cmp.mapping(function(fallback)
      --   local fallback_key = vim.api.nvim_replace_termcodes('<Tab>', true, true, true)
      --   local resolved_key = vim.fn['copilot#Accept'](fallback)
      --   if fallback_key == resolved_key then
      --     cmp.confirm({ select = true })
      --   else
      --     vim.api.nvim_feedkeys(resolved_key, 'n', true)
      --   end
      -- end),
      ['<C-P>'] = cmp.mapping(cmp.mapping.select_prev_item(), { 'i', 'c' }),
      ['<C-N>'] = cmp.mapping(cmp.mapping.select_next_item(), { 'i', 'c' }),
      ['<C-E>'] = cmp.mapping({
        i = cmp.mapping.close(),
        c = cmp.mapping.close(),
      }),
      ['<C-Y>'] = cmp.mapping.confirm({ select = true, behavior = cmp.ConfirmBehavior.Replace }),
      -- ['<CR>'] = cmp.mapping.confirm({ select = true, behavior = cmp.ConfirmBehavior.Insert }),
      -- 選択しないでCRしたら最初の候補を選択してしまうため、select = false に
      ['<CR>'] = cmp.mapping.confirm({ select = false, behavior = cmp.ConfirmBehavior.Insert }),
      ['<C-D>'] = cmp.mapping(cmp.mapping.scroll_docs(-4), { 'i', 'c' }),
      ['<C-F>'] = cmp.mapping(cmp.mapping.scroll_docs(4), { 'i', 'c' }),
      ['<C-X><C-E>'] = cmp.mapping(cmp.mapping.complete({
        config = {
          sources = {
            { name = 'emoji' },
          },
        },
      }), { 'i' }),
      ['<C-X><C-B>'] = cmp.mapping(cmp.mapping.complete({
        config = {
          sources = {
            { name = 'buffer' },
          },
        },
      }), { 'i' }),
      ['<C-X><C-P>'] = cmp.mapping(cmp.mapping.complete({
        config = {
          sources = {
            { name = 'path' },
          },
        },
      }), { 'i' }),
      ['<C-X><C-T>'] = cmp.mapping(cmp.mapping.complete({
        config = {
          sources = {
            { name = 'treesitter' },
          },
        },
      }), { 'i' }),
      ['<C-X><C-A>'] = cmp.mapping(cmp.mapping.complete({
        config = {
          sources = {
            { name = 'cmp_tabnine' },
          },
        },
      }), { 'i' }),
      ['<C-X><C-L>'] = cmp.mapping(cmp.mapping.complete({
        config = {
          sources = {
            { name = 'nvim_lsp' },
          },
        },
      }), { 'i' }),
      ['<C-X><C-S>'] = cmp.mapping(cmp.mapping.complete({
        config = {
          sources = {
            { name = 'luasnip' },
          },
        },
      }), { 'i' }),
      ['<C-X><C-X>'] = cmp.mapping(cmp.mapping.complete(), { 'i', 'c' }),
      ['<Tab>'] = cmp.mapping(
        function(fallback)
          if cmp.visible() then
            cmp.select_next_item()
          elseif luasnip.expand_or_jumpable() then
            luasnip.expand_or_jump()
          elseif has_words_before() then
            cmp.complete()
          else
            fallback()
          end
        end,
        { 'i', 's', 'c' }
      ),
      ['<S-Tab>'] = cmp.mapping(
        function(fallback)
          if cmp.visible() then
            cmp.select_prev_item()
          elseif luasnip.jumpable(-1) then
            luasnip.jump(-1)
          else
            fallback()
          end
        end,
        { 'i', 's', 'c' }
      ),
    },
    formatting = {
      fields = { 'kind', 'abbr', 'menu' },
      format = require('lspkind').cmp_format({
        mode = 'symbol_text',
        maxwidth = 50,
        before = function (entry, vim_item)
          vim_item.menu = ({
            buffer = '[BUF]',
            cmdline = '[CMD]',
            cmp_tabnine = '[T9]',
            emoji = '[EMOJI]',
            nvim_lsp = '[LSP]',
            nvim_lsp_document_symbol = '[SYM]',
            nvim_lsp_signature_help = '[SIGN]',
            path = '[PATH]',
            treesitter = '[TS]',
            luasnip = '[SNIP]',
          })[entry.source.name]

          return vim_item
        end,
      })
    },
    sources = cmp.config.sources({
      { name = 'nvim_lsp_signature_help' },
    }, {
      { name = 'nvim_lsp' },
    }, {
      { name = 'treesitter' },
      { name = 'luasnip' },
      { name = 'cmp_tabnine' },
      -- : を入力すると出る
      { name = 'emoji' },
    }, {
      { name = 'buffer' },
    }),
  })

  -- skkeleton のために native を使用していると使えない
  cmp.setup.cmdline('/', {
    sources = cmp.config.sources({
      { name = 'nvim_lsp_document_symbol' },
    }, {
      { name = 'buffer' },
    }),
  })

  cmp.setup.cmdline(':', {
    sources = cmp.config.sources({
      { name = 'path' },
    }, {
      { name = 'cmdline' },
    }),
  })

  require('cmp_git').setup({})

  cmp.setup.filetype('gitcommit', {
    sources = cmp.config.sources({
      { name = 'cmp_git' },
    }, {
      { name = 'buffer' },
    })
  })
end

function SetAutoCmp(mode)
  local cmp = require('cmp')

  if mode then
    cmp.setup.buffer({ enabled = true })
  else
    cmp.setup.buffer({ enabled = false })
  end
end

return M
