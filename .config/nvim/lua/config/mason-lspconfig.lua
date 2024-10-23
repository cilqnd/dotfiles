local M = {}

function M.setup()
  require('mason-lspconfig').setup()
  require('mason-lspconfig').setup_handlers({
      function(server)
        local opts = {
            offset_encoding = "utf-8",
            capabilities = require('cmp_nvim_lsp').default_capabilities(),
            on_attach = function(_, bufnr)
              local keymap = vim.keymap.set
              local bufopts = { noremap = true, silent = true, buffer = bufnr }

              keymap('n', 'gd', vim.lsp.buf.definition, bufopts)
              keymap('n', 'K', vim.lsp.buf.hover, bufopts)
              keymap('n', 'gi', vim.lsp.buf.implementation, bufopts)
              keymap('n', 'gr', vim.lsp.buf.references, bufopts)
              keymap('n', '<Leader>a', vim.lsp.buf.code_action, bufopts)
              keymap('n', '<Leader>rn', vim.lsp.buf.rename, bufopts)
              keymap('n', '<C-k>', vim.lsp.buf.signature_help, bufopts)
              keymap('i', '<C-k>', vim.lsp.buf.signature_help, bufopts)
            end
        }

        require('lspconfig')[server].setup(opts)
      end
  })
end

return M
