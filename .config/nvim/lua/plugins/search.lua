return {
	"nvim-telescope/telescope.nvim",
	version = "*",
	dependencies = {
		"nvim-lua/plenary.nvim",
	},
	options = {
		pickers = {
			buffers = {
				-- previewer = true,
				sort_mru = true,
				ignore_current_buffer = true,
				-- layout_config = {
				-- 	width = 0.9,
				-- 	height = 0.9,
				-- },
			},
		},
	},
	config = function()
		local builtin = require("telescope.builtin")
		vim.keymap.set("n", "<Leader>f", builtin.find_files, { desc = "find files" })
		vim.keymap.set("n", "<Leader>g", builtin.live_grep, { desc = "live grep" })
		vim.keymap.set("n", "<Leader>b", builtin.buffers, { desc = "find buffers" })

		-- local color = "#9a9ac2"
		-- vim.api.nvim_set_hl(0, "TelescopeNormal", { bg = "none" })
		-- vim.api.nvim_set_hl(0, "TelescopeBorder", { fg = color })
		-- vim.api.nvim_set_hl(0, "TelescopePromptBorder", { fg = color })
		-- vim.api.nvim_set_hl(0, "TelescopeResultsBorder", { fg = color })
		-- vim.api.nvim_set_hl(0, "TelescopePreviewBorder", { fg = color })
		-- vim.api.nvim_set_hl(0, "TelescopePromptNormal", { bg = "none" })
		-- vim.api.nvim_set_hl(0, "TelescopeResultsNormal", { bg = "none" })
		-- vim.api.nvim_set_hl(0, "TelescopePreviewNormal", { bg = "none" })
	end,
}
