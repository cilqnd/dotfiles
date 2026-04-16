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
			sh = { "shellcheck" },
			bash = { "shellcheck" },
			-- lua = { "luacheck" },
			yaml = { "yamllint" },
		}

		local augroup = vim.api.nvim_create_augroup("nvim-lint", { clear = true })

		vim.api.nvim_create_autocmd({ "BufReadPost", "InsertLeave" }, {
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
