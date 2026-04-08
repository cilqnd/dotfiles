return {
  'aserowy/tmux.nvim',
  config = function()
    local keymap = vim.api.nvim_set_keymap
    local opts = { noremap = true, silent = true }

    -- tmux と nvim の移動を円滑にする
    keymap('n', '<C-W>h', '<CMD>lua require("tmux").move_left()<CR>', opts)
    keymap('n', '<C-W>j', '<CMD>lua require("tmux").move_bottom()<CR>', opts)
    keymap('n', '<C-W>k', '<CMD>lua require("tmux").move_top()<CR>', opts)
    keymap('n', '<C-W>l', '<CMD>lua require("tmux").move_right()<CR>', opts)
    keymap('n', '<M-w>h', '<CMD>lua require("tmux").resize_left()<CR>', opts)
    keymap('n', '<M-w>j', '<CMD>lua require("tmux").resize_bottom()<CR>', opts)
    keymap('n', '<M-w>k', '<CMD>lua require("tmux").resize_top()<CR>', opts)
    keymap('n', '<M-w>l', '<CMD>lua require("tmux").resize_right()<CR>', opts)

    keymap('t', '<C-W>h', '<CMD>lua require("tmux").move_left()<CR>', opts)
    keymap('t', '<C-W>j', '<CMD>lua require("tmux").move_bottom()<CR>', opts)
    keymap('t', '<C-W>k', '<CMD>lua require("tmux").move_top()<CR>', opts)
    keymap('t', '<C-W>l', '<CMD>lua require("tmux").move_right()<CR>', opts)
    keymap('t', '<M-w>h', '<CMD>lua require("tmux").resize_left()<CR>', opts)
    keymap('t', '<M-w>j', '<CMD>lua require("tmux").resize_bottom()<CR>', opts)
    keymap('t', '<M-w>k', '<CMD>lua require("tmux").resize_top()<CR>', opts)
    keymap('t', '<M-w>l', '<CMD>lua require("tmux").resize_right()<CR>', opts)

    require('tmux').setup({
      copy_sync = {
        -- OS から渡せなくなったため無効に
        enable = false,
      },
      navigation = {
        enable_default_keybindings = false,
      },
      resize = {
        enable_default_keybindings = false,
      }
    })
  end
}
