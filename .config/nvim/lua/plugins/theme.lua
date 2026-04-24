return {
	"catppuccin/nvim",
	name = "catppuccin",
	priority = 1000,
	options = {
		auto_integrations = true,
		flavour = "mocha",
	},
	config = function()
		vim.cmd.colorscheme("catppuccin-nvim")
	end,
}
