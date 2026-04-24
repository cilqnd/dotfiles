vim.api.nvim_create_autocmd("ColorScheme", {
	callback = function()
		-- vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })
		-- vim.api.nvim_set_hl(0, "NormalFloat", { bg = "NONE" })
		-- vim.api.nvim_set_hl(0, "FloatBorder", { fg = "#9a9ac2", bg = "NONE" })
		vim.api.nvim_set_hl(0, "WinSeparator", { fg = "#9a9ac2", bg = "NONE" })
	end,
})
