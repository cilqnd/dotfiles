local M = {}

local function keymappings(bufnr)
  vim.api.nvim_buf_set_keymap(bufnr, 'n', 'K', '<CMD>lua vim.lsp.buf.hover()<CR>', { noremap = true, silent = true })

  local keymap_l = {
    l = {
      name = 'LSP',
      a = { '<CMD>lua vim.lsp.buf.code_action()<CR>', 'Code Action' },
      c = { '<CMD>lua vim.lsp.codelens.run()<CR>', 'Run CodeLens' },
      C = { '<CMD>lua vim.lsp.codelens.refresh()<CR>', 'Refresh CodeLens' },
      e = { '<CMD>lua vim.diagnostic.open_float()<CR>', 'Float Error' },
      f = { '<CMD>lua vim.lsp.buf.formatting()<CR>', 'Format Document' },
      h = { '<CMD>lua vim.diagnostic.hide()<CR>', 'Hide Diagnostics' },
      l = { '<CMD>lua vim.diagnostic.setloclist()<CR>', 'Diagnostic Locationlist' },
      r = { '<CMD>lua vim.lsp.buf.rename()<CR>', 'Rename' },
      q = { '<CMD>lua vim.diagnostic.setqflist()<CR>', 'Diagnostic QuickFix' },
      s = { '<CMD>lua vim.lsp.buf.document_symbol()<CR>', 'Document Symbol' },
      w = { '<CMD>lua vim.lsp.buf.workspace_symbol()<CR>', 'Workspace Symbol' },
    }
  }

  local keymap_g = {
    name = 'Goto',
    d = { '<CMD>lua vim.lsp.buf.definition()<CR>', 'Definition' },
    D = { '<CMD>lua vim.lsp.buf.declaration()<CR>', 'Declaration' },
    i = { '<CMD>lua vim.lsp.buf.implementation()<CR>', 'Goto Implementation' },
    s = { '<CMD>lua vim.lsp.buf.signature_help()<CR>', 'Signature Help' },
    r = { '<CMD>lua vim.lsp.buf.references()<CR>', 'References' },
    t = { '<CMD>lua vim.lsp.buf.type_definition()<CR>', 'Goto Type Definition' },
  }

  local whichkey = require('which-key')

  whichkey.register(keymap_l, { noremap = true, buffer = bufnr, prefix = '<leader>', silent = true })
  whichkey.register(keymap_g, { noremap = true, buffer = bufnr, prefix = 'g', silent = true })
end

local function updateLspSettings()
  local signs = { Error = ' ', Warn = ' ', Hint = ' ', Info = ' ' }
  -- local signs = { Error = ' ', Warn = ' ', Hint = ' ', Info = ' ' }
  for type, icon in pairs(signs) do
    local hl = 'DiagnosticSign' .. type
    vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
  end

  vim.lsp.handlers['textDocument/publishDiagnostics'] = vim.lsp.with(
    vim.lsp.diagnostic.on_publish_diagnostics, { virtual_text = false }
  )
end

local function installer()
  local function on_attach(client, bufnr)
    require('aerial').on_attach(client, bufnr)
    -- require('virtualtypes').on_attach(client)
    -- require('lsp-format').on_attach(client)

    keymappings(bufnr)

    -- client.resolved_capabilities.document_formatting = false
    -- client.resolved_capabilities.document_range_formatting = false
    --
    -- if client.resolved_capabilities.document_formatting then
    --   vim.cmd([[
    --     augroup LspFormatting
    --       autocmd! * <buffer>
    --       autocmd BufWritePre <buffer> lua vim.lsp.buf.formatting_sync()
    --     augroup END
    --   ]])
    -- end

    if client.name == 'tsserver' then
      local ts_utils = require('nvim-lsp-ts-utils')

      ts_utils.setup({
        enable_import_on_completion = true,
        -- eslint_bin = 'eslint_d',
        -- eslint_enable_diagnostics = true,
        -- eslint_enable_disable_comments = true,
      })

      ts_utils.setup_client(client)
    end
  end

  local opts = {
    on_attach = on_attach,
    capabilities = require('cmp_nvim_lsp').update_capabilities(vim.lsp.protocol.make_client_capabilities()),
  }

  require('nvim-lsp-installer').on_server_ready(
    function(server)
      if server.name == 'jsonls' then
        opts.settings = {
          json = {
            schemas = require('schemastore').json.schemas({
              select = {
                'package.json',
                'tsconfig.json',
                '.eslintrc',
              }
            }),
          },
        }
      end

      server:setup(opts)
    end
  )
end

function M.setup()
  installer()
  updateLspSettings()
end

return M
