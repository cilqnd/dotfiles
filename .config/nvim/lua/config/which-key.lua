local M = {}

function M.setup()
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

  local local_x_opts = {
    mode = 'x',
    prefix = '<localleader>',
    buffer = nil,
    silent = true,
    noremap = true,
    nowait = false,
  }

  local local_o_opts = {
    mode = 'o',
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
      b = { '<CMD>lua require("marks").set_bookmark0()<CR>', 'Set' },
      d = { '<CMD>lua require("marks").delete_bookmark0()<CR>', 'Delete' },
      l = { [[:<C-U>lua require("marks").bookmark_state:to_list("quickfixlist", 0)<CR>:<C-U>copen<CR>]], 'List' },
      L = { [[:<C-U>lua require("marks").bookmark_state:all_to_list("quickfixlist")<CR>:<C-U>copen<CR>]], 'List All' },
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
    D = {
      name = 'Diagnostics',
      a = { '<CMD>lua require("diaglist").open_all_diagnostics()<CR>', 'All' },
      b = { '<CMD>lua require("diaglist").open_buffer_diagnostics()<CR>', 'Buffer' },
    },
    f = {
      name = 'Find',
      b = { '<CMD>lua require("telescope.builtin").buffers()<CR>', 'Buffers' },
      c = { '<CMD>lua require("telescope").extensions.neoclip.default()<CR>', 'Clipboard' },
      C = { '<CMD>lua require("telescope.builtin").commands()<CR>', 'Commands' },
      f = { '<CMD>lua require("telescope.builtin").git_files()<CR>', 'Git Files' },
      F = { '<CMD>lua require("telescope.builtin").find_files()<CR>', 'Files' },
      ga = { '<CMD>lua require("telescope.builtin").live_grep({ grep_open_files = true })<CR>', 'Live Grep All Buffer' },
      gc = { '<CMD>lua require("telescope.builtin").current_buffer_fuzzy_find()<CR>', 'Live Grep Current Buffer' },
      gd = { '<CMD>lua require("telescope.builtin").live_grep({ search_dirs = { vim.fn.expand("%:p:h") } })<CR>', 'Live Grep Current Directory' },
      gg = { '<CMD>lua require("telescope.builtin").live_grep()<CR>', 'Live Grep Git Repository' },
      h = { '<CMD>lua require("telescope.builtin").help_tags()<CR>', 'Help' },
      -- あまり使用しないため
      -- lazy-load 対応まで待機
      -- m = { '<CMD>lua require("telescope").extensions.harpoon.marks()<CR>', 'Marks' },
      o = { '<CMD>lua require("telescope.builtin").oldfiles()<CR>', 'Old Files' },
      O = { '<CMD>lua require("telescope").extensions.frecency.frecency()<CR>', 'Frecency' },
      P = { '<CMD>lua require("telescope").extensions.packer.packer({})<CR>', 'Packer' },
      s = { '<CMD>lua require("telescope").extensions.possession.list()<CR>', 'Session' },
      t = { '<CMD>TodoTelescope<CR>', 'TODO' },
      z = { '<CMD>lua require("telescope").extensions.zoxide.list({})<CR>', 'Change Directory (ZOXIDE)' },
      l = {
        name = 'LSP',
        a = { '<CMD>lua require("telescope.builtin").lsp_code_actions()<CR>', 'Lsp Code Actions' },
        d = { '<CMD>lua require("telescope.builtin").diagnostics()<CR>', 'Diagnostics' },
        i = { '<CMD>lua require("telescope.builtin").lsp_implementations()<CR>', 'Goto Implementation' },
        r = { '<CMD>lua require("telescope.builtin").lsp_references()<CR>', 'Lsp References' },
        s = { '<CMD>lua require("telescope.builtin").lsp_document_symbols()<CR>', 'Lsp Document Symbols' },
        w = { '<CMD>lua require("telescope.builtin").lsp_dynamic_workspace_symbols()<CR>', 'Lsp Workspace Document Symbols' },
      },
      p = {
        name = 'Project',
        p = { '<CMD>lua require("telescope").extensions.project.project({})<CR>', 'List' },
        s = { '<CMD>lua require("telescope").extensions.repo.list({})<CR>', 'Search' },
      },
    },
    F = { '<CMD>lua vim.lsp.buf.formatting()<CR>', 'Format' },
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
      Q = { '<CMD>GitConflictListQf<CR>', 'Conflict To Quickfix' },
      v = { '<CMD>vsplit | TigStatus<CR>', 'Vsplit Tig Status' },
    },
    j = {
      name = 'Jump',
      a = { "<CMD>lua require('harpoon.mark').add_file()<CR>", 'Add File' },
      j = { "<CMD>lua require('harpoon.ui').toggle_quick_menu()<CR>", 'UI Menu' },
    },
    l = {
      name = 'LSP',
      c = { '<CMD>lua vim.lsp.codelens.run()<CR>', 'Run CodeLens' },
      C = { '<CMD>lua vim.lsp.codelens.refresh()<CR>', 'Refresh CodeLens' },
      e = { '<CMD>lua vim.diagnostic.open_float()<CR>', 'Float Error' },
      h = { '<CMD>lua vim.diagnostic.hide()<CR>', 'Hide Diagnostics' },
      i = {
        name = 'Install',
        c = { '<CMD>LspInfo<CR>', 'Current Info' },
        i = { '<CMD>LspInstallInfo<CR>', 'Info' },
        r = { '<CMD>LspRestart<CR>', 'Restart' },
        s = { '<CMD>LspStart<CR>', 'Start' },
        S = { '<CMD>LspStop<CR>', 'Stop' },
      },
      l = { '<CMD>lua vim.diagnostic.setloclist()<CR>', 'Diagnostic Locationlist' },
      q = { '<CMD>lua vim.diagnostic.setqflist()<CR>', 'Diagnostic QuickFix' },
      t = {
        name = 'Typescript',
        o = { '<CMD>TSLspOrganize<CR>', 'Organize Import' },
        r = { '<CMD>TSLspRenameFile<CR>', 'Rename File' },
        a = { '<CMD>TSLspImportAll<CR>', 'Import All' },
        c = { '<CMD>TSLspImportCurrent<CR>', 'Import Under Cursor Line' },
        i = { '<CMD>TSLspToggleInlayHints<CR>', 'Toggle Inlay Hints' },
      },
    },
    m = {
      name = 'Mark',
      l = { [[:<C-U>lua require("marks").mark_state:buffer_to_list("quickfixlist")<CR>:<C-U>copen<CR>]], 'Marks List' },
      L = { [[:<C-U>lua require("marks").mark_state:all_to_list("quickfixlist")<CR>:<C-U>copen<CR>]], 'Marks List All' },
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
    B = { '<CMD>BufferLineMoveNext<CR>', 'Move Buffer Next' },
    c = { [[<Plug>(git-conflict-next-conflict)]], 'Conflict' },
    d = { '<CMD>lua vim.diagnostic.goto_next()<CR>', 'Diagnostic' },
    e = { '<CMD>lua vim.diagnostic.goto_next({severity = vim.diagnostic.severity.ERROR})<CR>', 'Error Diagnostic' },
    g = { "<CMD>lua require('gitsigns.actions').next_hunk()<CR>", 'Hunk' },
    j = { "<CMD>lua require('harpoon.ui').nav_next()<CR>", 'Jump To File' },
    m = { '<CMD>lua require("marks").next()<CR>', 'Mark' },
    M = { '<CMD>lua require("marks").next_bookmark0()<CR>', 'Bookmark' },
    l = { '<CMD>LLNext<CR>', 'Locationlist' },
    q = { '<CMD>QNext<CR>', 'Quickfix' },
    t = { '<CMD>lua require("trouble").next({skip_groups = true, jump = true})<CR>', 'Trouble' },
  }

  local prev_keymap = {
    name = 'Previous',
    a = { '<CMD>AerialPrev<CR>', 'Aerial' },
    b = { '<CMD>BufferLineCyclePrev<CR>', 'Buffer' },
    B = { '<CMD>BufferLineMovePrev<CR>', 'Move Buffer Prev' },
    c = { [[<Plug>(git-conflict-prev-conflict)]], 'Conflict' },
    d = { '<CMD>lua vim.diagnostic.goto_prev()<CR>', 'Diagnostic' },
    e = { '<CMD>lua vim.diagnostic.goto_prev({severity = vim.diagnostic.severity.ERROR})<CR>', 'Error Diagnostic' },
    g = { "<CMD>lua require('gitsigns.actions').prev_hunk()<CR>", 'Hunk' },
    j = { "<CMD>lua require('harpoon.ui').nav_prev()<CR>", 'Jump To File' },
    m = { '<CMD>lua require("marks").prev()<CR>', 'Mark' },
    M = { '<CMD>lua require("marks").prev_bookmark0()<CR>', 'Bookmark' },
    l = { '<CMD>LLPrev<CR>', 'Locationlist' },
    q = { '<CMD>QPrev<CR>', 'Quickfix' },
    t = { '<CMD>lua require("trouble").previous({skip_groups = true, jump = true})<CR>', 'Trouble' },
  }

  local local_keymap = {
    name = 'Localleader',
    d = {
      name = 'Definition',
      f = { '<CMD>lua require("nvim-treesitter.textobjects.lsp_interop").peek_definition_code("@class.outer")<CR>', 'Peek Definition Function' },
      F = { '<CMD>lua require("nvim-treesitter.textobjects.lsp_interop").peek_definition_code("@function.outer")<CR>', 'Peek Definition Class' },
    },
    l = { '<CMD>LLToggle<CR>', 'Toggle Locationlist' },
    q = { '<CMD>QFToggle<CR>', 'Toggle Quickfix' },
    v = { ':lua require("nvim-treesitter.incremental_selection").init_selection()<CR>', 'Init Selection' },
  }

  local local_x_keymap = {
    name = 'X Mode Localleader',
    d = { ':lua require("nvim-treesitter.incremental_selection").node_decremental()<CR>', 'Node Decremental' },
    i = { ':lua require("nvim-treesitter.incremental_selection").node_incremental()<CR>', 'Node Incremental' },
    s = { ':lua require("nvim-treesitter.incremental_selection").scope_incremental()<CR>', 'Scope Incremental' },
    [','] = { [[:lua require("nvim-treesitter.textsubjects").prev_select(vim.fn.getpos("'<"), vim.fn.getpos("'>"))<CR>]], 'Prev Select' },
    ['.'] = { [[:lua require("nvim-treesitter.textsubjects").select("textsubjects-smart", true, vim.fn.getpos("'<"), vim.fn.getpos("'>"))<CR>]], 'Smart Select' },
    [':'] = { [[:lua require("nvim-treesitter.textsubjects").select("textsubjects-container-inner", true, vim.fn.getpos("'<"), vim.fn.getpos("'>"))<CR>]], 'Inner Select' },
    [';'] = { [[:lua require("nvim-treesitter.textsubjects").select("textsubjects-container-outer", true, vim.fn.getpos("'<"), vim.fn.getpos("'>"))<CR>]], 'Outer Select' },
  }

  local local_o_keymap = {
    name = 'O Mode Localleader',
    [','] = { [[:lua require("nvim-treesitter.textsubjects").prev_select(vim.fn.getpos("."), vim.fn.getpos("."))<CR>]], 'Prev Select' },
    ['.'] = { [[:lua require("nvim-treesitter.textsubjects").select("textsubjects-smart", false, vim.fn.getpos("."), vim.fn.getpos("."))<CR>]], 'Smart Select' },
    [':'] = { [[:lua require("nvim-treesitter.textsubjects").select("textsubjects-container-inner", false, vim.fn.getpos("."), vim.fn.getpos("."))<CR>]], 'Inner Select' },
    [';'] = { [[:lua require("nvim-treesitter.textsubjects").select("textsubjects-container-outer", false, vim.fn.getpos("."), vim.fn.getpos("."))<CR>]], 'Outer Select' },
  }

  local v_keymap = {
    c = { '<CMD>CodeActionMenu<CR>', 'Code Action Menu' },
    r = {
      name = 'Refactor',
      e = { [[<Esc><CMD>lua require('refactoring').refactor('Extract Function')<CR>]], 'Extract Function' },
      f = { [[<Esc><CMD>lua require('refactoring').refactor('Extract Function to File')<CR>]], 'Extract Function to File' },
      v = { [[<Esc><CMD>lua require('refactoring').refactor('Extract Variable')<CR>]], 'Extract Variable' },
      i = { [[<Esc><CMD>lua require('refactoring').refactor('Inline Variable')<CR>]], 'Inline Variable' },
      V = { [[<Esc><CMD>lua require('refactoring').debug.print_var({})<CR>]], 'Debug Print Var' },
    },
  }

  local whichkey = require('which-key')

  whichkey.setup({
    -- plugins = {
    --   marks = false,
    --   registers = false,
    --   spelling = {
    --     enabled = false,
    --     suggestions = 20,
    --   },
    --   presets = {
    --     operators = false,
    --     motions = false,
    --     text_objects = false,
    --     windows = false,
    --     nav = false,
    --     z = false,
    --     g = false,
    --   },
    -- },
    window = {
      border = 'none',
      position = 'bottom',
      margin = { 1, 0, 1, 0 },
      padding = { 2, 2, 2, 2 },
      winblend = 5,
    },
    layout = {
      height = { min = 4, max = 25 },
      width = { min = 20, max = 50 },
      spacing = 3,
      align = 'left',
    },
    -- ignore_missing = false,
    -- hidden = { '<silent>', '<cmd>', '<Cmd>', '<CR>', 'call', 'lua', '^:', '^ ' },
    show_help = true,
    -- triggers = 'auto',
    -- triggers = {
    --   '<leader>',
    --   '<localleader>',
    -- },
    -- triggers_blacklist = {
    --   i = { 'j', 'k' },
    --   v = { 'j', 'k' },
    -- },
  })

  whichkey.register(n_keymap, n_opts)
  whichkey.register(v_keymap, v_opts)
  whichkey.register(next_keymap, next_opts)
  whichkey.register(prev_keymap, prev_opts)
  whichkey.register(local_keymap, local_opts)
  whichkey.register(local_x_keymap, local_x_opts)
  whichkey.register(local_o_keymap, local_o_opts)
end


return M
