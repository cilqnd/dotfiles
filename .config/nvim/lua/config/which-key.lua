local M = {}

local function keymap()
  vim.g.mapleader = ' '
  vim.g.maplocalleader = ','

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

  -- local t_opts = {
  --   mode = 't',
  --   prefix = '<leader>',
  --   buffer = nil,
  --   silent = true,
  --   noremap = true,
  --   nowait = false,
  -- }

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

  local n_keymap = {
    name = 'Leader',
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
      s = { "<cmd>BufferLinePick<cr>", 'Select Buffer' },
    },
    B = {
      name = 'Bookmark',
      b = { '<Plug>(Marks-set-bookmark0)<cr>', 'Set' },
      l = { '<cmd>BookmarksList 0<cr>', 'List' },
      L = { '<cmd>BookmarksQFListAll<cr>', 'List All' },
    },
    c = { '<cmd>CodeActionMenu<cr>', 'Code Action Menu' },
    d = {
      name = 'Diff',
      c = { '<cmd>DiffviewClose<cr>', 'Close' },
      f = { '<cmd>DiffviewToggleFiles<cr>', 'Toggle Files' },
      F = { '<cmd>DiffviewFocusFiles<cr>', 'Focus Files' },
      h = { '<cmd>DiffviewFileHistory<cr>', 'History' },
      o = { '<cmd>DiffviewOpen<cr>', 'Open' },
      r = { '<cmd>DiffviewRefresh<cr>', 'Refresh' },
    },
    f = {
      name = 'Find',
      b = { '<cmd>Telescope buffers<cr>', 'Buffers' },
      c = { '<cmd>lua require("telescope").extensions.neoclip.default()<cr>', 'Clipboard' },
      C = { '<cmd>Telescope commands<cr>', 'Commands' },
      f = { '<cmd>Telescope git_files<cr>', 'Git Files' },
      F = { '<cmd>Telescope find_files<cr>', 'Files' },
      g = { '<cmd>Telescope live_grep<cr>', 'Live Grep' },
      h = { '<cmd>Telescope help_tags<cr>', 'Help' },
      m = { '<cmd>Telescope harpoon marks<cr>', 'Marks' },
      o = { '<cmd>Telescope oldfiles<cr>', 'Old Files' },
      O = { '<cmd>Telescope frecency<cr>', 'Frecency' },
      P = { '<cmd>Telescope packer<cr>', 'Packer' },
      r = { '<cmd>Telescope file_browser<cr>', 'Browser' },
      s = { '<cmd>Telescope possession list<cr>', 'Session' },
      t = { '<cmd>TodoTelescope<cr>', 'TODO' },
      w = { '<cmd>Telescope current_buffer_fuzzy_find<cr>', 'Current Buffer' },
      l = {
        name = 'LSP',
        a = { '<cmd>Telescope lsp_code_actions<cr>', 'Lsp Code Actions' },
        d = { '<cmd>Telescope diagnostics<cr>', 'Diagnostics' },
        i = { '<cmd>Telescope lsp_implementations<cr>', 'Goto Implementation' },
        r = { '<cmd>Telescope lsp_references<cr>', 'Lsp References' },
        s = { '<cmd>Telescope lsp_document_symbols<cr>', 'Lsp Document Symbols' },
        w = { '<cmd>Telescope lsp_workspace_symbols<cr>', 'Lsp Workspace Document Symbols' },
      },
      p = {
        name = 'Project',
        p = { '<cmd>Telescope project<cr>', 'List' },
        s = { '<cmd>Telescope repo list<cr>', 'Search' },
      },
    },
    g = {
      name = 'Git',
      b = { '<cmd>lua require("gitsigns").blame_line()<cr>', 'Blame Line' },
      c = { '<cmd>TigOpenCurrentFile<cr>', 'Tig Current File' },
      g = { '<cmd>Tig<cr>', 'Tig' },
      l = { '<cmd>Gitsigns setloclist<cr>', 'Locationlist'},
      m = { '<cmd>GitMessenger<cr>', 'Git Blame' },
      p = { '<cmd>lua require("gitsigns").preview_hunk()<cr>', 'Preview Hunk' },
      s = { '<cmd>TigStatus<cr>', 'Tig Status' },
      S = { '<cmd>split | TigStatus<cr>', 'Split Tig Status' },
      q = { '<cmd>Gitsigns setqflist<cr>', 'Quickfix'},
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
      l = { '<cmd>MarksListBuf<cr>', 'Marks List' },
      L = { '<cmd>MarksQFListAll<cr>', 'Marks List All' },
    },
    p = {
      name = 'Packer',
      i = { '<cmd>lua require("packer").install()<cr>', 'Install' },
      u = { '<cmd>lua require("packer").update()<cr>', 'Update' },
      s = { '<cmd>lua require("packer").sync()<cr>', 'Sync' },
      r = { '<cmd>lua require("packer").clean()<cr>', 'Clean' },
      c = { '<cmd>lua require("packer").compile()<cr>', 'Compile' },
    },
    q = { '<cmd>q<cr>', 'Quit' },
    R = {
      name = 'Refactor',
      i = { [[ <Esc><cmd>lua require('refactoring').refactor('Inline Variable')<cr>]], 'Inline Variable' },
      p = { [[ <Esc><cmd>lua require('refactoring').debug.printf({below = false})<cr>]], 'Debug Print' },
      c = { [[ <Esc><cmd>lua require('refactoring').debug.cleanup({below = false})<cr>]], 'Debug Cleanup' },
    },
    s = {
      name = 'Session',
      s = { '<cmd>PossessionSave<cr>', 'Save' },
      S = { '<cmd>PossessionShow<cr>', 'Show' },
      l = { '<cmd>PossessionLoad<cr>', 'Load' },
      L = { '<cmd>PossessionList<cr>', 'List' },
      d = { '<cmd>PossessionDelete<cr>', 'Delete' },
      m = { '<cmd>PossessionMigrate<cr>', 'Migrate' },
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
    w = { '<cmd>update<cr>', 'Save' },
  }

  local next_keymap = {
    name = 'Next',
    a = { '<cmd>AerialNext<cr>', 'Aerial' },
    b = { '<cmd>BufferLineCycleNext<cr>', 'Buffer' },
    B = { '<Plug>(Marks-next-bookmark0)<cr>', 'Bookmark' },
    c = { '<Plug>(git-conflict-next-conflict)<cr>', 'Conflict' },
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
    c = { '<Plug>(git-conflict-prev-conflict)<cr>', 'Conflict' },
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

  local v_keymap = {
    c = { '<cmd>CodeActionMenu<cr>', 'Code Action Menu' },
    r = {
      name = 'Refactor',
      e = { [[ <Esc><cmd>lua require('refactoring').refactor('Extract Function')<cr>]], 'Extract Function' },
      f = { [[ <Esc><cmd>lua require('refactoring').refactor('Extract Function to File')<cr>]], 'Extract Function to File' },
      v = { [[ <Esc><cmd>lua require('refactoring').refactor('Extract Variable')<cr>]], 'Extract Variable' },
      i = { [[ <Esc><cmd>lua require('refactoring').refactor('Inline Variable')<cr>]], 'Inline Variable' },
      V = { [[ <Esc><cmd>lua require('refactoring').debug.print_var({})<cr>]], 'Debug Print Var' },
    },
  }

  -- local t_keymap = {
  -- }

  local whichkey = require('which-key')

  whichkey.setup({
    window = {
      border = 'none',
      position = 'bottom', margin = { 1, 0, 1, 0 },
      padding = { 2, 2, 2, 2 },
      winblend = 10,
    },
  })

  whichkey.register(n_keymap, n_opts)
  whichkey.register(v_keymap, v_opts)
  -- whichkey.register(t_keymap, t_opts)
  whichkey.register(next_keymap, next_opts)
  whichkey.register(prev_keymap, prev_opts)
  whichkey.register(local_keymap, local_opts)
end

function M.setup()
  keymap()

  vim.api.nvim_set_keymap('n', 'Q', '@q', { noremap = true })

  vim.api.nvim_set_keymap('n', 'ZQ', '<Nop>', { noremap = true })
  vim.api.nvim_set_keymap('n', 'ZZ', '<Nop>', { noremap = true })

  vim.api.nvim_set_keymap('n', '<M-o>', '<cmd>RnvimrToggle<cr>', { noremap = true })

  vim.api.nvim_set_keymap('n', '<M-g>', '<cmd>lua TigToggle()<cr>', { noremap = true })

  vim.api.nvim_set_keymap('n', '<C-w>h', '<cmd>TmuxNavigateLeft<cr>', { noremap = true })
  vim.api.nvim_set_keymap('n', '<C-w>j', '<cmd>TmuxNavigateDown<cr>', { noremap = true })
  vim.api.nvim_set_keymap('n', '<C-w>k', '<cmd>TmuxNavigateUp<cr>', { noremap = true })
  vim.api.nvim_set_keymap('n', '<C-w>l', '<cmd>TmuxNavigateRight<cr>', { noremap = true })
  vim.api.nvim_set_keymap('n', '<C-w>p', '<cmd>TmuxNavigatePrevious<cr>', { noremap = true })

  vim.api.nvim_set_keymap('n', '*', "<Plug>(asterisk-z*)<Cmd>lua require('hlslens').start()<cr>", {})
  vim.api.nvim_set_keymap('n', '#', "<Plug>(asterisk-z#)<Cmd>lua require('hlslens').start()<cr>", {})
  vim.api.nvim_set_keymap('n', 'g*', "<Plug>(asterisk-gz*)<Cmd>lua require('hlslens').start()<cr>", {})
  vim.api.nvim_set_keymap('n', 'g#', "<Plug>(asterisk-gz#)<Cmd>lua require('hlslens').start()<cr>", {})

  vim.api.nvim_set_keymap('x', '*', "<Plug>(asterisk-z*)<Cmd>lua require('hlslens').start()<cr>", {})
  vim.api.nvim_set_keymap('x', '#', "<Plug>(asterisk-z#)<Cmd>lua require('hlslens').start()<cr>", {})
  vim.api.nvim_set_keymap('x', 'g*', "<Plug>(asterisk-gz*)<Cmd>lua require('hlslens').start()<cr>", {})
  vim.api.nvim_set_keymap('x', 'g#', "<Plug>(asterisk-gz#)<Cmd>lua require('hlslens').start()<cr>", {})

  vim.api.nvim_set_keymap('x', 'iu', ':lua require("treesitter-unit").select()<cr>', { noremap = true })
  vim.api.nvim_set_keymap('x', 'au', ':lua require("treesitter-unit").select(true)<cr>', { noremap = true })

  vim.api.nvim_set_keymap('x', 'ih', ':<C-U>lua require("gitsigns").select_hunk()<cr>', { noremap = true })

  vim.api.nvim_set_keymap('c', '<C-j>', '<Plug>(skkeleton-toggle)', { noremap = false })
  vim.api.nvim_set_keymap('c', 'j', "getcmdline()[getcmdpos()-2] ==# 'j' ? '\\<BS>\\<C-c>' : 'j'", { noremap = true, expr = true })

  vim.api.nvim_set_keymap('c', '<C-a>', '<Home>', { noremap = true })
  vim.api.nvim_set_keymap('c', '<C-e>', '<End>', { noremap = true })
  vim.api.nvim_set_keymap('c', '<C-f>', '<Right>', { noremap = true })
  vim.api.nvim_set_keymap('c', '<C-b>', '<Left>', { noremap = true })
  vim.api.nvim_set_keymap('c', '<C-d>', '<Del>', { noremap = true })

  vim.api.nvim_set_keymap('o', 'iu', ':<c-u>lua require("treesitter-unit").select()<cr>', { noremap = true })
  vim.api.nvim_set_keymap('o', 'au', ':<c-u>lua require("treesitter-unit").select(true)<cr>', { noremap = true })

  vim.api.nvim_set_keymap('o', 'ih', ':<C-U>lua require("gitsigns").select_hunk()<cr>', { noremap = true })

  vim.api.nvim_set_keymap('i', '<C-j>', '<Plug>(skkeleton-toggle)', { noremap = false })

  vim.api.nvim_set_keymap('t', '<ESC>', '<C-\\><C-n>', { noremap = true })
  vim.api.nvim_set_keymap('t', '<M-o>', '<C-\\><C-n><cmd>RnvimrToggle<cr>', { noremap = true })
  vim.api.nvim_set_keymap('t', '<M-i>', '<C-\\><C-n><cmd>RnvimrResize<cr>', { noremap = true })

  vim.api.nvim_set_keymap('t', '<M-g>', '<cmd>lua TigToggle()<cr>', { noremap = true })
end

return M
