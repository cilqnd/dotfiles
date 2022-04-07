require('toggleterm').setup({
  direction = 'float',
  -- size = 20,
  -- hide_numbers = true,
  open_mapping = [[<C-\>]],
  -- shade_filetypes = {},
  -- shade_terminals = false,
  -- shading_factor = 0.3,
  -- start_in_insert = true,
  -- persist_size = true,
  float_opts = {
    border = 'none',
    -- width = <value>,
    -- height = <value>,
    winblend = 10,
  }
})
