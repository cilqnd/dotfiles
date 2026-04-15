local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable",
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
	spec = {
		{ import = "plugins.blink" },
		{ import = "plugins.conform" },
		{ import = "plugins.gitsigns" },
		{ import = "plugins.mason" },
		{ import = "plugins.mason-lspconfig" },
		{ import = "plugins.mason-update-all" },
		{ import = "plugins.nord" },
		-- { import = "plugins.nvim-lint" },
		{ import = "plugins.nvim-lspconfig" },
		{ import = "plugins.nvim-treesitter" },
		{ import = "plugins.oil" },
		{ import = "plugins.qf_helper" },
		{ import = "plugins.telescope" },
		{ import = "plugins.tmux" },
	},
	change_detection = {
		enabled = false,
		notify = false,
	},
	ui = {
		border = "rounded",
	},
})
