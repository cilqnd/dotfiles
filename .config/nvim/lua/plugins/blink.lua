return {
  "saghen/blink.cmp",
  dependencies = { 'rafamadriz/friendly-snippets' },
  version = '*',
  opts = {
    keymap = {
      preset = "default",
      ["<C-d>"] = {
        function(cmp)
          if cmp.is_documentation_visible() then
            cmp.hide_documentation()
          else
            cmp.show_documentation()
          end
        end,
        "fallback",
      },
      ["<C-f>"] = { "scroll_documentation_down", "fallback" },
      ["<C-b>"] = { "scroll_documentation_up", "fallback" },
      ["<C-n>"] = { "show_and_insert", "select_next" },
      ["<C-p>"] = { "select_prev" },
      ["<CR>"] = { "accept", "fallback" },
      ["<Tab>"] = {
        function(cmp)
          if cmp.is_menu_visible() then
            return cmp.select_next()
          end
        end,
        "fallback",
      },
      ["<S-Tab>"] = {
        function(cmp)
          if cmp.is_menu_visible() then
            return cmp.select_prev()
          end
        end,
        "fallback",
      },
      ["<C-e>"] = { "cancel", "fallback" },
    },
    appearance = {
      nerd_font_variant = 'mono'
    },
    completion = {
      ghost_text = {
        enabled = true,
      },
      menu = {
        auto_show = false,
      },
      list = {
        selection = {
          preselect = true,
          auto_insert = true,
        },
        cycle = {
          from_bottom = true,
          from_top = true,
        },
      },
      documentation = {
        auto_show = false,
        window = {
          border = "rounded",
        },
      },
      keyword = {
        range = 'full'
      }
    },
    signature = {
      enabled = true,
      window = {
        border = "rounded",
      },
      trigger = {
        show_on_insert = true,
      },
    },
    sources = {
      default = { 'lsp', 'path', 'snippets', 'buffer' },
    },
    fuzzy = {
      implementation = "prefer_rust",
      prebuilt_binaries = {
        force_version = "v*",
      },
    }
  },
  opts_extend = { "sources.default" }
}
