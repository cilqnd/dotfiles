local treesitter = require('nvim-treesitter.configs')

treesitter.setup {
  ensure_installed = 'maintained',
  highlight = {
    enable = true,
    disable = {},
  },
  sync_install = false,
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
    -- move = {
    --   enable = true,
    --   set_jumps = true,
    --   goto_next_start = {
    --     ["]m"] = "@function.outer",
    --     ["]]"] = "@class.outer",
    --   },
    --   goto_next_end = {
    --     ["]M"] = "@function.outer",
    --     ["]["] = "@class.outer",
    --   },
    --   goto_previous_start = {
    --     ["[m"] = "@function.outer",
    --     ["[["] = "@class.outer",
    --   },
    --   goto_previous_end = {
    --     ["[M"] = "@function.outer",
    --     ["[]"] = "@class.outer",
    --   },
    -- },
    -- swap = {
    --   enable = true,
      -- swap_next = {
      --   ["<Leader>a"] = "@parameter.inner",
      -- },
      -- swap_previous = {
      --   ["<Leader>A"] = "@parameter.inner",
      -- },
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
    -- },
  },
}
