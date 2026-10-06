-- ============================================================
-- treesitter.lua — web dev parsers + textobjects
--
-- IMPORTANT: nvim-treesitter's `main` branch (what lazy-lock.json
-- pins us to) was a full incompatible rewrite — the old
-- `configs.setup({highlight=...})` API no longer exists. LazyVim's own
-- spec already sets this plugin up correctly for the new API, so we
-- only ever *merge extra opts* here (never define a `config` function),
-- or LazyVim's working setup gets silently clobbered.
--
-- Incremental selection was dropped in the rewrite too — LazyVim's
-- recommended replacement is flash.nvim's Treesitter selection (`S` in
-- editor.lua), so we don't try to reimplement it here.
-- ============================================================

return {
	{
		"nvim-treesitter/nvim-treesitter",
		opts = {
			-- Extra parsers on top of LazyVim's defaults (merged via
			-- LazyVim's `opts_extend = { "ensure_installed" }`, not overwritten).
			ensure_installed = {
				-- Config files common in Turborepo / Next.js
				"jsonc", -- jsonc = JSON with comments (tsconfig.json!)
				"yaml",
				"toml",
				-- SQL (for Drizzle raw queries)
				"sql",
				-- GraphQL (if you use it with Next.js)
				"graphql",
				-- HTTP (for rest-nvim) — also added in integrations.lua
				"http",
			},
		},
	},

	-- Textobjects: LazyVim's own spec already wires up `move` (]f, [f, etc.)
	-- via its own `config` function (which we must NOT replace). The new
	-- textobjects API no longer auto-generates keymaps from a `select.keymaps`
	-- table — each one has to be a real keymap that calls select_textobject()
	-- directly, so we add these as extra `keys` instead (lazy.nvim merges
	-- `keys` entries from multiple specs targeting the same plugin, unlike
	-- `config`, which only the last one wins).
	{
		"nvim-treesitter/nvim-treesitter-textobjects",
		opts = {
			select = { lookahead = true }, -- jump forward to the nearest match
		},
		keys = {
			{ "af", function() require("nvim-treesitter-textobjects.select").select_textobject("@function.outer", "textobjects") end, mode = { "x", "o" }, desc = "Select outer function" },
			{ "if", function() require("nvim-treesitter-textobjects.select").select_textobject("@function.inner", "textobjects") end, mode = { "x", "o" }, desc = "Select inner function" },
			{ "ac", function() require("nvim-treesitter-textobjects.select").select_textobject("@class.outer", "textobjects") end, mode = { "x", "o" }, desc = "Select outer class" },
			{ "ic", function() require("nvim-treesitter-textobjects.select").select_textobject("@class.inner", "textobjects") end, mode = { "x", "o" }, desc = "Select inner class" },
			{ "aa", function() require("nvim-treesitter-textobjects.select").select_textobject("@parameter.outer", "textobjects") end, mode = { "x", "o" }, desc = "Select outer argument" },
			{ "ia", function() require("nvim-treesitter-textobjects.select").select_textobject("@parameter.inner", "textobjects") end, mode = { "x", "o" }, desc = "Select inner argument" },
		},
	},

	-- nvim-ts-autotag (auto-close/rename HTML/JSX tags) is already a
	-- LazyVim default — nothing to add here.
}
