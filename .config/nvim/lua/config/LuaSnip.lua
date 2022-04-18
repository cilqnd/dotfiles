local M = {}

function M.setup()
  require('luasnip.loaders.from_vscode').lazy_load()
  require('luasnip').filetype_extend('typescript', { 'javascript' })
  require('luasnip').filetype_extend('typescriptreact', { 'javascript', 'typescript' })
  require('luasnip').filetype_extend('gitcommit', { 'markdown' })
end

return M
