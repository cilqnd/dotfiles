local M = {}

function M.setup()
  local null_ls = require('null-ls')

  null_ls.setup({
      debounce = 150,
      save_after_format = false,
      root_dir = require('null-ls.utils').root_pattern '.git',
      sources = {
        -- diagnostics
        null_ls.builtins.diagnostics.markdownlint,
        null_ls.builtins.diagnostics.tidy,
        null_ls.builtins.diagnostics.gitlint,

        -- formatting
        null_ls.builtins.formatting.markdownlint,
        null_ls.builtins.formatting.trim_newlines,
        null_ls.builtins.formatting.trim_whitespace,
        null_ls.builtins.formatting.jq,

        -- code_actions
        null_ls.builtins.code_actions.gitsigns,
        null_ls.builtins.code_actions.gitrebase,

        -- completion
        null_ls.builtins.completion.luasnip,
        null_ls.builtins.completion.spell,

        -- hover
        null_ls.builtins.hover.dictionary,
      },
  })
end

return M
