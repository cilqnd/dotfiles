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
		{ import = "plugins.completion" },
		{ import = "plugins.file-manager" },
		{ import = "plugins.format" },
		{ import = "plugins.git" },
		{ import = "plugins.lint" },
		{ import = "plugins.lsp" },
		{ import = "plugins.quickfix" },
		{ import = "plugins.search" },
		{ import = "plugins.tmux" },
		{ import = "plugins.treesitter" },
		-- NOTE: highlightを適用するため、最後でimport
		{ import = "plugins.theme" },
	},
	change_detection = {
		enabled = false,
		notify = false,
	},
	ui = {
		border = "rounded",
	},
})
