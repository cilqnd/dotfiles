-- ヤンクした時にハイライト
vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.hl.on_yank({ higroup = "IncSearch", timeout = 500 })
	end,
})

-- grep 後に quickfix を開く
vim.api.nvim_create_autocmd("QuickFixCmdPost", {
	pattern = "*grep*",
	command = "cwindow",
})
