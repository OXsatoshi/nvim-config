-- ============================================================
-- options.lua — optimized for web dev (React, TS, Tailwind, etc.)
-- ============================================================

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Encoding
vim.scriptencoding = "utf-8"
vim.opt.encoding = "utf-8"
vim.opt.fileencoding = "utf-8"

-- Line numbers
vim.opt.number = true
vim.opt.relativenumber = true       -- ← NEW: relative numbers = fast j/k jumps

-- Indentation (2 spaces for JS/TS/TSX)
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.smartindent = true
vim.opt.autoindent = true
vim.opt.smarttab = true
vim.opt.breakindent = true

-- Search
vim.opt.hlsearch = true
vim.opt.incsearch = true            -- ← NEW: live highlight as you type
vim.opt.ignorecase = true
vim.opt.smartcase = true            -- ← NEW: case-sensitive when you use uppercase

-- UI
vim.opt.title = true
vim.opt.showcmd = true
vim.opt.cmdheight = 0
vim.opt.laststatus = 3              -- ← CHANGED: global statusline (cleaner with splits)
vim.opt.wrap = false
vim.opt.scrolloff = 10
vim.opt.sidescrolloff = 8           -- ← NEW: horizontal scroll padding
vim.opt.signcolumn = "yes"          -- ← NEW: always show sign column (no layout jumps)
vim.opt.colorcolumn = "100"         -- ← NEW: soft ruler at 100 chars
vim.opt.cursorline = true           -- ← NEW: highlight current line
vim.opt.termguicolors = true
vim.opt.pumheight = 12              -- ← NEW: limit autocomplete popup height

-- Splits
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.splitkeep = "cursor"

-- Files
vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.swapfile = false
vim.opt.undofile = true             -- ← NEW: persistent undo (undo after closing file!)
vim.opt.undodir = vim.fn.stdpath("data") .. "/undo"

-- Performance
vim.opt.updatetime = 200            -- ← NEW: faster CursorHold (LSP hover, gitsigns)
vim.opt.timeoutlen = 300            -- ← NEW: faster which-key popup
vim.opt.lazyredraw = false          -- keep false for smooth macros/animations

-- Clipboard
vim.opt.clipboard = "unnamedplus"   -- ← NEW: system clipboard by default

-- Misc
vim.opt.mouse = ""
vim.opt.inccommand = "split"        -- live preview for :s substitutions
vim.opt.backspace = { "start", "eol", "indent" }
vim.opt.path:append({ "**" })
vim.opt.wildignore:append({ "*/node_modules/*", "*/.git/*", "*/dist/*", "*/.next/*" })
vim.opt.formatoptions:append({ "r" })

-- Folding (using Treesitter via nvim-ufo)
vim.opt.foldcolumn = "0"
vim.opt.foldlevel = 99              -- start fully unfolded
vim.opt.foldlevelstart = 99
vim.opt.foldenable = true
