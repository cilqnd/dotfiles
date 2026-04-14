-- ヤンクした時にハイライト
vim.cmd [[
  augroup highlight_yank
    autocmd!
    au TextYankPost * silent! lua vim.highlight.on_yank{higroup='IncSearch', timeout=500}
  augroup END

  augroup quickfix
    autocmd!
    autocmd QuickFixCmdPost *grep* cwindow
  augroup END
]]

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local opts = { noremap = true, silent = true, buffer = args.buf }
    local keymap = vim.keymap.set

    -- keymap('n', '<Leader>f', function() vim.lsp.buf.format({ async = true }) end, opts)
    keymap('n', 'gd', vim.lsp.buf.definition, opts)

    keymap('n', 'K', function()
      vim.lsp.buf.hover({ border = "rounded" })
    end, opts)

    keymap('n', 'gi', vim.lsp.buf.implementation, opts)
    keymap('n', 'gr', vim.lsp.buf.references, opts)

    keymap('n', '<leader>a', vim.lsp.buf.code_action, opts)
    keymap('n', '<leader>rn', vim.lsp.buf.rename, opts)

    keymap('n', '<C-k>', vim.lsp.buf.signature_help, opts)
    keymap('i', '<C-k>', vim.lsp.buf.signature_help, opts)
  end,
})
