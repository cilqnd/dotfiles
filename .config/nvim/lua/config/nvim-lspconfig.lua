local M = {}

local function keymappings(bufnr)
  vim.api.nvim_set_keymap('n', 'K', '<cmd>lua vim.lsp.buf.hover()<cr>', { noremap = true })

  local keymap_l = {
    l = {
      name = 'LSP',
      a = { '<cmd>lua vim.lsp.buf.code_action()<cr>', 'Code Action' },
      c = { '<cmd>lua vim.lsp.codelens.run()<cr>', 'Run CodeLens' },
      C = { '<cmd>lua vim.lsp.codelens.refresh()<cr>', 'Refresh CodeLens' },
      e = { '<cmd>lua vim.diagnostic.open_float()<cr>', 'Float Error' },
      f = { '<cmd>lua vim.lsp.buf.formatting()<cr>', 'Format Document' },
      h = { '<cmd>lua vim.diagnostic.hide()<cr>', 'Hide Diagnostics' },
      l = { '<cmd>lua vim.diagnostic.setloclist()<cr>', 'Diagnostic Locationlist' },
      r = { '<cmd>lua vim.lsp.buf.rename()<cr>', 'Rename' },
      q = { '<cmd>lua vim.diagnostic.setqflist()<cr>', 'Diagnostic QuickFix' },
      s = { '<cmd>lua vim.lsp.buf.document_symbol()<cr>', 'Document Symbol' },
      w = { '<cmd>lua vim.lsp.buf.workspace_symbol()<cr>', 'Workspace Symbol' },
    }
  }

  local keymap_g = {
    name = 'Goto',
    d = { '<cmd>lua vim.lsp.buf.definition()<cr>', 'Definition' },
    D = { '<cmd>lua vim.lsp.buf.declaration()<cr>', 'Declaration' },
    i = { '<cmd>lua vim.lsp.buf.implementation()<cr>', 'Goto Implementation' },
    s = { '<cmd>lua vim.lsp.buf.signature_help()<cr>', 'Signature Help' },
    r = { '<cmd>lua vim.lsp.buf.references()<cr>', 'References' },
    t = { '<cmd>lua vim.lsp.buf.type_definition()<cr>', 'Goto Type Definition' },
  }

  local whichkey = require('which-key')

  whichkey.register(keymap_l, { buffer = bufnr, prefix = '<leader>' })
  whichkey.register(keymap_g, { buffer = bufnr, prefix = 'g' })
end

local function updateLspSettings()
  local signs = { Error = ' ', Warn = ' ', Hint = ' ', Info = ' ' }
  -- local signs = { Error = ' ', Warn = ' ', Hint = ' ', Info = ' ' }
  for type, icon in pairs(signs) do
    local hl = 'DiagnosticSign' .. type
    vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
  end

  -- vim.lsp.handlers['textDocument/publishDiagnostics'] = vim.lsp.with(
  --   vim.lsp.diagnostic.on_publish_diagnostics, { virtual_text = false }
  -- )
end

local function installer()
  local function on_attach(client, bufnr)
    require('virtualtypes').on_attach(client)
    require('aerial').on_attach(client, bufnr)
    -- require('lsp-format').on_attach(client)

    keymappings(bufnr)
  end

  local opts = {
    on_attach = on_attach,
    capabilities = require('cmp_nvim_lsp').update_capabilities(vim.lsp.protocol.make_client_capabilities()),
  }

  require('nvim-lsp-installer').on_server_ready(
    function(server)
      server:setup(opts)
    end
  )
end

function M.setup()
  installer()
  updateLspSettings()
end

return M
