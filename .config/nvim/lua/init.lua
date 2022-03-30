require'nvim-treesitter.configs'.setup {
  ensure_installed = 'maintained',
  highlight = {
    enable = true,
    disable = {},
  },
  sync_install = false,
}

require'marks'.setup {
  default_mappings = true,
  cyclic = true,
  force_write_shada = false,
  refresh_interval = 250,
  sign_priority = { lower=10, upper=15, builtin=8, bookmark=20 },
  excluded_filetypes = {},
  bookmark_0 = {
    sign = "",
    virt_text = "",
  },
  bookmark_1 = {
    sign = "",
    virt_text = "",
  },
  bookmark_2 = {
    sign = "",
    virt_text = "",
  },
  bookmark_3 = {
    sign = "",
    virt_text = "",
  },
  bookmark_4 = {
    sign = "",
    virt_text = "",
  },
  bookmark_5 = {
    sign = "",
    virt_text = "",
  },
  bookmark_6 = {
    sign = "",
    virt_text = "",
  },
  bookmark_7 = {
    sign = "",
    virt_text = "",
  },
  bookmark_8 = {
    sign = "",
    virt_text = "",
  },
  bookmark_9 = {
    sign = "",
    virt_text = "",
  },
  mappings = {
    -- set_next = "<Leader>m,",
    -- toggle = "<Leader>m;",
    -- delete_line = "<Leader>mdl",
    -- delete_buf = "<Leader>mdb",
    -- next = "<Leader>m]",
    -- prev = "<Leader>m[",
    -- preview = "<Leader>m:",
    -- set = "<Leader>m",
    -- delete = "<Leader>md",
    set_bookmark0 = "<Leader>bb",
    -- delete_bookmark0 = "<Leader>bd",
    -- delete_bookmark = "<Leader>bD",
    -- next_bookmark = "<Leader>bn",
    -- prev_bookmark = "<Leader>bN",
    next_bookmark0 = "<Leader>b]",
    prev_bookmark0 = "<Leader>b[",
    -- annotate = "<Leader>m?"
  },
}

require'treesitter-context'.setup {
  enable = true,
  throttle = true,
  max_lines = 0,
  patterns = {
    default = {
      'class',
      'function',
      'method',
      'for',
      'while',
      'if',
      'switch',
      'case',
    },
  },
  exact_patterns = {},
}

require'nvim-treesitter.configs'.setup {
  textobjects = {
    select = {
      enable = true,
      lookahead = true,
      keymaps = {
        ["af"] = "@function.outer",
        ["if"] = "@function.inner",
        ["ac"] = "@class.outer",
        ["ic"] = "@class.inner",
      },
    },
    move = {
      enable = true,
      set_jumps = true,
      goto_next_start = {
        ["]m"] = "@function.outer",
        ["]]"] = "@class.outer",
      },
      goto_next_end = {
        ["]M"] = "@function.outer",
        ["]["] = "@class.outer",
      },
      goto_previous_start = {
        ["[m"] = "@function.outer",
        ["[["] = "@class.outer",
      },
      goto_previous_end = {
        ["[M"] = "@function.outer",
        ["[]"] = "@class.outer",
      },
    },
    swap = {
      enable = true,
      swap_next = {
        ["<Leader>a"] = "@parameter.inner",
      },
      swap_previous = {
        ["<Leader>A"] = "@parameter.inner",
      },
      -- keymaps = {
      --   ["<Leader>af"] = "@function.outer",
      --   ["<Leader>if"] = "@function.inner",
      --   ["<Leader>ac"] = "@class.outer",
      --   ["<Leader>ic"] = "@class.inner",
      --   ["<Leader>ap"] = "@parameter.outer",
      --   ["<Leader>ip"] = "@parameter.inner",

      --   ["<Leader>ab"] = "@block.outer",
      --   ["<Leader>ib"] = "@block.inner",

      --   -- ["a"] = "@call.outer",
      --   -- ["i"] = "@call.inner",

      --   -- ["a"] = "@comment.outer",

      --   -- ["a"] = "@conditional.outer",
      --   -- ["i"] = "@conditional.inner",

      --   -- ["a"] = "@frame.outer",
      --   -- ["i"] = "@frame.inner",

      --   -- ["al"] = "@loop.outer",
      --   -- ["il"] = "@loop.inner",

      --   -- ["i"] = "@scopename.inner",

      --   -- ["a"] = "@statement.outer",
      -- },
    },
  },
}
