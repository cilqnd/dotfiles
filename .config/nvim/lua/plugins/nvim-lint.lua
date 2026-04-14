return {
	"mfussenegger/nvim-lint",
	event = { "BufReadPost", "BufNewFile" },

	config = function()
		local lint = require("lint")

		lint.linters_by_ft = {
			javascript = { "biomejs" },
			typescript = { "biomejs" },
			json = { "biomejs" },
			sh = { "shellcheck" },
			-- lua = { "luacheck" },
		}

		-- 実行タイミング
		local augroup = vim.api.nvim_create_augroup("nvim-lint", { clear = true })

		vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
			group = augroup,
			callback = function()
				lint.try_lint()
			end,
		})
	end,
}
