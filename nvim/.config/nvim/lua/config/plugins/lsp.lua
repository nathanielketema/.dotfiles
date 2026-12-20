return {
	{
		"mason-org/mason.nvim",
		dependencies = {
			"mason-org/mason-lspconfig.nvim",
			"WhoIsSethDaniel/mason-tool-installer.nvim",
		},
		config = function()
			require("mason").setup()
			require("mason-lspconfig").setup({
				automatic_enable = {
					exclude = { "rumdl" },
				},
			})
			require("mason-tool-installer").setup({
				ensure_installed = {
					"biome",
					"clang-format",
					"clangd",
					"codelldb",
                    "cssls",
					"debugpy",
					"denols",
                    "elmls",
                    "elm-format",
					"fish_lsp",
					"harper_ls",
					"jq",
					"js-debug-adapter",
					"lua_ls",
					"marksman",
					"pyrefly",
					"ruff",
					"rumdl",
					"shfmt",
					"sqruff",
					"stylua",
					"superhtml",
					"svelte-language-server",
					"tex-fmt",
					"texlab",
					"textlint",
					"ts_ls",
					"ty",
					"yq",
				},
			})
		end,
	},
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			"mason-org/mason.nvim",
			"mason-org/mason-lspconfig.nvim",
		},
		config = function()
			vim.diagnostic.config({
				virtual_text = { spacing = 2 },
				signs = false,
				underline = false,
				update_in_insert = false,
				severity_sort = true,
			})

			vim.lsp.config("zls", {
				filetypes = { "zig", "zon" },
			})
			vim.lsp.enable("zls")
			vim.lsp.enable("ocamllsp")

			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						runtime = { version = "LuaJIT" },
						diagnostics = { globals = { "vim", "require", "pandoc", "PANDOC_STATE" } },
						workspace = {
							library = vim.api.nvim_get_runtime_file("", true),
						},
					},
				},
			})
			vim.lsp.config("harper_ls", {
				cmd = { "harper-ls", "--stdio" },
				filetypes = {
					"gitcommit",
					"html",
					"markdown",
					"tex",
				},
				root_markers = { ".harper-dictionary.txt", ".git" },
				settings = {
					["harper-ls"] = {
						linters = {
							SentenceCapitalization = false,
							UseTitleCase = false,
							ToDoHyphen = false,
							SpellCheck = false,
							OrthographicConsistency = false,
						},
					},
				},
			})

			vim.lsp.config("unocss", {
				filetypes = {
					"markdown",
				},
				root_markers = { "slides.md" },
			})

			vim.keymap.set("n", "<leader>vd", vim.diagnostic.open_float, { desc = "Line diagnostics" })
			vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code Actions" })
			vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Goto Definition" })
			vim.keymap.set("n", ",.", function()
				vim.cmd.vsplit()
				vim.lsp.buf.definition()
			end, { desc = "Definition in split" })
			vim.keymap.set("n", ",,", function()
				vim.cmd.split()
				vim.lsp.buf.definition()
			end, { desc = "Definition in split" })
		end,
	},
}
