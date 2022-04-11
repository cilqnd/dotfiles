local M = {}

local whichkey = require('which-key')

local conf = {
  window = {
    border = 'none',
    position = 'bottom', margin = { 1, 0, 1, 0 },
    padding = { 2, 2, 2, 2 },
    winblend = 3,
  },
}

whichkey.setup(conf)

local n_opts = {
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

local next_opts = {
  mode = 'n',
  prefix = ']',
  buffer = nil,
  silent = true,
  noremap = true,
  nowait = false,
}

local prev_opts = {
  mode = 'n',
  prefix = '[',
  buffer = nil,
  silent = true,
  noremap = true,
  nowait = false,
}

local local_opts = {
  mode = 'n',
  prefix = '<localleader>',
  buffer = nil,
  silent = true,
  noremap = true,
  nowait = false,
}

local n_no_prefix_opts = {
  mode = 'n',
  prefix = '',
  buffer = nil,
  silent = true,
  noremap = true,
  nowait = false,
}

local t_no_prefix_opts = {
  mode = 't',
  prefix = '',
  buffer = nil,
  silent = true,
  noremap = true,
  nowait = false,
}

local c_no_prefix_opts = {
  mode = 'c',
  prefix = '',
  buffer = nil,
  silent = true,
  noremap = true,
  nowait = false,
}

local i_no_prefix_opts = {
  mode = 'i',
  prefix = '',
  buffer = nil,
  silent = true,
  noremap = true,
  nowait = false,
}

local x_no_prefix_opts = {
  mode = 'x',
  prefix = '',
  buffer = nil,
  silent = true,
  noremap = true,
  nowait = false,
}


local function keymap()
  local n_keymap = {
    name = 'Leader',
    q = { '<cmd>q!<cr>', 'Quit' },
    w = { '<cmd>update!<cr>', 'Save' },
    ['1'] = { '<cmd>BufferLineGoToBuffer 1<cr>', 'Buffer 1' },
    ['2'] = { '<cmd>BufferLineGoToBuffer 2<cr>', 'Buffer 2' },
    ['3'] = { '<cmd>BufferLineGoToBuffer 3<cr>', 'Buffer 3' },
    ['4'] = { '<cmd>BufferLineGoToBuffer 4<cr>', 'Buffer 4' },
    ['5'] = { '<cmd>BufferLineGoToBuffer 5<cr>', 'Buffer 5' },
    ['6'] = { '<cmd>BufferLineGoToBuffer 6<cr>', 'Buffer 6' },
    ['7'] = { '<cmd>BufferLineGoToBuffer 7<cr>', 'Buffer 7' },
    ['8'] = { '<cmd>BufferLineGoToBuffer 8<cr>', 'Buffer 8' },
    ['9'] = { '<cmd>BufferLineGoToBuffer 9<cr>', 'Buffer 9' },
    a = {
      name = 'Aerial',
      a = { '<cmd>AerialToggle!<cr>', 'Toggle Aerial' },
    },
    b = {
      name = 'Buffer',
      a = { "<cmd>lua require('close_buffers').wipe({ type = 'all' })<cr>", 'Close All Buffer' },
      c = { "<cmd>lua require('close_buffers').delete({type = 'this'})<cr>", 'Close Buffer' },
      o = { "<cmd>lua require('close_buffers').wipe({ type = 'other' })<cr>", 'Close Other Buffer' },
    },
    B = {
      name = 'Bookmark',
      b = { '<Plug>(Marks-set-bookmark0)<cr>', 'Set' },
      l = { '<cmd>BookmarksList 0<cr>', 'List' },
      L = { '<cmd>BookmarksQFListAll<cr>', 'List All' },
    },
    f = {
      name = 'Find',
      F = { "<cmd>Telescope find_files<cr>", 'Files' },
      f = { "<cmd>Telescope git_files<cr>", 'Files' },
      b = { "<cmd>Telescope buffers<cr>", 'Buffers' },
      h = { "<cmd>Telescope help_tags<cr>", 'Help' },
      o = { "<cmd>Telescope frecency<cr>", 'Old Files' },
      g = { "<cmd>Telescope live_grep<cr>", 'Live Grep' },
      c = { "<cmd>Telescope commands<cr>", 'Commands' },
      r = { "<cmd>Telescope file_browser<cr>", 'Browser' },
      w = { "<cmd>Telescope current_buffer_fuzzy_find<cr>", 'Current Buffer' },
      p = { "<cmd>Telescope packer<cr>", 'Packer' },
    },
    g = {
      name = 'Git',
      b = { '<cmd>lua require("gitsigns").blame_line()<cr>', 'Blame Line' },
      c = { '<cmd>TigOpenCurrentFile<cr>', 'Tig Current File' },
      g = { '<cmd>Tig<cr>', 'Tig' },
      m = { '<cmd>GitMessenger<cr>', 'Git Blame' },
      p = { '<cmd>lua require("gitsigns").preview_hunk()<cr>', 'Preview Hunk' },
      s = { '<cmd>TigStatus<cr>', 'Tig Status' },
      S = { '<cmd>split | TigStatus<cr>', 'Split Tig Status' },
      v = { '<cmd>vsplit | TigStatus<cr>', 'Vsplit Tig Status' },
    },
    j = {
      name = 'Jump',
      a = { "<cmd>lua require('harpoon.mark').add_file()<cr>", 'Add File' },
      j = { "<cmd>lua require('harpoon.ui').toggle_quick_menu()<cr>", 'UI Menu' },
      m = { "<cmd>Telescope harpoon marks<cr>", 'Marks' },
    },
    m = {
      name = 'Mark',
      l = { '<cmd>MarksListBuf<CR>', 'Marks List' },
      L = { '<cmd>MarksQFListAll<CR>', 'Marks List All' },
    },
    p = {
      name = 'Project',
      p = { "<cmd>Telescope project<cr>", 'List' },
      s = { "<cmd>Telescope repo list<cr>", 'Search' },
    },
    R = {
      name = 'Refactor',
      i = { [[ <Esc><cmd>lua require('refactoring').refactor('Inline Variable')<cr>]], 'Inline Variable' },
      p = { [[ <Esc><cmd>lua require('refactoring').debug.printf({below = false})<cr>]], 'Debug Print' },
      c = { [[ <Esc><cmd>lua require('refactoring').debug.cleanup({below = false})<cr>]], 'Debug Cleanup' },
    },
    t = {
      name = 'Trouble',
      t = { '<cmd>TroubleToggle<cr>', 'Toggle'},
      w = { '<cmd>Trouble workspace_diagnostics<cr>', 'Workspace Diagnostic'},
      d = { '<cmd>Trouble document_diagnostics<cr>', 'Buffer Diagnostic'},
      l = { '<cmd>Trouble loclist<cr>', 'Locationlist'},
      q = { '<cmd>Trouble quickfix<cr>', 'Quickfix'},
      r = { '<cmd>Trouble lsp_references<cr>', 'LSP References'},
    },
  }

  local next_keymap = {
    name = 'Next',
    a = { '<cmd>AerialNext<cr>', 'Aerial' },
    b = { '<cmd>BufferLineCycleNext<cr>', 'Buffer' },
    B = { '<Plug>(Marks-next-bookmark0)<cr>', 'Bookmark' },
    d = { '<cmd>lua vim.diagnostic.goto_next()<cr>', 'Diagnostic' },
    e = { '<cmd>lua vim.diagnostic.goto_next({severity = vim.diagnostic.severity.ERROR})<cr>', 'Error Diagnostic' },
    g = { "<cmd>lua require('gitsigns.actions').next_hunk()<cr>", 'Hunk' },
    j = { "<cmd>lua require('harpoon.ui').nav_next()<cr>", 'Jump To File' },
    m = { '<Plug>(Marks-next)<cr>', 'Mark' },
    l = { '<cmd>LLNext<cr>', 'Locationlist' },
    q = { '<cmd>QNext<cr>', 'Quickfix' },
    t = { '<cmd>lua require("trouble").next({skip_groups = true, jump = true})<cr>', 'Trouble' },
  }

  local prev_keymap = {
    name = 'Previous',
    a = { '<cmd>AerialPrev<cr>', 'Aerial' },
    b = { '<cmd>BufferLineCyclePrev<cr>', 'Buffer' },
    B = { '<Plug>(Marks-prev-bookmark0)<cr>', 'Bookmark' },
    d = { '<cmd>lua vim.diagnostic.goto_prev()<cr>', 'Diagnostic' },
    e = { '<cmd>lua vim.diagnostic.goto_prev({severity = vim.diagnostic.severity.ERROR})<cr>', 'Error Diagnostic' },
    g = { "<cmd>lua require('gitsigns.actions').prev_hunk()<cr>", 'Hunk' },
    j = { "<cmd>lua require('harpoon.ui').nav_prev()<cr>", 'Jump To File' },
    m = { '<Plug>(Marks-prev)<cr>', 'Mark' },
    l = { '<cmd>LLPrev<cr>', 'Locationlist' },
    q = { '<cmd>QPrev<cr>', 'Quickfix' },
    t = { '<cmd>lua require("trouble").previous({skip_groups = true, jump = true})<cr>', 'Trouble' },
  }

  local local_keymap = {
    name = 'Localleader',
    q = { '<cmd>QFToggle<cr>', 'Toggle Quickfix' },
    l = { '<cmd>LLToggle<cr>', 'Toggle Locationlist' },
  }

  local n_no_prefix_keymap = {
    Q = { '@q', '' },
    ['ZQ'] = { '', '' },
    ['ZZ'] = { '', '' },
    ['<M-o>'] = { '<cmd>RnvimrToggle<cr>', 'Toggle Ranger' },
    ['<C-w>h'] = { '<cmd>TmuxNavigateLeft<cr>', '' },
    ['<C-w>j'] = { '<cmd>TmuxNavigateDown<cr>', '' },
    ['<C-w>k'] = { '<cmd>TmuxNavigateUp<cr>', '' },
    ['<C-w>l'] = { '<cmd>TmuxNavigateRight<cr>', '' },
    ['<C-w>p'] = { '<cmd>TmuxNavigatePrevious<cr>', '' },
    ['*'] = { "<Plug>(asterisk-z*)<Cmd>lua require('hlslens').start()<cr>", '' },
    ['#'] = { "<Plug>(asterisk-z#)<Cmd>lua require('hlslens').start()<cr>", '' },
    ['g*'] = { "<Plug>(asterisk-gz*)<Cmd>lua require('hlslens').start()<cr>", '' },
    ['g#'] = { "<Plug>(asterisk-gz#)<Cmd>lua require('hlslens').start()<cr>", '' },
  }

  local x_no_prefix_keymap = {
    ['*'] = { "<Plug>(asterisk-z*)<Cmd>lua require('hlslens').start()<cr>", '' },
    ['#'] = { "<Plug>(asterisk-z#)<Cmd>lua require('hlslens').start()<cr>", '' },
    ['g*'] = { "<Plug>(asterisk-gz*)<Cmd>lua require('hlslens').start()<cr>", '' },
    ['g#'] = { "<Plug>(asterisk-gz#)<Cmd>lua require('hlslens').start()<cr>", '' },
  }

  local c_no_prefix_keymap = {
    ['<C-j>'] = { '<Plug>(skkeleton-toggle)', '' },
    -- j = { [[getcmdline()[getcmdpos()-2] ==# 'j' ? '<BS><C-c>' : 'j']], '', { expr = true } },
    -- ['<C-a>'] = { '<Home>', '' },
    -- ['<C-e>'] = { '<End>', '' },
    -- ['<C-f>'] = { '<Right>', '' },
    -- ['<C-b>'] = { '<Left>', '' },
    -- ['<C-d>'] = { '<Del>', '' },
  }

  vim.api.nvim_set_keymap('x', 'iu', ':lua require("treesitter-unit").select()<CR>', { noremap = true })
  vim.api.nvim_set_keymap('x', 'au', ':lua require("treesitter-unit").select(true)<CR>', { noremap = true })
  vim.api.nvim_set_keymap('o', 'iu', ':<c-u>lua require("treesitter-unit").select()<CR>', { noremap = true })
  vim.api.nvim_set_keymap('o', 'au', ':<c-u>lua require("treesitter-unit").select(true)<CR>', { noremap = true })

  local i_no_prefix_keymap = {
    ['<C-j>'] = { '<Plug>(skkeleton-toggle)', '' },
  }

  local t_no_prefix_keymap = {
    -- ['<Esc>'] = { [[<C-\><C-n>]], '' },
    ['<M-o>'] = { [[<C-\><C-n><cmd>RnvimrToggle<cr>]], 'Toggle Ranger' },
    ['<M-i>'] = { [[<C-\><C-n><cmd>RnvimrResize<cr>]], 'Resize Ranger' },
  }

  local v_keymap = {
    r = {
      name = 'Refactor',
      e = { [[ <Esc><cmd>lua require('refactoring').refactor('Extract Function')<cr>]], 'Extract Function' },
      f = { [[ <Esc><cmd>lua require('refactoring').refactor('Extract Function to File')<cr>]], 'Extract Function to File' },
      v = { [[ <Esc><cmd>lua require('refactoring').refactor('Extract Variable')<cr>]], 'Extract Variable' },
      i = { [[ <Esc><cmd>lua require('refactoring').refactor('Inline Variable')<cr>]], 'Inline Variable' },
      V = { [[ <Esc><cmd>lua require('refactoring').debug.print_var({})<cr>]], 'Debug Print Var' },
    },
  }

  whichkey.register(n_keymap, n_opts)

  whichkey.register(next_keymap, next_opts)
  whichkey.register(prev_keymap, prev_opts)

  whichkey.register(local_keymap, local_opts)

  whichkey.register(v_keymap, v_opts)

  whichkey.register(n_no_prefix_keymap, n_no_prefix_opts)
  whichkey.register(i_no_prefix_keymap, i_no_prefix_opts)
  whichkey.register(x_no_prefix_keymap, x_no_prefix_opts)
  whichkey.register(c_no_prefix_keymap, c_no_prefix_opts)
  whichkey.register(t_no_prefix_keymap, t_no_prefix_opts)

  vim.cmd('autocmd ColorScheme * hi! WhichKeyFloat guibg=#3B4252')

  -- vim.cmd[[
  -- augroup WhichKeyColorScheme
  --   autocmd!
  --   autocmd ColorScheme * highlight! WhichKeyFloat guibg=#3B4252
  -- augroup END
  -- ]]
end

function M.setup()
  keymap()
end

return M
