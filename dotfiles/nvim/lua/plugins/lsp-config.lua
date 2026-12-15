return {
	{
		"mason-org/mason.nvim",
		config = function()
			require("mason").setup()
		end,
	},

	{
		"mason-org/mason-lspconfig.nvim",
		opts = {
			ensure_installed = {
				"lua_ls",
				"bashls",
				"hyprls",
				"pyright",
				"cssls",
				"cmake",
				"clangd",
				"codelldb",
				"clang_format",
			},
		},
	},

	{
		"neovim/nvim-lspconfig",

        depencencies = {
            { "folke/neodev.nvim", opts = {} },
        },
		config = function()
			local capabilities = require("cmp_nvim_lsp").default_capabilities()
			vim.diagnostic.config({
				virtual_text = true, -- show message inline
				signs = true, -- show symbols in the gutter
				underline = true, -- underline problematic code
				update_in_insert = false,
				severity_sort = true,
			})

			-- Define servers (NO lspconfig)
			vim.lsp.config("lua_ls", {
				capabilities = capabilities,
				settings = {
					Lua = {
						diagnostics = {
							globals = { "vim" },
						},
					},
				},
			})

			vim.lsp.config("bashls", {
				capabilities = capabilities,
			})

			vim.lsp.config("hyprls", {
				capabilities = capabilities,
			})

			vim.lsp.config("pyright", {
				capabilities = capabilities,
			})

			vim.lsp.config("cssls", {
				capabilities = capabilities,
			})

			vim.lsp.config("cmake", {
				capabilities = capabilities,
			})
			vim.lsp.config("clangd", {
				cmd = { "clangd", "--query-driver=/usr/bin/clang++,/usr/bin/g++" },
				capabilities = capabilities,
			})

			-- Enable servers
			vim.lsp.enable({
				"lua_ls",
				"bashls",
				"hyprls",
				"pyright",
				"cssls",
				"cmake",
			})

            vim.api.nvim_create_autocmd("LspAttach", {
                callback = function(args)
                local opts = { buffer = args.buf }
                vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts) -- smart rename
                vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
                vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
                vim.keymap.set("n", "<leader>ki", vim.lsp.buf.hover, opts)
                vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
            end,
        })
		end,
	},
}
