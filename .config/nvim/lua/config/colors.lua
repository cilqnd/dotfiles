vim.api.nvim_create_autocmd("ColorScheme", {
	callback = function()
		local color = "#9a9ac2"

		-- vim.api.nvim_set_hl(0, "GitSignsAddPreview", { link = "GitGutterAdd" })
		-- vim.api.nvim_set_hl(0, "GitSignsDeletePreview", { link = "GitGutterDelete" })
		--
		-- vim.api.nvim_set_hl(0, "BlinkCmpDocBorder", { fg = color })
		-- vim.api.nvim_set_hl(0, "BlinkCmpSignatureHelpBorder", { fg = color })
		-- vim.api.nvim_set_hl(0, "BlinkCmpLabelMatch", { fg = "#88c0d0", bold = true })
		--
		-- vim.api.nvim_set_hl(0, "TelescopeNormal", { bg = "none" })
		-- vim.api.nvim_set_hl(0, "TelescopeBorder", { fg = color })
		-- vim.api.nvim_set_hl(0, "TelescopePromptBorder", { fg = color })
		-- vim.api.nvim_set_hl(0, "TelescopeResultsBorder", { fg = color })
		-- vim.api.nvim_set_hl(0, "TelescopePreviewBorder", { fg = color })
		-- vim.api.nvim_set_hl(0, "TelescopePromptNormal", { bg = "none" })
		-- vim.api.nvim_set_hl(0, "TelescopeResultsNormal", { bg = "none" })
		-- vim.api.nvim_set_hl(0, "TelescopePreviewNormal", { bg = "none" })

		-- vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })
		-- vim.api.nvim_set_hl(0, "NormalFloat", { bg = "NONE" })
		-- vim.api.nvim_set_hl(0, "FloatBorder", { fg = "#9a9ac2", bg = "NONE" })
		vim.api.nvim_set_hl(0, "WinSeparator", { fg = color, bg = "NONE" })
	end,
})
