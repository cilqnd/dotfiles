local aerial = require('aerial')

aerial.setup({
  backends = { 'treesitter', 'lsp' },
  filter_kind = {
    -- "Array",
    -- "Boolean",
    -- "Class",
    -- "Constant",
    -- "Constructor",
    -- "Enum",
    -- "EnumMember",
    -- "Event",
    -- "Field",
    -- "File",
    -- "Function",
    -- "Interface",
    -- "Key",
    -- "Method",
    -- "Module",
    -- "Namespace",
    -- "Null",
    -- "Number",
    -- "Object",
    -- "Operator",
    -- "Package",
    -- "Property",
    -- "String",
    -- "Struct",
    -- "TypeParameter",
    -- "Variable",
    "Class",
    "Constructor",
    "Enum",
    "Function",
    "Interface",
    "Module",
    "Method",
    "Struct",
  },
  on_attach = function(bufnr)
    vim.api.nvim_buf_set_keymap(bufnr, 'n', '<Leader>aa', '<cmd>AerialToggle!<CR>', {})
    vim.api.nvim_buf_set_keymap(bufnr, 'n', '<Leader>a[', '<cmd>AerialPrev<CR>', {})
    vim.api.nvim_buf_set_keymap(bufnr, 'n', '<Leader>a]', '<cmd>AerialNext<CR>', {})
    vim.api.nvim_buf_set_keymap(bufnr, 'n', '<Leader>a{', '<cmd>AerialPrevUp<CR>', {})
    vim.api.nvim_buf_set_keymap(bufnr, 'n', '<Leader>a}', '<cmd>AerialNextUp<CR>', {})
  end,
})
