local M = {}

function M.setup()
  vim.cmd[[let g:sandwich#recipes = deepcopy(g:sandwich#default_recipes)]]
end

return M
