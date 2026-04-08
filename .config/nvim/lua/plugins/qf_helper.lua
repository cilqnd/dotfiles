return {
  'stevearc/qf_helper.nvim',
  ft = { 'qf' },
  config = function()
    local keymap = vim.api.nvim_set_keymap
    local opts = { noremap = true, silent = true }

    -- quickfix, locationlist 移動
    keymap('n', '[q', '<CMD>QPrev<CR>', opts)
    keymap('n', ']q', '<CMD>QNext<CR>', opts)

    keymap('n', '<Leader>q', '<CMD>QFToggle!<CR>', opts)
    keymap('n', '<Leader>l', '<CMD>LLToggle!<CR>', opts)

    require('qf_helper').setup({
      prefer_loclist = true,
      sort_lsp_diagnostics = true,
      quickfix = {
        autoclose = true,
        default_bindings = false,
        default_options = false,
        max_height = 10,
        min_height = 1,
        track_location = true,
      },
      loclist = {
        autoclose = true,
        default_bindings = false,
        default_options = false,
        max_height = 10,
        min_height = 1,
        track_location = true,
      },
    })
  end
}
