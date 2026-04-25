vim.api.nvim_create_autocmd("ColorScheme", {
	callback = function()
		local color = "#9a9ac2"

		vim.api.nvim_set_hl(0, "WinSeparator", { fg = color, bg = "NONE" })
	end,
})
