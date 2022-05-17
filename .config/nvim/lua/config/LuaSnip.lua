local M = {}

function M.setup()
  require('luasnip.loaders.from_vscode').lazy_load()

  local luasnip = require('luasnip');

  luasnip.filetype_extend('typescript', { 'javascript' })
  luasnip.filetype_extend('typescriptreact', { 'javascript', 'typescript' })

  -- luasnip.snippets = {
  --   all = {},
  -- }
end

return M
