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

-- netrw
-- keymap('n', '<Leader>ee', '<CMD>Explore<CR>', opts)
-- keymap('n', '<Leader>ev', '<CMD>Vexplore<CR>', opts)
-- keymap('n', '<Leader>es', '<CMD>Sexplore<CR>', opts)
-- keymap('n', '<Leader>el', '<CMD>Lexplore<CR>', opts)
-- keymap('n', '<Leader>et', '<CMD>Texplore<CR>', opts)

-- カレントバッファ以外閉じる
keymap('n', '<Leader>b', '<CMD>%bdelete | edit # | normal `"<CR>', opts)

-- visual mode でもリピートできるように
keymap('v', '.', ':normal.<CR>', opts)
