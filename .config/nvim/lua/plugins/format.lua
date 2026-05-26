return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	opts = {
		format_on_save = {
			timeout_ms = 500,
			lsp_format = "fallback",
		},

		formatters_by_ft = {
			lua = { "stylua" },
			javascript = { "biome" },
			typescript = { "biome" },
			json = { "biome" },
			rust = { "rustfmt" },
			sh = { "shfmt" },
			yaml = { "yamlfmt" },
		},
	},
}
