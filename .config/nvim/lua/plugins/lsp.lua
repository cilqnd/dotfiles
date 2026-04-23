return {
	"mason-org/mason.nvim",
	event = { "BufReadPre", "BufNewFile" },
	cmd = { "Mason", "MasonInstall", "MasonUpdate", "MasonUpdateAll", "LspInstall", "LspUninstall" },
	dependencies = {
		"mason-org/mason-lspconfig.nvim",
		"RubixDev/mason-update-all",
		"neovim/nvim-lspconfig",
	},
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

		require("mason-lspconfig").setup({
			automatic_enable = false,
			ensure_installed = {
				"bashls",
				"copilot",
				"lua_ls",
				"pyright",
				"ts_ls",
				"yamlls",
			},
		})

		require("mason-update-all").setup({
			show_no_updates_notification = true,
		})

		vim.lsp.config("lua_ls", {
			settings = {
				Lua = {
					runtime = {
						version = "LuaJIT",
					},
					diagnostics = {
						globals = { "vim", "hs" },
					},
					workspace = {
						library = {
							vim.env.VIMRUNTIME,
							vim.fn.stdpath("data") .. "/lazy",
						},
					},
				},
			},
		})

		vim.lsp.config("*", {
			capabilities = require("blink.cmp").get_lsp_capabilities(),
		})

		vim.lsp.enable("bashls")
		vim.lsp.enable("copilot")
		vim.lsp.enable("lua_ls")
		vim.lsp.enable("pyright")
		vim.lsp.enable("ts_ls")
		vim.lsp.enable("yamlls")

		-- diagnostic 設定
		vim.diagnostic.config({
			virtual_text = true,
			underline = true,
			signs = false,
			severity_sort = true,
			update_in_insert = false,
			float = {
				border = "rounded",
				spacing = 2,
				source = "if_many",
				focusable = true,
				header = "",
				prefix = "",
			},
		})

		local group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true })

		vim.api.nvim_create_autocmd("LspAttach", {
			group = group,
			callback = function(args)
				local opts = { noremap = true, silent = true, buffer = args.buf }
				local keymap = vim.keymap.set

				-- local client = vim.lsp.get_client_by_id(args.data.client_id)
				-- if client and client.name == "copilot" then
				-- 	vim.lsp.inline_completion.enable(true, { bufnr = args.buf })
				-- 	keymap("i", "<C-l>", function()
				-- 		vim.lsp.inline_completion.get()
				-- 	end, { silent = true, buffer = args.buf })

				-- 	-- <c-f>/<c-b>で補完候補を選択
				-- 	vim.keymap.set("i", "<c-f>", function()
				-- 		vim.lsp.inline_completion.select()
				-- 	end, { silent = true, buffer = args.buf })
				-- 	vim.keymap.set("i", "<c-b>", function()
				-- 		vim.lsp.inline_completion.select({ count = -1 * vim.v.count1 })
				-- 	end, { silent = true, buffer = args.buf })
				-- 	return
				-- end

				keymap("n", "gd", vim.lsp.buf.definition, opts)

				keymap("n", "K", function()
					vim.lsp.buf.hover({ border = "rounded" })
				end, opts)

				keymap("n", "gi", vim.lsp.buf.implementation, opts)
				keymap("n", "gr", vim.lsp.buf.references, opts)

				keymap("n", "<leader>a", vim.lsp.buf.code_action, opts)
				keymap("n", "<leader>rn", vim.lsp.buf.rename, opts)

				keymap("n", "<C-k>", vim.lsp.buf.signature_help, opts)
				keymap("i", "<C-k>", vim.lsp.buf.signature_help, opts)
			end,
		})
	end,
}

-- フィボナッチ数列を生成する関数を用意してください。
