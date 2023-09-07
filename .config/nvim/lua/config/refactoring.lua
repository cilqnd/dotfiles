local M = {}

function M.setup()
  local options = { noremap = true, silent = true, expr = false }

  -- Remaps for the refactoring operations currently offered by the plugin
  vim.api.nvim_set_keymap("v", "<Leader>Re", [[ <Esc><Cmd>lua require('refactoring').refactor('Extract Function')<CR>]],
    { noremap = true, silent = true, expr = false })
  vim.api.nvim_set_keymap("v", "<Leader>Rf",
    [[ <Esc><Cmd>lua require('refactoring').refactor('Extract Function To File')<CR>]],
    { noremap = true, silent = true, expr = false })
  vim.api.nvim_set_keymap("v", "<Leader>Rv", [[ <Esc><Cmd>lua require('refactoring').refactor('Extract Variable')<CR>]],
    { noremap = true, silent = true, expr = false })
  vim.api.nvim_set_keymap("v", "<Leader>Ri", [[ <Esc><Cmd>lua require('refactoring').refactor('Inline Variable')<CR>]],
    { noremap = true, silent = true, expr = false })

  -- Extract block doesn't need visual mode
  vim.api.nvim_set_keymap("n", "<Leader>Rb", [[ <Cmd>lua require('refactoring').refactor('Extract Block')<CR>]],
    { noremap = true, silent = true, expr = false })
  vim.api.nvim_set_keymap("n", "<Leader>Rbf", [[ <Cmd>lua require('refactoring').refactor('Extract Block To File')<CR>]],
    { noremap = true, silent = true, expr = false })

  -- Inline variable can also pick up the identifier currently under the cursor without visual mode
  vim.api.nvim_set_keymap("n", "<Leader>Ri", [[ <Cmd>lua require('refactoring').refactor('Inline Variable')<CR>]],
    { noremap = true, silent = true, expr = false })

  -- prompt for a refactor to apply when the remap is triggered
  vim.api.nvim_set_keymap(
    'v',
    '<Leader>Rr',
    ':lua require("refactoring").select_refactor()<CR>',
    { noremap = true, silent = true, expr = false }
  )

  -- You can also use below = true here to to change the position of the printf
  -- statement (or set two remaps for either one). This remap must be made in normal mode.
  vim.api.nvim_set_keymap(
    'n',
    '<Leader>Rp',
    ':lua require("refactoring").debug.printf({below = false})<CR>',
    { noremap = true }
  )

  -- Print var

  -- Remap in normal mode and passing { normal = true } will automatically find the variable under the cursor and print it
  vim.api.nvim_set_keymap("n", "<Leader>Rv", ":lua require('refactoring').debug.print_var({ normal = true })<CR>",
    { noremap = true })
  -- Remap in visual mode will print whatever is in the visual selection
  vim.api.nvim_set_keymap("v", "<Leader>Rv", ":lua require('refactoring').debug.print_var({})<CR>", { noremap = true })

  -- Cleanup function: this remap should be made in normal mode
  vim.api.nvim_set_keymap("n", "<Leader>Rc", ":lua require('refactoring').debug.cleanup({})<CR>", { noremap = true })

  require('refactoring').setup({
    prompt_func_return_type = {},
    prompt_func_param_type = {},
    printf_statements = {},
    print_var_statements = {},
  })
end

return M
