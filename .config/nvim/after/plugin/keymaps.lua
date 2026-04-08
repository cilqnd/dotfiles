local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

-- 間違ってても閉じないように
keymap('n', 'ZQ', '<Nop>', opts)
keymap('n', 'ZZ', '<Nop>', opts)

-- buffer 移動
keymap('n', '[b', '<CMD>bprevious<CR>', opts)
keymap('n', ']b', '<CMD>bnext<CR>', opts)

-- quickfix 移動
keymap('n', '[Q', '<CMD>cfirst<CR>', opts)
keymap('n', ']Q', '<CMD>clast<CR>', opts)
-- locationlist 移動
keymap('n', '[L', '<CMD>lfirst<CR>', opts)
keymap('n', ']L', '<CMD>llast<CR>', opts)

-- diagnostic
keymap('n', '<Leader>dq', vim.diagnostic.setqflist, opts)
keymap('n', '<Leader>dl', vim.diagnostic.setloclist, opts)
keymap('n', '<Leader>e', function() vim.diagnostic.open_float({ border = 'rounded', prefix = ' ', source = 'always' }) end, opts)
keymap('n', '[d', vim.diagnostic.goto_prev, opts)
keymap('n', ']d', vim.diagnostic.goto_next, opts)
-- lsp
keymap('n', '<Leader>f', function() vim.lsp.buf.format({ async = true }) end, opts)
--     require('mason-lspconfig').setup_handlers({
--       function(server)
--         local opts = {
--           offset_encoding = "utf-8",
--           on_attach = function(_, bufnr)
--             local keymap = vim.keymap.set
--             local bufopts = { noremap = true, silent = true, buffer = bufnr }
-- 
--             keymap('n', 'gd', vim.lsp.buf.definition, bufopts)
--             keymap('n', 'K', function() vim.lsp.buf.hover({ wrap = false }) end, bufopts)
--             keymap('n', 'gi', vim.lsp.buf.implementation, bufopts)
--             keymap('n', 'gr', vim.lsp.buf.references, bufopts)
--             keymap('n', '<Leader>a', vim.lsp.buf.code_action, bufopts)
--             keymap('n', '<Leader>rn', vim.lsp.buf.rename, bufopts)
--             keymap('n', '<C-k>', vim.lsp.buf.signature_help, bufopts)
--             keymap('i', '<C-k>', vim.lsp.buf.signature_help, bufopts)
--           end
--         }
-- 
--         require('lspconfig')[server].setup(opts)
--       end
--     })

-- tab 移動
keymap('n', '[t', '<CMD>tabprevious<CR>', opts)
keymap('n', ']t', '<CMD>tabnext<CR>', opts)
keymap('n', '<Leader>1', '1gt', opts)
keymap('n', '<Leader>2', '2gt', opts)
keymap('n', '<Leader>3', '3gt', opts)
keymap('n', '<Leader>4', '4gt', opts)
keymap('n', '<Leader>5', '5gt', opts)
keymap('n', '<Leader>6', '6gt', opts)
keymap('n', '<Leader>7', '7gt', opts)
keymap('n', '<Leader>8', '8gt', opts)
keymap('n', '<Leader>9', '9gt', opts)
keymap('n', '<Leader>0', '0gt', opts)

keymap('n', '<Leader>dd', '<CMD>Oil --float<CR>', opts)

-- カレントバッファ以外閉じる
keymap('n', '<Leader>b', '<CMD>%bdelete | edit # | normal `"<CR>', opts)

-- visual mode でもリピートできるように
keymap('v', '.', ':normal.<CR>', opts)

vim.cmd[[
cnoremap <C-A> <Home>
cnoremap <C-F> <Right>
cnoremap <C-B> <Left>
" cnoremap <C-N> <Down>
" cnoremap <C-P> <Up>
" cnoremap <Esc>b <S-Left>
" cnoremap <Esc>f <S-Right>
]]
-- command line mode で emacs like keybinding
-- 何故か適用されなかった。
-- keymap('c', '<C-A>', '<Home>', opts)
-- keymap('c', '<C-B>', '<Left>', opts)
-- keymap('c', '<C-F>', '<Right>', opts)
-- keymap('c', '<C-E>', '<End>', opts)
-- keymap('c', '<C-N>', '<Down>', opts)
-- keymap('c', '<C-P>', '<Up>', opts)
-- keymap('c', '<Esc><C-B>', '<S-Left>', opts)
-- keymap('c', '<Esc><C-F>', '<S-Right>', opts)
