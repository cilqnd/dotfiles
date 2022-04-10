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
      R = { '<cmd>Trouble lsp_references<cr>', 'Trouble References' },
      a = { '<cmd>Telescope lsp_code_actions<CR>', 'Code Action' },
      d = { '<cmd>Telescope diagnostics<cr>', 'Diagnostics' },
      f = { '<cmd>lua vim.lsp.buf.formatting()<cr>', 'Format Document' },
      i = { '<cmd>LspInfo<cr>', 'Lsp Info' },
      n = { '<cmd>lua vim.lsp.buf.rename()<cr>', 'Rename' },
      r = { '<cmd>Telescope lsp_references<cr>', 'References' },
      s = { '<cmd>Telescope lsp_document_symbols<cr>', 'Document Symbols' },
      t = { '<cmd>TroubleToggle<cr>', 'Trouble' },
      L = { '<cmd>lua vim.lsp.codelens.refresh()<cr>', 'Refresh CodeLens' },
      l = { '<cmd>lua vim.lsp.codelens.run()<cr>', 'Run CodeLens' },
      h = { '<cmd>lua vim.diagnostic.hide()<cr>', 'Hide Diagnostics' },
    }
  }

  local keymap_g = {
    name = 'Goto',
    d = { '<cmd>lua vim.lsp.buf.definition()<cr>', 'Definition' },
    D = { '<Cmd>lua vim.lsp.buf.declaration()<cr>', 'Declaration' },
    s = { '<cmd>lua vim.lsp.buf.signature_help()<cr>', 'Signature Help' },
    I = { '<cmd>Telescope lsp_implementations<cr>', 'Goto Implementation' },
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
