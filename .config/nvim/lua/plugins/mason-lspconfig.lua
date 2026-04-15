return {
	"mason-org/mason-lspconfig.nvim",
	config = function()
		require("mason-lspconfig").setup({
			automatic_enable = false,
			ensure_installed = {
				"lua_ls",
				"ts_ls",
				"pyright",
				"bashls",
				"yamlls",
			},
		})
	end,
}
