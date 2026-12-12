return {
	{
		"williamboman/mason.nvim",
		config = function()
			require("mason").setup()
		end,
	},

	{
		"williamboman/mason-lspconfig.nvim",
		config = function()
			require("mason-lspconfig").setup({
				ensure_installed = { "lua_ls", "clangd", "ts_ls", "jdtls" },
			})
		end,
	},

	{
		"neovim/nvim-lspconfig",
		config = function()
			local capabilities = require("cmp_nvim_lsp").default_capabilities()
			vim.lsp.config("lua_ls", {
				capabilities = capabilities,
				settings = {
					Lua = {
						diagnostics = { globals = { "vim" } },
					},
				},
			})
			--vim.lsp.enable("lua_ls")
			vim.lsp.config("clangd", {
				capabilities = capabilities,
				filetypes = {"c", "h"}
			})

			vim.lsp.config("jdtls", {
				capabilities = capabilities,
				cmd = function(dispatchers, config)
					local name = vim.fs.basename(config.root_dir or vim.fn.getcwd())
					local dir = vim.fn.stdpath("cache") .. "/jdtls/" .. name
					return vim.lsp.rpc.start({
						"jdtls",
						"--java-executable=/usr/lib/jvm/java-25-openjdk/bin/java",
						"-configuration",
						dir .. "/config",
						"-data",
						dir .. "/workspace",
					}, dispatchers)
				end,
			})
			--vim.lsp.enable("clangd")
			vim.lsp.config("ts_ls", {
				capabilities = capabilities,
			})

			vim.lsp.config("html", {
				capabilities = capabilities,
			})
			vim.lsp.config("cssls", {
				capabilities = capabilities,
			})

			vim.lsp.config("css_variables", {
				capabilities = capabilities,
				cmd = { "css_variables" },
				filetypes = { "css", "html" },
			})

			vim.lsp.config("jedi_language_server", {
				capabilities = capabilities,
			})

			vim.lsp.config("ruff", {
				capabilities = capabilities,
				on_attach = function(client)
					client.server_capabilities.hoverProvider = false -- jedi handles it
				end,
			})

			vim.lsp.enable({
				"lua_ls",
				"clangd",
				"jdtls",
				"ts_ls",
				"cssls",
				"css_variables",
				"html",
				"jedi_language_server",
				"ruff",
			})

			--ENABLING KEYMAPS FOR LSP ACTIONS.
			vim.keymap.set("n", "<leader>h", vim.lsp.buf.hover, {})
			vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})
			vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, {})
		end,
	},
}
