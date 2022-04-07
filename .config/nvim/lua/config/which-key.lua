local M = {}

local whichkey = require('which-key')

local conf = {
  window = {
    border = 'none',
    position = 'bottom',
  },
}

whichkey.setup(conf)

local opts = {
  mode = 'n',
  prefix = '<leader>',
  buffer = nil,
  silent = true,
  noremap = true,
  nowait = false,
}

local v_opts = {
  mode = 'v',
  prefix = '<leader>',
  buffer = nil,
  silent = true,
  noremap = true,
  nowait = false,
}

local function normal_keymap()
  local keymap = {
    w = { '<cmd>update!<CR>', 'Save' },
    q = { '<cmd>q!<CR>', 'Quit' },
    b = {
      name = 'Buffer',
      a = { "<cmd>lua require('close_buffers').wipe({ type = 'all' })", 'Close All Buffer' },
      c = { "<cmd>lua require('close_buffers').delete({type = 'this'})<CR>", 'Close Buffer' },
      o = { "<cmd>lua require('close_buffers').wipe({ type = 'other' })", 'Close Other Buffer' },
    },
    g = { name = 'Git' },
    r = { name = 'Ranger' },
    f = { name = 'Fzf' },
    R = {
      name = 'Refactor',
      i = { [[ <Esc><cmd>lua require('refactoring').refactor('Inline Variable')<CR>]], 'Inline Variable' },
      p = { [[ <Esc><cmd>lua require('refactoring').debug.printf({below = false})<CR>]], 'Debug Print' },
      c = { [[ <Esc><cmd>lua require('refactoring').debug.cleanup({below = false})<CR>]], 'Debug Cleanup' },
    },
    l = { name = 'LSP' },
    p = { name = 'Plugin' },
  }

  whichkey.register(keymap, opts)
end

local function visual_keymap()
  local keymap = {
    r = {
      name = 'Refactor',
      e = { [[ <Esc><Cmd>lua require('refactoring').refactor('Extract Function')<CR>]], 'Extract Function' },
      f = { [[ <Esc><Cmd>lua require('refactoring').refactor('Extract Function to File')<CR>]], 'Extract Function to File' },
      v = { [[ <Esc><Cmd>lua require('refactoring').refactor('Extract Variable')<CR>]], 'Extract Variable' },
      i = { [[ <Esc><Cmd>lua require('refactoring').refactor('Inline Variable')<CR>]], 'Inline Variable' },
      V = { [[ <Esc><Cmd>lua require('refactoring').debug.print_var({})<CR>]], 'Debug Print Var' },
    },
  }

  whichkey.register(keymap, v_opts)
end

function M.setup()
  normal_keymap()
  visual_keymap()
end

return M
