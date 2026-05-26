return {
	"mfussenegger/nvim-lint",
	event = { "BufReadPost" },
	config = function()
		local lint = require("lint")

		lint.linters_by_ft = {
			javascript = { "biomejs" },
			javascriptreact = { "biomejs" },
			typescript = { "biomejs" },
			typescriptreact = { "biomejs" },
			json = { "biomejs" },
			jsonc = { "biomejs" },
			rust = { "clippy" },
			sh = { "shellcheck" },
			bash = { "shellcheck" },
			-- lua = { "luacheck" },
			yaml = { "yamllint" },
		}

		local augroup = vim.api.nvim_create_augroup("UserLint", { clear = true })

		vim.api.nvim_create_autocmd({ "BufWritePost" }, {
			group = augroup,
			callback = function()
				local ft = vim.bo.filetype
				if lint.linters_by_ft[ft] then
					lint.try_lint()
				end
			end,
		})
	end,
}
