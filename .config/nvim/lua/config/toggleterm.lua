local M = {}

function M.setup()
  require('toggleterm').setup({
    size = 20,
    direction = 'float',
    -- size = 20,
    -- hide_numbers = true,
    open_mapping = [[<C-\><C-\>]],
    -- shade_filetypes = {},
    -- shade_terminals = false,
    -- shading_factor = 0.3,
    -- start_in_insert = true,
    -- persist_size = true,
    float_opts = {
      border = 'none',
      width = vim.fn.float2nr(vim.fn.round(0.7 * vim.o.columns)),
      height = vim.fn.float2nr(vim.fn.round(0.7 * vim.o.lines)),
      winblend = 0,
    },
    highlights = {
      NormalFloat = {
        link = 'NormalFloat',
      },
    },
    shade_filetypes = {},
    shade_terminals = true,
    shading_factor = 1,
    start_in_insert = true,
    persist_size = true,
  })
end

local Terminal  = require('toggleterm.terminal').Terminal

local tig = Terminal:new({
  cmd = 'tig',
  hidden = true,
  direction = 'float',
  float_opts = {
    border = 'none',
    winblend = 10,
  },
})

function TigToggle()
  tig:toggle()
end

vim.cmd('command! TigToggle lua TigToggle()')

return M
