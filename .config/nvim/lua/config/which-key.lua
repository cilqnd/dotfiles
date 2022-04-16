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
    ['1'] = { '<CMD>BufferLineGoToBuffer 1<CR>', 'Buffer 1' },
    ['2'] = { '<CMD>BufferLineGoToBuffer 2<CR>', 'Buffer 2' },
    ['3'] = { '<CMD>BufferLineGoToBuffer 3<CR>', 'Buffer 3' },
    ['4'] = { '<CMD>BufferLineGoToBuffer 4<CR>', 'Buffer 4' },
    ['5'] = { '<CMD>BufferLineGoToBuffer 5<CR>', 'Buffer 5' },
    ['6'] = { '<CMD>BufferLineGoToBuffer 6<CR>', 'Buffer 6' },
    ['7'] = { '<CMD>BufferLineGoToBuffer 7<CR>', 'Buffer 7' },
    ['8'] = { '<CMD>BufferLineGoToBuffer 8<CR>', 'Buffer 8' },
    ['9'] = { '<CMD>BufferLineGoToBuffer 9<CR>', 'Buffer 9' },
    a = {
      name = 'Aerial',
      a = { '<CMD>AerialToggle!<CR>', 'Toggle Aerial' },
    },
    b = {
      name = 'Buffer',
      a = { "<CMD>lua require('close_buffers').wipe({ type = 'all' })<CR>", 'Close All Buffer' },
      c = { "<CMD>lua require('close_buffers').delete({type = 'this'})<CR>", 'Close Buffer' },
      o = { "<CMD>lua require('close_buffers').wipe({ type = 'other' })<CR>", 'Close Other Buffer' },
      s = { "<CMD>BufferLinePick<CR>", 'Select Buffer' },
    },
    B = {
      name = 'Bookmark',
      b = { '<Plug>(Marks-set-bookmark0)<CR>', 'Set' },
      l = { '<CMD>BookmarksList 0<CR>', 'List' },
      L = { '<CMD>BookmarksQFListAll<CR>', 'List All' },
    },
    c = { '<CMD>CodeActionMenu<CR>', 'Code Action Menu' },
    d = {
      name = 'Diff',
      c = { '<CMD>DiffviewClose<CR>', 'Close' },
      f = { '<CMD>DiffviewToggleFiles<CR>', 'Toggle Files' },
      F = { '<CMD>DiffviewFocusFiles<CR>', 'Focus Files' },
      h = { '<CMD>DiffviewFileHistory<CR>', 'History' },
      o = { '<CMD>DiffviewOpen<CR>', 'Open' },
      r = { '<CMD>DiffviewRefresh<CR>', 'Refresh' },
    },
    f = {
      name = 'Find',
      b = { '<CMD>lua require("telescope.builtin").buffers()<CR>', 'Buffers' },
      c = { '<CMD>lua require("telescope").extensions.neoclip.default()<CR>', 'Clipboard' },
      C = { '<CMD>lua require("telescope.builtin").commands()<CR>', 'Commands' },
      f = { '<CMD>lua require("telescope.builtin").git_files()<CR>', 'Git Files' },
      F = { '<CMD>lua require("telescope.builtin").find_files()<CR>', 'Files' },
      g = { '<CMD>lua require("telescope.builtin").live_grep()<CR>', 'Live Grep' },
      h = { '<CMD>lua require("telescope.builtin").help_tags()<CR>', 'Help' },
      m = { '<CMD>Telescope harpoon marks<CR>', 'Marks' },
      o = { '<CMD>lua require("telescope.builtin").oldfiles()<CR>', 'Old Files' },
      O = { '<CMD>lua require("telescope").extensions.frecency.frecency()<CR>', 'Frecency' },
      P = { '<CMD>lua require("telescope").extensions.packer.packer({})<CR>', 'Packer' },
      s = { '<CMD>lua require("telescope").extensions.possession.list()<CR>', 'Session' },
      t = { '<CMD>TodoTelescope<CR>', 'TODO' },
      w = { '<CMD>lua require("telescope.builtin").current_buffer_fuzzy_find()<CR>', 'Current Buffer' },
      l = {
        name = 'LSP',
        a = { '<CMD>lua require("telescope.builtin").lsp_code_actions()<CR>', 'Lsp Code Actions' },
        d = { '<CMD>lua require("telescope.builtin").diagnostics()<CR>', 'Diagnostics' },
        i = { '<CMD>lua require("telescope.builtin").lsp_implementations()<CR>', 'Goto Implementation' },
        r = { '<CMD>lua require("telescope.builtin").lsp_references()<CR>', 'Lsp References' },
        s = { '<CMD>lua require("telescope.builtin").lsp_document_symbols()<CR>', 'Lsp Document Symbols' },
        w = { '<CMD>lua require("telescope.builtin").lsp_workspace_symbols()<CR>', 'Lsp Workspace Document Symbols' },
      },
      p = {
        name = 'Project',
        p = { '<CMD>lua require("telescope").extensions.project.project({})<CR>', 'List' },
        s = { '<CMD>lua require("telescope").extensions.repo.list({})<CR>', 'Search' },
      },
    },
    g = {
      name = 'Git',
      b = { '<CMD>lua require("gitsigns").blame_line()<CR>', 'Blame Line' },
      c = { '<CMD>TigOpenCurrentFile<CR>', 'Tig Current File' },
      g = { '<CMD>Tig<CR>', 'Tig' },
      l = { '<CMD>Gitsigns setloclist<CR>', 'Locationlist'},
      m = { '<CMD>GitMessenger<CR>', 'Git Blame' },
      p = { '<CMD>lua require("gitsigns").preview_hunk()<CR>', 'Preview Hunk' },
      s = { '<CMD>TigStatus<CR>', 'Tig Status' },
      S = { '<CMD>split | TigStatus<CR>', 'Split Tig Status' },
      q = { '<CMD>Gitsigns setqflist<CR>', 'Quickfix'},
      v = { '<CMD>vsplit | TigStatus<CR>', 'Vsplit Tig Status' },
    },
    j = {
      name = 'Jump',
      a = { "<CMD>lua require('harpoon.mark').add_file()<CR>", 'Add File' },
      j = { "<CMD>lua require('harpoon.ui').toggle_quick_menu()<CR>", 'UI Menu' },
      m = { "<CMD>Telescope harpoon marks<CR>", 'Marks' },
    },
    m = {
      name = 'Mark',
      l = { '<CMD>MarksListBuf<CR>', 'Marks List' },
      L = { '<CMD>MarksQFListAll<CR>', 'Marks List All' },
    },
    p = {
      name = 'Packer',
      i = { '<CMD>lua require("packer").install()<CR>', 'Install' },
      u = { '<CMD>lua require("packer").update()<CR>', 'Update' },
      s = { '<CMD>lua require("packer").sync()<CR>', 'Sync' },
      r = { '<CMD>lua require("packer").clean()<CR>', 'Clean' },
      c = { '<CMD>lua require("packer").compile()<CR>', 'Compile' },
    },
    q = { '<CMD>q<CR>', 'Quit' },
    R = {
      name = 'Refactor',
      i = { [[ <Esc><CMD>lua require('refactoring').refactor('Inline Variable')<CR>]], 'Inline Variable' },
      p = { [[ <Esc><CMD>lua require('refactoring').debug.printf({below = false})<CR>]], 'Debug Print' },
      c = { [[ <Esc><CMD>lua require('refactoring').debug.cleanup({below = false})<CR>]], 'Debug Cleanup' },
    },
    s = {
      name = 'Session',
      s = { '<CMD>PossessionSave<CR>', 'Save' },
      S = { '<CMD>PossessionShow<CR>', 'Show' },
      l = { '<CMD>PossessionLoad<CR>', 'Load' },
      L = { '<CMD>PossessionList<CR>', 'List' },
      d = { '<CMD>PossessionDelete<CR>', 'Delete' },
      m = { '<CMD>PossessionMigrate<CR>', 'Migrate' },
    },
    t = {
      name = 'Trouble',
      t = { '<CMD>TroubleToggle<CR>', 'Toggle'},
      w = { '<CMD>Trouble workspace_diagnostics<CR>', 'Workspace Diagnostic'},
      d = { '<CMD>Trouble document_diagnostics<CR>', 'Buffer Diagnostic'},
      l = { '<CMD>Trouble loclist<CR>', 'Locationlist'},
      q = { '<CMD>Trouble quickfix<CR>', 'Quickfix'},
      r = { '<CMD>Trouble lsp_references<CR>', 'LSP References'},
    },
    w = { '<CMD>update<CR>', 'Save' },
  }

  local next_keymap = {
    name = 'Next',
    a = { '<CMD>AerialNext<CR>', 'Aerial' },
    b = { '<CMD>BufferLineCycleNext<CR>', 'Buffer' },
    B = { '<Plug>(Marks-next-bookmark0)<CR>', 'Bookmark' },
    c = { '<Plug>(git-conflict-next-conflict)<CR>', 'Conflict' },
    d = { '<CMD>lua vim.diagnostic.goto_next()<CR>', 'Diagnostic' },
    e = { '<CMD>lua vim.diagnostic.goto_next({severity = vim.diagnostic.severity.ERROR})<CR>', 'Error Diagnostic' },
    g = { "<CMD>lua require('gitsigns.actions').next_hunk()<CR>", 'Hunk' },
    j = { "<CMD>lua require('harpoon.ui').nav_next()<CR>", 'Jump To File' },
    m = { '<Plug>(Marks-next)<CR>', 'Mark' },
    l = { '<CMD>LLNext<CR>', 'Locationlist' },
    q = { '<CMD>QNext<CR>', 'Quickfix' },
    t = { '<CMD>lua require("trouble").next({skip_groups = true, jump = true})<CR>', 'Trouble' },
  }

  local prev_keymap = {
    name = 'Previous',
    a = { '<CMD>AerialPrev<CR>', 'Aerial' },
    b = { '<CMD>BufferLineCyclePrev<CR>', 'Buffer' },
    B = { '<Plug>(Marks-prev-bookmark0)<CR>', 'Bookmark' },
    c = { '<Plug>(git-conflict-prev-conflict)<CR>', 'Conflict' },
    d = { '<CMD>lua vim.diagnostic.goto_prev()<CR>', 'Diagnostic' },
    e = { '<CMD>lua vim.diagnostic.goto_prev({severity = vim.diagnostic.severity.ERROR})<CR>', 'Error Diagnostic' },
    g = { "<CMD>lua require('gitsigns.actions').prev_hunk()<CR>", 'Hunk' },
    j = { "<CMD>lua require('harpoon.ui').nav_prev()<CR>", 'Jump To File' },
    m = { '<Plug>(Marks-prev)<CR>', 'Mark' },
    l = { '<CMD>LLPrev<CR>', 'Locationlist' },
    q = { '<CMD>QPrev<CR>', 'Quickfix' },
    t = { '<CMD>lua require("trouble").previous({skip_groups = true, jump = true})<CR>', 'Trouble' },
  }

  local local_keymap = {
    name = 'Localleader',
    q = { '<CMD>QFToggle<CR>', 'Toggle Quickfix' },
    l = { '<CMD>LLToggle<CR>', 'Toggle Locationlist' },
  }

  local v_keymap = {
    c = { '<CMD>CodeActionMenu<CR>', 'Code Action Menu' },
    r = {
      name = 'Refactor',
      e = { [[ <Esc><CMD>lua require('refactoring').refactor('Extract Function')<CR>]], 'Extract Function' },
      f = { [[ <Esc><CMD>lua require('refactoring').refactor('Extract Function to File')<CR>]], 'Extract Function to File' },
      v = { [[ <Esc><CMD>lua require('refactoring').refactor('Extract Variable')<CR>]], 'Extract Variable' },
      i = { [[ <Esc><CMD>lua require('refactoring').refactor('Inline Variable')<CR>]], 'Inline Variable' },
      V = { [[ <Esc><CMD>lua require('refactoring').debug.print_var({})<CR>]], 'Debug Print Var' },
    },
  }

  local whichkey = require('which-key')

  whichkey.setup({
    window = {
      border = 'none',
      position = 'bottom', margin = { 1, 0, 1, 0 },
      padding = { 2, 2, 2, 2 },
      winblend = 5,
    },
  })

  whichkey.register(n_keymap, n_opts)
  whichkey.register(v_keymap, v_opts)
  whichkey.register(next_keymap, next_opts)
  whichkey.register(prev_keymap, prev_opts)
  whichkey.register(local_keymap, local_opts)
end

function M.setup()
  keymap()

  vim.api.nvim_set_keymap('n', '<C-L>', ':nohlsearch<CR>', { noremap = true, silent = true })

  vim.api.nvim_set_keymap('n', 'Q', '@q', { noremap = true })

  vim.api.nvim_set_keymap('n', 'ZQ', '<Nop>', { noremap = true })
  vim.api.nvim_set_keymap('n', 'ZZ', '<Nop>', { noremap = true })

  vim.api.nvim_set_keymap('n', '<M-o>', '<CMD>RnvimrToggle<CR>', { noremap = true })

  vim.api.nvim_set_keymap('n', '<M-g>', '<CMD>TigToggle<CR>', { noremap = true })

  -- vim.api.nvim_set_keymap('n', '<C-W>h', '<CMD>TmuxNavigateLeft<CR>', { noremap = true })
  -- vim.api.nvim_set_keymap('n', '<C-W>j', '<CMD>TmuxNavigateDown<CR>', { noremap = true })
  -- vim.api.nvim_set_keymap('n', '<C-W>k', '<CMD>TmuxNavigateUp<CR>', { noremap = true })
  -- vim.api.nvim_set_keymap('n', '<C-W>l', '<CMD>TmuxNavigateRight<CR>', { noremap = true })
  -- vim.api.nvim_set_keymap('n', '<C-W>p', '<CMD>TmuxNavigatePrevious<CR>', { noremap = true })
  vim.api.nvim_set_keymap('n', '<C-W>h', '<CMD>lua require("tmux").move_left()<CR>', { noremap = true })
  vim.api.nvim_set_keymap('n', '<C-W>j', '<CMD>lua require("tmux").move_bottom()<CR>', { noremap = true })
  vim.api.nvim_set_keymap('n', '<C-W>k', '<CMD>lua require("tmux").move_top()<CR>', { noremap = true })
  vim.api.nvim_set_keymap('n', '<C-W>l', '<CMD>lua require("tmux").move_right()<CR>', { noremap = true })

  vim.api.nvim_set_keymap('t', '<C-W>h', '<CMD>lua require("tmux").move_left()<CR>', { noremap = true })
  vim.api.nvim_set_keymap('t', '<C-W>j', '<CMD>lua require("tmux").move_bottom()<CR>', { noremap = true })
  vim.api.nvim_set_keymap('t', '<C-W>k', '<CMD>lua require("tmux").move_top()<CR>', { noremap = true })
  vim.api.nvim_set_keymap('t', '<C-W>l', '<CMD>lua require("tmux").move_right()<CR>', { noremap = true })

  vim.api.nvim_set_keymap('n', '<M-w>h', '<CMD>lua require("tmux").resize_left()<CR>', { noremap = true })
  vim.api.nvim_set_keymap('n', '<M-w>j', '<CMD>lua require("tmux").resize_bottom()<CR>', { noremap = true })
  vim.api.nvim_set_keymap('n', '<M-w>k', '<CMD>lua require("tmux").resize_top()<CR>', { noremap = true })
  vim.api.nvim_set_keymap('n', '<M-w>l', '<CMD>lua require("tmux").resize_right()<CR>', { noremap = true })

  vim.api.nvim_set_keymap('t', '<M-w>h', '<CMD>lua require("tmux").resize_left()<CR>', { noremap = true })
  vim.api.nvim_set_keymap('t', '<M-w>j', '<CMD>lua require("tmux").resize_bottom()<CR>', { noremap = true })
  vim.api.nvim_set_keymap('t', '<M-w>k', '<CMD>lua require("tmux").resize_top()<CR>', { noremap = true })
  vim.api.nvim_set_keymap('t', '<M-w>l', '<CMD>lua require("tmux").resize_right()<CR>', { noremap = true })

  vim.api.nvim_set_keymap('n', '*', "<Plug>(asterisk-z*)<CMD>lua require('hlslens').start()<CR>", {})
  vim.api.nvim_set_keymap('n', '#', "<Plug>(asterisk-z#)<CMD>lua require('hlslens').start()<CR>", {})
  vim.api.nvim_set_keymap('n', 'g*', "<Plug>(asterisk-gz*)<CMD>lua require('hlslens').start()<CR>", {})
  vim.api.nvim_set_keymap('n', 'g#', "<Plug>(asterisk-gz#)<CMD>lua require('hlslens').start()<CR>", {})

  vim.api.nvim_set_keymap('x', '*', "<Plug>(asterisk-z*)<CMD>lua require('hlslens').start()<CR>", {})
  vim.api.nvim_set_keymap('x', '#', "<Plug>(asterisk-z#)<CMD>lua require('hlslens').start()<CR>", {})
  vim.api.nvim_set_keymap('x', 'g*', "<Plug>(asterisk-gz*)<CMD>lua require('hlslens').start()<CR>", {})
  vim.api.nvim_set_keymap('x', 'g#', "<Plug>(asterisk-gz#)<CMD>lua require('hlslens').start()<CR>", {})

  vim.api.nvim_set_keymap('x', 'iu', ':lua require("treesitter-unit").select()<CR>', { noremap = true })
  vim.api.nvim_set_keymap('x', 'au', ':lua require("treesitter-unit").select(true)<CR>', { noremap = true })

  vim.api.nvim_set_keymap('x', 'ih', ':<C-U>lua require("gitsigns").select_hunk()<CR>', { noremap = true })

  vim.api.nvim_set_keymap('c', '<C-J>', '<Plug>(skkeleton-toggle)', { noremap = false })
  vim.api.nvim_set_keymap('c', 'j', [[getcmdline()[getcmdpos()-2] ==# 'j' ? '<BS><C-c>' : 'j']], { noremap = true, expr = true })

  vim.api.nvim_set_keymap('c', '<C-A>', '<Home>', { noremap = true })
  vim.api.nvim_set_keymap('c', '<C-E>', '<End>', { noremap = true })
  vim.api.nvim_set_keymap('c', '<C-F>', '<Right>', { noremap = true })
  vim.api.nvim_set_keymap('c', '<C-B>', '<Left>', { noremap = true })
  vim.api.nvim_set_keymap('c', '<C-D>', '<Del>', { noremap = true })

  vim.api.nvim_set_keymap('o', 'iu', ':<C-U>lua require("treesitter-unit").select()<CR>', { noremap = true })
  vim.api.nvim_set_keymap('o', 'au', ':<C-U>lua require("treesitter-unit").select(true)<CR>', { noremap = true })

  vim.api.nvim_set_keymap('o', 'ih', ':<C-U>lua require("gitsigns").select_hunk()<CR>', { noremap = true })

  vim.api.nvim_set_keymap('i', '<C-J>', '<Plug>(skkeleton-toggle)', { noremap = false })

  vim.api.nvim_set_keymap('t', '<ESC>', [[<C-\><C-n>]], { noremap = true })
  vim.api.nvim_set_keymap('t', '<M-o>', [[<C-\><C-n><CMD>RnvimrToggle<CR>]], { noremap = true })
  vim.api.nvim_set_keymap('t', '<M-i>', [[<C-\><C-n><CMD>RnvimrResize<CR>]], { noremap = true })

  vim.api.nvim_set_keymap('t', '<M-g>', '<CMD>TigToggle<CR>', { noremap = true })
end

return M
