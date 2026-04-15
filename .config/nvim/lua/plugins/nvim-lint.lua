return {
	"mfussenegger/nvim-lint",
	event = { "BufReadPost", "BufNewFile" },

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
			-- lua = { "luacheck" },
			yaml = { "yamllint" },
		}

		lint.linters.biomejs.parser = function(output)
			local diagnostics = {}
			local fetch_message = false
			local lnum, col, code, message

			for _, line in ipairs(vim.fn.split(output, "\n")) do
				if fetch_message then
					_, _, message = string.find(line, "%s[×✖⚠]%s*(.+)")
					if message then
						table.insert(diagnostics, {
							source = "biomejs",
							lnum = tonumber(lnum) - 1,
							col = tonumber(col),
							message = message,
							code = code,
						})
						fetch_message = false
					end
				else
					_, _, lnum, col, code = string.find(line, "[^:]+:(%d+):(%d+)%s([%a%/]+)")
					if lnum then
						fetch_message = true
					end
				end
			end

			return diagnostics
		end

		local augroup = vim.api.nvim_create_augroup("nvim-lint", { clear = true })

		vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
			group = augroup,
			callback = function()
				lint.try_lint()
			end,
		})
	end,
}
