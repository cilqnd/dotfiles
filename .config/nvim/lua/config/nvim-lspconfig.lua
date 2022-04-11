local M = {}

local virtualtypes = require('virtualtypes')
local aerial = require('aerial')
local whichkey = require('which-key')

local function keymappings(bufnr)
  local keymap = {
    K = { '<cmd>lua vim.lsp.buf.hover()<cr>', 'Hover Definition' },
  }

  local keymap_l = {
    l = {
      name = 'LSP',
      a = { '<cmd>lua vim.lsp.buf.code_action()<cr>', 'Code Action' },
      e = { '<cmd>lua vim.diagnostic.open_float()<cr>', 'Float Error' },
      d = { '<cmd>Telescope diagnostics<cr>', 'Diagnostics' },
      f = { '<cmd>lua vim.lsp.buf.formatting()<cr>', 'Format Document' },
      h = { '<cmd>lua vim.diagnostic.hide()<cr>', 'Hide Diagnostics' },
      l = { '<cmd>lua vim.lsp.codelens.run()<cr>', 'Run CodeLens' },
      L = { '<cmd>lua vim.lsp.codelens.refresh()<cr>', 'Refresh CodeLens' },
      n = { '<cmd>lua vim.lsp.buf.rename()<cr>', 'Rename' },
      s = { '<cmd>Telescope lsp_document_symbols<cr>', 'Document Symbols' },
      r = { '<cmd>lua vim.lsp.buf.rename()<cr>', 'Rename' }
    }
  }

  local keymap_g = {
    name = 'Goto',
    d = { '<cmd>lua vim.lsp.buf.definition()<cr>', 'Definition' },
    D = { '<Cmd>lua vim.lsp.buf.declaration()<cr>', 'Declaration' },
    i = { '<cmd>lua vim.lsp.buf.implementation()<cr>', 'Goto Implementation' },
    s = { '<cmd>lua vim.lsp.buf.signature_help()<cr>', 'Signature Help' },
    r = { '<cmd>lua vim.lsp.buf.references()<cr>', 'References' },
    t = { '<cmd>lua vim.lsp.buf.type_definition()<cr>', 'Goto Type Definition' },
  }

  whichkey.register(keymap, { buffer = bufnr, prefix = '' })
  whichkey.register(keymap_l, { buffer = bufnr, prefix = '<leader>' })
  whichkey.register(keymap_g, { buffer = bufnr, prefix = 'g' })
end

local function on_attach(client, bufnr)
  keymappings(bufnr)
  virtualtypes.on_attach(client)
  aerial.on_attach(client, bufnr)
end

local capabilities = require('cmp_nvim_lsp').update_capabilities(vim.lsp.protocol.make_client_capabilities())

local opts = {
  on_attach = on_attach,
  capabilities = capabilities,
}

local function installer()
  require('nvim-lsp-installer').on_server_ready(
    function(server)
      server:setup(opts)
    end
  )
end

function M.setup()
  installer()
end

local signs = { Error = ' ', Warn = ' ', Hint = ' ', Info = ' ' }
for type, icon in pairs(signs) do
  local hl = 'DiagnosticSign' .. type
  vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
end

-- vim.lsp.handlers['textDocument/publishDiagnostics'] = vim.lsp.with(
--   vim.lsp.diagnostic.on_publish_diagnostics, { virtual_text = false }
-- )

return M
