return {
	"mason-org/mason.nvim",
	config = function()
		require("mason").setup({
			ui = {
				border = "rounded",
			},
		})

		local registry = require("mason-registry")
		local ensure_installed = {
			-- linter
			"yamllint",
			-- "luacheck",
			"shellcheck",

			-- formatter
			"stylua",
			"biome",
			"shfmt",
			"yamlfmt",
		}
		local function install_pkg(name)
			local ok, pkg = pcall(registry.get_package, name)
			if not ok then
				vim.notify("mason: unknown package: " .. name, vim.log.levels.WARN)
				return
			end
			if not pkg:is_installed() then
				pkg:install():on("closed", function()
					if pkg:is_installed() then
						vim.notify("mason: installed " .. name, vim.log.levels.INFO)
					else
						vim.notify("mason: failed to install " .. name, vim.log.levels.ERROR)
					end
				end)
			end
		end

		registry.refresh(function()
			for _, name in ipairs(ensure_installed) do
				install_pkg(name)
			end
		end)
	end,
}
