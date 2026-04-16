return {
	"lewis6991/gitsigns.nvim",
	dependencies = { "shaunsingh/nord.nvim" },
	config = function()
		local gitsigns = require("gitsigns")

		gitsigns.setup({
			linehl = false,
			numhl = true,
			signcolumn = true,
			word_diff = false,

			on_attach = function(bufnr)
				local bufopts = { buffer = bufnr, expr = true }
				vim.keymap.set("n", "[g", function()
					if vim.wo.diff then
						return "[g"
					end
					vim.schedule(function()
						gitsigns.nav_hunk("prev")
					end)
					return "<Ignore>"
				end, bufopts)
				vim.keymap.set("n", "]g", function()
					if vim.wo.diff then
						return "]g"
					end
					vim.schedule(function()
						gitsigns.nav_hunk("next")
					end)
					return "<Ignore>"
				end, bufopts)

				vim.api.nvim_set_hl(0, "GitSignsAddPreview", { link = "GitGutterAdd" })
				vim.api.nvim_set_hl(0, "GitSignsDeletePreview", { link = "GitGutterDelete" })
			end,
			preview_config = {
				border = "rounded",
			},
		})
	end,
}
