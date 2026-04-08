return {
  'shaunsingh/nord.nvim',
  config = function()
    vim.g.nord_disable_background = true

    -- options
    vim.g.nord_borders = true
    vim.g.nord_contrast = true
    vim.g.nord_cursorline_transparent = true
    vim.g.nord_enable_sidebar_background = true
    vim.g.nord_uniform_diff_background = true

    require('nord').set()

    vim.cmd [[colorscheme nord]]
  end,
}
