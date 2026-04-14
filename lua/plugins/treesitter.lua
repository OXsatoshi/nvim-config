-- ============================================================
-- treesitter.lua — full web dev parser list
-- ============================================================

return {
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		branch = "main",
		lazy = false,
		event = { "BufReadPre", "BufNewFile" },
		config = function()
			require("nvim-treesitter.config").setup({
				ensure_installed = {
					-- Core
					"lua",
					"vim",
					"vimdoc",
					-- Web dev (your stack)
					"javascript",
					"typescript",
					"tsx",
					"jsx",
					"css",
					"html",
					-- Config files common in Turborepo / Next.js
					"json",
					"jsonc", -- jsonc = JSON with comments (tsconfig.json!)
					"yaml",
					"toml",
					-- Docs
					"markdown",
					"markdown_inline",
					-- Tooling
					"bash",
					"regex",
					-- SQL (for Drizzle raw queries)
					"sql",
					-- GraphQL (if you use it with Next.js)
					"graphql",
					-- HTTP (for rest-nvim)
					"http",
				},
				sync_install = false,
				auto_install = true,
				highlight = {
					enable = true,
					additional_vim_regex_highlighting = false,
				},
				indent = { enable = true },
				incremental_selection = {
					enable = true,
					keymaps = {
						init_selection = "<C-space>",
						node_incremental = "<C-space>",
						scope_incremental = false,
						node_decremental = "<bs>",
					},
				},
				-- ← NEW: textobjects for smarter selection (requires plugin below)
				textobjects = {
					select = {
						enable = true,
						lookahead = true,
						keymaps = {
							["af"] = "@function.outer", -- select outer function
							["if"] = "@function.inner", -- select inner function
							["ac"] = "@class.outer",
							["ic"] = "@class.inner",
							["aa"] = "@parameter.outer", -- select argument
							["ia"] = "@parameter.inner",
						},
					},
					move = {
						enable = true,
						set_jumps = true,
						goto_next_start = {
							["]f"] = "@function.outer",
							["]c"] = "@class.outer",
						},
						goto_previous_start = {
							["[f"] = "@function.outer",
							["[c"] = "@class.outer",
						},
					},
				},
			})
		end,
	},

	-- ← NEW: textobjects plugin (needed for af/if etc. above)
	{
		"nvim-treesitter/nvim-treesitter-textobjects",
		dependencies = "nvim-treesitter/nvim-treesitter",
	},

	-- ← NEW: auto-close and rename HTML/JSX tags
	{
		"windwp/nvim-ts-autotag",
		event = { "BufReadPre", "BufNewFile" },
		opts = {},
	},
}
