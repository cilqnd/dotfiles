return {
	"saghen/blink.cmp",
	event = { "InsertEnter", "CmdlineEnter" },
	dependencies = { "rafamadriz/friendly-snippets", "fang2hou/blink-copilot" },
	version = "*",
	opts = {
		keymap = {
			["<C-s>"] = { "show_signature", "hide_signature" },
			["<C-k>"] = { "show_documentation", "hide_documentation" },
			["<C-f>"] = { "scroll_documentation_down", "fallback" },
			["<C-b>"] = { "scroll_documentation_up", "fallback" },
			["<C-n>"] = { "show_and_insert", "select_next" },
			["<C-p>"] = { "select_prev" },
			["<CR>"] = { "accept", "fallback" },
			["<Tab>"] = {
				function(cmp)
					if cmp.is_menu_visible() then
						return cmp.select_next()
					end
				end,
				"snippet_forward",
				"fallback",
			},
			["<S-Tab>"] = {
				function(cmp)
					if cmp.is_menu_visible() then
						return cmp.select_prev()
					end
				end,
				"snippet_backward",
				"fallback",
			},
			["<C-e>"] = { "cancel", "fallback" },
		},
		appearance = {
			nerd_font_variant = "mono",
		},
		completion = {
			ghost_text = {
				enabled = true,
			},
			menu = {
				auto_show = true,
			},
			list = {
				selection = {
					preselect = true,
					auto_insert = true,
				},
				cycle = {
					from_bottom = true,
					from_top = true,
				},
			},
			documentation = {
				auto_show = false,
				auto_show_delay_ms = 250,
				treesitter_highlighting = true,
				window = {
					border = "rounded",
				},
			},
			keyword = {
				range = "full",
			},
		},
		signature = {
			enabled = true,
			window = {
				border = "rounded",
			},
			trigger = {
				show_on_insert = true,
			},
		},
		sources = {
			default = { "lsp", "path", "snippets", "buffer", "copilot" },
			providers = {
				copilot = {
					name = "copilot",
					module = "blink-copilot",
					async = true,
				},
			},
		},
		fuzzy = {
			implementation = "prefer_rust",
			prebuilt_binaries = {
				force_version = "v*",
			},
		},
	},
	config = function(_, opts)
		require("blink.cmp").setup(opts)
		-- vim.api.nvim_set_hl(0, "BlinkCmpDocBorder", { fg = "#9a9ac2" })
		-- vim.api.nvim_set_hl(0, "BlinkCmpSignatureHelpBorder", { fg = "#9a9ac2" })
		-- vim.api.nvim_set_hl(0, "BlinkCmpLabelMatch", { fg = "#88c0d0", bold = true })
	end,
	opts_extend = { "sources.default" },
}
