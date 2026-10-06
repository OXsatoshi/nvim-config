-- ============================================================
-- lsp.lua — TypeScript, React, Tailwind, Drizzle, Next.js
-- ============================================================

return {
	-- ── 1. Mason: install LSPs, formatters, linters ──────────────
	{
		"mason-org/mason.nvim",
		opts = function(_, opts)
			vim.list_extend(opts.ensure_installed, {
				-- Web dev (primary stack)
				"typescript-language-server", -- TS/JS/React/Next.js
				"tailwindcss-language-server", -- Tailwind CSS
				"css-lsp", -- CSS + CSS Modules
				"cssmodules-language-server", -- module.css class name completions
				"html-lsp", -- HTML
				"json-lsp", -- JSON (tsconfig, package.json, etc.)
				"eslint-lsp", -- ESLint
				"prettier", -- formatting
				-- Drizzle / DB
				"sqls", -- SQL completions
				-- Keep existing (remove clangd stuff if you don't use C/C++)
				"clangd",
				"clang-format",
			})
		end,
	},

	-- ── 2. Mason-LSPConfig bridge ─────────────────────────────────
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig" },
		opts = {
			-- `automatic_installation` was removed in mason-lspconfig 2.0 (no
			-- longer compatible with the vim.lsp.config native mechanism).
			-- `automatic_enable` replaces it and defaults to `true`, so nothing
			-- extra is needed — servers below still get installed via
			-- `ensure_installed` and auto-enabled once installed.
			ensure_installed = {
				"ts_ls", -- TypeScript/JavaScript/React/Next.js
				"tailwindcss", -- Tailwind CSS
				"cssls", -- CSS / CSS Modules
				"cssmodules_ls", -- module.css class completions
				"html", -- HTML
				"jsonls", -- JSON
				"eslint", -- ESLint (LSP mode)
			},
		},
	},

	-- ── 3. nvim-lspconfig ─────────────────────────────────────────
	{
		"neovim/nvim-lspconfig",
		opts = {
			inlay_hints = { enabled = true },
			servers = {

				-- TypeScript / JavaScript / React / Next.js
				ts_ls = {
					settings = {
						typescript = {
							inlayHints = {
								includeInlayParameterNameHints = "all",
								includeInlayFunctionParameterTypeHints = true,
								includeInlayVariableTypeHints = true,
								includeInlayPropertyDeclarationTypeHints = true,
								includeInlayFunctionLikeReturnTypeHints = true,
							},
						},
						javascript = {
							inlayHints = {
								includeInlayParameterNameHints = "all",
								includeInlayFunctionParameterTypeHints = true,
							},
						},
					},
				},

				-- Tailwind CSS — works in tsx, jsx, html, css
				tailwindcss = {
					filetypes = {
						"html",
						"css",
						"scss",
						"javascript",
						"javascriptreact",
						"typescript",
						"typescriptreact",
					},
					-- IMPORTANT: use the native `root_markers` list, not the old
					-- `root_dir = lspconfig.util.root_pattern(...)` function form.
					-- The two don't compose reliably under Neovim's native
					-- vim.lsp.config/vim.lsp.enable framework — mixing an async
					-- `root_dir` function with the server's own
					-- `workspace_required = true` default is what was causing
					-- tailwindcss to silently never start (no error, no client,
					-- nothing). `root_markers` is the modern, synchronous,
					-- known-working equivalent — it's also what LazyVim's own
					-- `html`/`emmet` server configs use.
					root_markers = {
						"tailwind.config.js",
						"tailwind.config.cjs",
						"tailwind.config.mjs",
						"tailwind.config.ts",
						"postcss.config.js",
						"postcss.config.cjs",
						"postcss.config.mjs",
						"postcss.config.ts",
						"package.json",
						"node_modules",
						".git",
					},
					settings = {
						tailwindCSS = {
							-- Support cn(), clsx(), cva(), tv() patterns common in web dev
							classFunctions = { "cva", "clsx", "cn", "cx", "tv" },
							experimental = {
								classRegex = {
									{ "cn\\(([^)]*)\\)", "[\"'`]([^\"'`]*).*?[\"'`]" },
									{ "clsx\\(([^)]*)\\)", "[\"'`]([^\"'`]*).*?[\"'`]" },
									{ "cva\\(([^)]*)\\)", "[\"'`]([^\"'`]*).*?[\"'`]" },
									{ "tv\\(([^)]*)\\)", "[\"'`]([^\"'`]*).*?[\"'`]" },
								},
							},
							validate = true,
						},
					},
				},

				-- CSS + CSS Modules
				cssls = {
					settings = {
						css = {
							validate = true,
							lint = { unknownAtRules = "ignore" }, -- ignore @tailwind, @apply, etc.
						},
						scss = { validate = true },
					},
				},

				-- module.css class name completion
				cssmodules_ls = {},

				-- JSON (validates tsconfig.json, package.json schemas)
				jsonls = {
					settings = {
						json = {
							schemas = require("schemastore").json.schemas(),
							validate = { enable = true },
						},
					},
				},

				-- ESLint: no custom on_attach needed. The `linting.eslint` extra
				-- (imported in config/lazy.lua) already registers eslint as a
				-- secondary LazyVim formatter and handles fix-on-save through
				-- the normal format pipeline — `:EslintFixAll` isn't a real
				-- command in modern eslint-lsp, calling it just errors.
				eslint = {},
			},
		},
	},

	-- ── 4. SchemaStore for JSON (tsconfig, package.json autocomplete) ──
	{
		"b0o/schemastore.nvim",
		lazy = true,
	},

	-- ── 5. Formatting with Conform ───────────────────────────────
	{
		"stevearc/conform.nvim",
		opts = {
			formatters_by_ft = {
				javascript = { "prettier" },
				javascriptreact = { "prettier" },
				typescript = { "prettier" },
				typescriptreact = { "prettier" },
				css = { "prettier" },
				html = { "prettier" },
				json = { "prettier" },
				yaml = { "prettier" },
				markdown = { "prettier" },
				graphql = { "prettier" },
				lua = { "stylua" },
				sql = { "sqlfmt" },
			},
		},
	},

	-- ── 6. DAP (Debug Adapter Protocol) ──────────────────────────
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			"rcarriga/nvim-dap-ui",
			"mason-org/mason.nvim",
			"jay-babu/mason-nvim-dap.nvim",
			"nvim-neotest/nvim-nio",
			-- JS/TS debugger
			{
				"microsoft/vscode-js-debug",
				build = "npm install --legacy-peer-deps && npx gulp vsDebugServerBundle && mv dist out",
			},
			"mxsdev/nvim-dap-vscode-js",
		},
		config = function()
			require("mason-nvim-dap").setup({
				ensure_installed = { "js", "node2" },
				automatic_setup = true,
			})

			-- JS/TS debugging via vscode-js-debug
			require("dap-vscode-js").setup({
				debugger_path = vim.fn.stdpath("data") .. "/lazy/vscode-js-debug",
				adapters = { "pwa-node", "pwa-chrome", "pwa-msedge", "node-terminal", "pwa-extensionHost" },
			})
			for _, language in ipairs({ "typescript", "javascript", "typescriptreact", "javascriptreact" }) do
				require("dap").configurations[language] = {
					{
						type = "pwa-node",
						request = "launch",
						name = "Launch file",
						program = "${file}",
						cwd = "${workspaceFolder}",
					},
					{
						type = "pwa-node",
						request = "attach",
						name = "Attach to process",
						processId = require("dap.utils").pick_process,
						cwd = "${workspaceFolder}",
					},
					{
						type = "pwa-chrome",
						request = "launch",
						name = "Launch Chrome (localhost:3000)",
						url = "http://localhost:3000",
						webRoot = "${workspaceFolder}",
					},
				}
			end

			require("dapui").setup()
			local dap, dapui = require("dap"), require("dapui")
			dap.listeners.after.event_initialized["dapui_config"] = function()
				dapui.open()
			end
			dap.listeners.before.event_terminated["dapui_config"] = function()
				dapui.close()
			end
			dap.listeners.before.event_exited["dapui_config"] = function()
				dapui.close()
			end

			-- DAP keymaps
			local map = vim.keymap.set
			map("n", "<F5>", function()
				require("dap").continue()
			end, { desc = "Debug: Continue" })
			map("n", "<F10>", function()
				require("dap").step_over()
			end, { desc = "Debug: Step Over" })
			map("n", "<F11>", function()
				require("dap").step_into()
			end, { desc = "Debug: Step Into" })
			map("n", "<F12>", function()
				require("dap").step_out()
			end, { desc = "Debug: Step Out" })
			map("n", "<Leader>b", function()
				require("dap").toggle_breakpoint()
			end, { desc = "Debug: Toggle Breakpoint" })
			map("n", "<Leader>B", function()
				require("dap").set_breakpoint(vim.fn.input("Condition: "))
			end, { desc = "Debug: Conditional Breakpoint" })
		end,
	},
}
