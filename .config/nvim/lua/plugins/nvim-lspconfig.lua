return {
	"neovim/nvim-lspconfig",
	config = function()
		-- nvim-lintがbiomeで不具合あるためlspでbiomeをいったん使用する。
		vim.lsp.enable("biome")
		vim.lsp.enable("lua_ls")
		vim.lsp.enable("ts_ls")
		vim.lsp.enable("pyright")

		vim.lsp.config("lua_ls", {
			settings = {
				Lua = {
					runtime = {
						version = "LuaJIT",
					},
					diagnostics = {
						globals = { "vim", "hs" },
					},
					workspace = {
						library = {
							vim.env.VIMRUNTIME,
							vim.fn.stdpath("data") .. "/lazy",
							"/Applications/Hammerspoon.app/Contents/Resources/extensions",
						},
					},
				},
			},
		})

		vim.lsp.config("*", {
			capabilities = require("blink.cmp").get_lsp_capabilities(),
		})
	end,
}
