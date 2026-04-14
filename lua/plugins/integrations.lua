return {
	{
		"rest-nvim/rest.nvim",
		ft = { "http" }, -- lazy-load only on .http / .rest files

		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-treesitter/nvim-treesitter", -- http highlighting
			"nvim-neotest/nvim-nio", -- required by recent versions
			"j-hui/fidget.nvim", -- for nice notifications
		},

		-- Very important: set config BEFORE plugin loads (init phase)
		init = function()
			vim.g.rest_nvim = {
				-- === Main settings ===
				skip_ssl_verification = false,
				encode_url = true,
				highlight = {
					enabled = true,
					timeout = 150,
				},

				-- === Result window behavior ===
				result = {
					split = {
						horizontal = false, -- false = vertical split
						in_place = false,
						stay_in_current_window_after_split = false,
					},
					show = {
						url = true,
						curl_command = false,
						http_info = true,
						headers = true,
						statistics = false,
					},
					formatters = {
						json = "jq",
						html = function(body)
							return vim.fn.system({ "tidy", "-i", "-q", "-" }, body)
						end,
					},
				},

				-- === Other useful options ===
				jump_to_request = false,
				env_file = ".env",
				custom_dynamic_variables = {},
				yank_dry_run = true,
				search_back = true,
			}
		end,

		-- Optional: keymaps (using the new <Plug> mappings)
		keys = {
			{ "<leader>rr", ":Rest run<CR>", desc = "Run request", mode = { "n", "v" } },
			{ "<leader>rl", ":Rest last<CR>", desc = "Run last" },
			{ "<leader>rp", ":Rest preview<CR>", desc = "Preview curl" },
			{ "<leader>ro", ":Rest open<CR>", desc = "Open result" },
		},
	},

	-- Make sure Treesitter knows how to highlight http files
	{
		"nvim-treesitter/nvim-treesitter",
		opts = function(_, opts)
			if type(opts.ensure_installed) == "table" then
				table.insert(opts.ensure_installed, "http")
			end
		end,
	},
}
