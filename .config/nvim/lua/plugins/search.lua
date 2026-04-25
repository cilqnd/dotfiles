return {
	"nvim-telescope/telescope.nvim",
	version = "*",
	dependencies = {
		"nvim-lua/plenary.nvim",
	},
	keys = {
		{
			"<Leader>f",
			function()
				require("telescope.builtin").find_files()
			end,
			desc = "find files",
		},
		{
			"<Leader>g",
			function()
				require("telescope.builtin").live_grep()
			end,
			desc = "live grep",
		},
		{
			"<Leader>b",
			function()
				require("telescope.builtin").buffers()
			end,
			desc = "find buffers",
		},
	},
	opts = {
		pickers = {
			buffers = {
				sort_mru = true,
				ignore_current_buffer = true,
				-- layout_config = {
				-- 	width = 0.9,
				-- 	height = 0.9,
				-- },
			},
		},
	},
}
