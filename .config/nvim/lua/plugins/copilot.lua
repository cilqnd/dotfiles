return {
	"github/copilot.lua",
	event = "InsertEnter",
	opts = {
		suggestion = {
			enabled = true,
			auto_trigger = true,
			keymap = {
				accept = "<C-l>",
				accept_word = false,
				accept_line = false,
				next = "<C-]>",
				prev = "<C-[>",
				dismiss = "<C-/>",
			},
		},
		panel = { enabled = true },
	},
	config = function(_, opts)
		require("copilot").setup(opts)
	end,
}
