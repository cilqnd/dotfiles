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
      a = { "require('close_buffers').wipe({ type = 'all' })", 'Close All Buffer' },
      c = { "<CMD>lua require('close_buffers').delete({type = 'this'})<CR>", 'Close Buffer' },
      o = { "require('close_buffers').wipe({ type = 'other' })", 'Close Other Buffer' },
    },
  }

  whichkey.register(keymap, opts)
end

local function visual_keymap()
  local keymap = {
  }

  whichkey.register(keymap, v_opts)
end

function M.setup()
  normal_keymap()
  visual_keymap()
end

return M
