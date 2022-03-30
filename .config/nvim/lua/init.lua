require'nvim-treesitter.configs'.setup {
  ensure_installed = 'maintained',
  highlight = {
    enable = true,
    disable = {}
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
    virt_text = ""
  },
  bookmark_1 = {
    sign = "",
    virt_text = ""
  },
  bookmark_2 = {
    sign = "",
    virt_text = ""
  },
  bookmark_3 = {
    sign = "",
    virt_text = ""
  },
  bookmark_4 = {
    sign = "",
    virt_text = ""
  },
  bookmark_5 = {
    sign = "",
    virt_text = ""
  },
  bookmark_6 = {
    sign = "",
    virt_text = ""
  },
  bookmark_7 = {
    sign = "",
    virt_text = ""
  },
  bookmark_8 = {
    sign = "",
    virt_text = ""
  },
  bookmark_9 = {
    sign = "",
    virt_text = ""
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
  }
}
