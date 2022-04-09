vim.cmd[[highlight ToggleTermBG guibg=#292e39]]

require('toggleterm').setup({
  size = 20,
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
    width = vim.fn.float2nr(vim.fn.round(0.7 * vim.o.columns)),
    height = vim.fn.float2nr(vim.fn.round(0.7 * vim.o.lines)),
    winblend = 3,
  },
  highlights = {
    NormalFloat = {
      link = 'ToggleTermBG',
    },
  },
  shade_filetypes = {},
  shade_terminals = true,
  shading_factor = 1,
  start_in_insert = true,
  persist_size = true,
})
