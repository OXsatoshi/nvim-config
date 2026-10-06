-- ============================================================
-- editor.lua — file jumping, searching, navigation
-- ============================================================

return {
  -- ── Telescope: fuzzy finder ───────────────────────────────────
  {
    "nvim-telescope/telescope.nvim",
    priority = 1000,
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-telescope/telescope-fzf-native.nvim",
      "nvim-telescope/telescope-file-browser.nvim",
    },
    keys = {
      -- File finding
      { "lf", function()
          require("telescope.builtin").find_files({ no_ignore = false, hidden = true })
        end, desc = "Find files" },

      -- Live grep (search text across project)
      { "fs", function()
          require("telescope.builtin").live_grep()
        end, desc = "Live grep" },

      -- Search word under cursor
      { "fw", function()                                        -- ← NEW
          require("telescope.builtin").grep_string()
        end, desc = "Grep word under cursor" },

      -- Buffers
      { "lb", function()
          require("telescope.builtin").buffers()
        end, desc = "Open buffers" },

      -- Resume last picker
      { ";;", function()
          require("telescope.builtin").resume()
        end, desc = "Resume last picker" },

      -- Diagnostics
      { ";e", function()
          require("telescope.builtin").diagnostics()
        end, desc = "Diagnostics" },

      -- Treesitter symbols (functions, vars, types)
      { ";s", function()
          require("telescope.builtin").treesitter()
        end, desc = "Treesitter symbols" },

      -- Browse files from current buffer dir
      { "sf", function()
          local telescope = require("telescope")
          local function telescope_buffer_dir()
            return vim.fn.expand("%:p:h")
          end
          telescope.extensions.file_browser.file_browser({
            path = "%:p:h",
            cwd = telescope_buffer_dir(),
            respect_gitignore = false,
            hidden = true,
            grouped = true,
            previewer = false,
            initial_mode = "normal",
            layout_config = { height = 40 },
          })
        end, desc = "File browser (current dir)" },

      -- ← NEW: search recent files
      { "<Leader>r", function()
          require("telescope.builtin").oldfiles()
        end, desc = "Recent files" },

      -- ← NEW: search git files only (fast in large monorepos)
      { "<Leader>gf", function()
          require("telescope.builtin").git_files()
        end, desc = "Git files" },
    },
    config = function(_, opts)
      local telescope = require("telescope")
      local actions   = require("telescope.actions")
      local fb_actions = telescope.extensions.file_browser.actions

      opts.defaults = vim.tbl_deep_extend("force", opts.defaults or {}, {
        wrap_results      = true,
        layout_strategy   = "horizontal",
        layout_config     = { prompt_position = "top" },
        sorting_strategy  = "ascending",
        winblend          = 0,
        -- ← NEW: better ignore patterns for monorepo
        file_ignore_patterns = {
          "node_modules", ".git", "dist", ".next", "build",
          ".turbo", "*.lock",
        },
        mappings = {
          n = {},
          i = {
            ["<C-k>"] = actions.move_selection_previous,  -- ← NEW: ctrl+k/j in insert mode
            ["<C-j>"] = actions.move_selection_next,
          },
        },
      })
      opts.pickers = {
        diagnostics = {
          theme        = "ivy",
          initial_mode = "normal",
          layout_config = { preview_cutoff = 9999 },
        },
      }
      opts.extensions = {
        file_browser = {
          theme      = "dropdown",
          hijack_netrw = true,
          mappings   = {
            ["n"] = {
              ["N"]   = fb_actions.create,
              ["h"]   = fb_actions.goto_parent_dir,
              ["<C-u>"] = function(prompt_bufnr)
                for _ = 1, 10 do actions.move_selection_previous(prompt_bufnr) end
              end,
              ["<C-d>"] = function(prompt_bufnr)
                for _ = 1, 10 do actions.move_selection_next(prompt_bufnr) end
              end,
            },
          },
        },
      }

      telescope.setup(opts)
      telescope.load_extension("fzf")
      telescope.load_extension("file_browser")
    end,
  },

  -- ── Harpoon 2: instant file bookmarks ────────────────────────
  -- Perfect for jumping between e.g. page.tsx ↔ page.module.css ↔ api route
  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      local harpoon = require("harpoon")
      harpoon:setup({})

      local map = vim.keymap.set
      -- Add current file to harpoon
      map("n", "<Leader>ha", function() harpoon:list():add() end,           { desc = "Harpoon: add file" })
      -- Open harpoon menu
      map("n", "<Leader>hh", function()
        harpoon.ui:toggle_quick_menu(harpoon:list())
      end, { desc = "Harpoon: menu" })
      -- Jump to marked files (1-4)
      map("n", "<Leader>1", function() harpoon:list():select(1) end,        { desc = "Harpoon file 1" })
      map("n", "<Leader>2", function() harpoon:list():select(2) end,        { desc = "Harpoon file 2" })
      map("n", "<Leader>3", function() harpoon:list():select(3) end,        { desc = "Harpoon file 3" })
      map("n", "<Leader>4", function() harpoon:list():select(4) end,        { desc = "Harpoon file 4" })
      -- Cycle through harpooned files
      map("n", "<Leader>hn", function() harpoon:list():next() end,          { desc = "Harpoon: next" })
      map("n", "<Leader>hp", function() harpoon:list():prev() end,          { desc = "Harpoon: prev" })
    end,
  },

  -- ── Flash.nvim: instant jump anywhere on screen ───────────────
  -- Type s then 2 chars → jump to any match on screen instantly
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = {},
    keys = {
      { "s",     mode = { "n", "x", "o" }, function() require("flash").jump() end,              desc = "Flash jump" },
      { "S",     mode = { "n", "x", "o" }, function() require("flash").treesitter() end,        desc = "Flash Treesitter" },
      { "r",     mode = "o",               function() require("flash").remote() end,             desc = "Remote Flash" },
      { "R",     mode = { "o", "x" },      function() require("flash").treesitter_search() end, desc = "Treesitter Search" },
      { "<C-s>", mode = { "c" },           function() require("flash").toggle() end,            desc = "Toggle Flash Search" },
    },
  },

  -- ── nvim-ufo: code folding with Treesitter ────────────────────
  {
    "kevinhwang91/nvim-ufo",
    dependencies = { "kevinhwang91/promise-async" },
    opts = {
      provider_selector = function()
        return { "treesitter", "indent" }
      end,
    },
    keys = {
      { "zR", function() require("ufo").openAllFolds() end,  desc = "Open all folds" },
      { "zM", function() require("ufo").closeAllFolds() end, desc = "Close all folds" },
      { "K",  function()
          local ufo = require("ufo")
          local winid = ufo.peekFoldedLinesUnderCursor()
          if not winid then vim.lsp.buf.hover() end
        end, desc = "Peek fold or LSP hover" },
    },
  },

  -- ── which-key: keybinding cheatsheet popup ────────────────────
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      delay = 300,
      groups = {
        ["<Leader>h"] = "Harpoon",
        ["<Leader>s"] = "Search",
        ["<Leader>S"] = "DB",
        ["<Leader>g"] = "Git",
        ["<Leader>r"] = "REST / Debug",
        ["<Leader>f"] = "Format",
      },
    },
  },
}
