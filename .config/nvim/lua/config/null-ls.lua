local M = {}

function M.setup()
  local null_ls = require('null-ls')
  null_ls.setup({
    sources = {
      -- markdown
      null_ls.builtins.diagnostics.markdownlint,
      null_ls.builtins.formatting.markdownlint,

      -- -- prettier
      null_ls.builtins.formatting.prettier,

      -- eslint
      null_ls.builtins.diagnostics.eslint,
      null_ls.builtins.formatting.eslint,
      null_ls.builtins.code_actions.eslint,

      -- git
      null_ls.builtins.code_actions.gitsigns,

      -- stylelint
      null_ls.builtins.formatting.stylelint,

      -- sqlfluff
      -- null_ls.builtins.diagnostics.sqlfluff.with({
      --   extra_args = { "--dialect", "sqlite" },
      -- }),
      -- null_ls.builtins.formatting.sqlfluff.with({
      --   extra_args = { "--dialect", "sqlite" },
      -- }),
    },
  })
end

return M
