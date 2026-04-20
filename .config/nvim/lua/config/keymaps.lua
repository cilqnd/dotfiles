local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

-- 間違ってても閉じないように
keymap("n", "ZQ", "<Nop>", opts)
keymap("n", "ZZ", "<Nop>", opts)

-- buffer 移動
keymap("n", "[b", "<CMD>bprevious<CR>", opts)
keymap("n", "]b", "<CMD>bnext<CR>", opts)

-- quickfix 移動
keymap("n", "[Q", "<CMD>cfirst<CR>", opts)
keymap("n", "]Q", "<CMD>clast<CR>", opts)
-- locationlist 移動
keymap("n", "[L", "<CMD>lfirst<CR>", opts)
keymap("n", "]L", "<CMD>llast<CR>", opts)

-- diagnostic
keymap("n", "<Leader>dq", vim.diagnostic.setqflist, opts)
keymap("n", "<Leader>dl", vim.diagnostic.setloclist, opts)
keymap("n", "<Leader>e", function()
	vim.diagnostic.open_float({ border = "rounded", prefix = " ", source = "if_many" })
end, opts)
keymap("n", "[d", function()
	vim.diagnostic.jump({ count = -1 })
end, opts)
keymap("n", "]d", function()
	vim.diagnostic.jump({ count = 1 })
end, opts)

-- tab 移動
keymap("n", "[t", "<CMD>tabprevious<CR>", opts)
keymap("n", "]t", "<CMD>tabnext<CR>", opts)
keymap("n", "<Leader>1", "1gt", opts)
keymap("n", "<Leader>2", "2gt", opts)
keymap("n", "<Leader>3", "3gt", opts)
keymap("n", "<Leader>4", "4gt", opts)
keymap("n", "<Leader>5", "5gt", opts)
keymap("n", "<Leader>6", "6gt", opts)
keymap("n", "<Leader>7", "7gt", opts)
keymap("n", "<Leader>8", "8gt", opts)
keymap("n", "<Leader>9", "9gt", opts)
keymap("n", "<Leader>0", "0gt", opts)

keymap("n", "<Leader>dd", "<CMD>Oil<CR>", opts)

-- カレントバッファ以外閉じる
keymap("n", "<Leader>b", '<CMD>%bdelete | edit # | normal `"<CR>', opts)

-- visual mode でもリピートできるように
keymap("v", ".", ":normal.<CR>", opts)

vim.cmd([[
cnoremap <C-A> <Home>
cnoremap <C-F> <Right>
cnoremap <C-B> <Left>
]])

-- restart nvim (cquit returns exit code 1, detected by shell wrapper)
keymap("n", "<Leader>r", function()
	local modified = vim.tbl_filter(function(buf)
		return vim.bo[buf].modified
	end, vim.api.nvim_list_bufs())
	if #modified > 0 then
		local choice = vim.fn.confirm("Unsaved changes exist. Save all before restart?", "&Yes\n&No\n&Cancel")
		if choice == 1 then
			vim.cmd("wall")
		elseif choice == 3 or choice == 0 then
			return
		end
	end
	vim.cmd("cquit")
end, { desc = "Restart Neovim" })
