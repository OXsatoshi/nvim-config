-- ============================================================
-- keymaps.lua — optimized for web dev productivity
-- ============================================================

local keymap = vim.keymap
local opts = { noremap = true, silent = true }

-- ── Basics ───────────────────────────────────────────────────
keymap.set("n", "x", '"_x')                          -- delete without yanking
keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")       -- ← NEW: clear search highlight with Esc
keymap.set("n", "<C-a>", "gg<S-v>G")                  -- select all

-- Increment / decrement
keymap.set("n", "+", "<C-a>")
keymap.set("n", "-", "<C-x>")

-- ── File / Session ───────────────────────────────────────────
keymap.set("n", "<Leader>w", ":update<Return>", opts)
keymap.set("n", "<Leader>q", ":quit<Return>", opts)
keymap.set("n", "<Leader>Q", ":qa<Return>", opts)

-- Auto-save on InsertLeave
vim.api.nvim_create_autocmd("InsertLeave", {
  pattern = "*",
  command = "silent! w",
})

-- ── File Explorer (NvimTree) ──────────────────────────────────
keymap.set("n", "<Leader>e", ":NvimTreeToggle<Return>", opts)        -- ← CHANGED: <Leader>e is standard
keymap.set("n", "<Leader>E", ":NvimTreeFindFile<Return>", opts)      -- reveal current file

-- ── Splits ───────────────────────────────────────────────────
keymap.set("n", "ss", ":split<Return>", opts)
keymap.set("n", "sv", ":vsplit<Return>", opts)
keymap.set("n", "<Leader>se", "<C-w>=", opts)         -- ← NEW: equalize split sizes
keymap.set("n", "<Leader>sx", ":close<Return>", opts) -- ← NEW: close current split

-- Move between splits (consistent hjkl)
keymap.set("n", "sh", "<C-w>h")
keymap.set("n", "sk", "<C-w>k")
keymap.set("n", "sj", "<C-w>j")
keymap.set("n", "sl", "<C-w>l")

-- Resize splits
keymap.set("n", "<C-S-h>", "<C-w><")
keymap.set("n", "<C-S-l>", "<C-w>>")
keymap.set("n", "<C-S-k>", "<C-w>+")
keymap.set("n", "<C-S-j>", "<C-w>-")

-- ── Tabs / Buffers ────────────────────────────────────────────
keymap.set("n", "te", ":tabedit<Space>")
keymap.set("n", "<tab>", ":tabnext<Return>", opts)
keymap.set("n", "<s-tab>", ":tabprev<Return>", opts)
keymap.set("n", "tw", ":tabclose<Return>", opts)

-- ── LSP (populated by mason-lspconfig handler, kept here for reference) ──
-- gd  → go to definition
-- K   → hover docs
-- gr  → references
-- <Leader>rn → rename
-- <Leader>ca → code action
-- <Leader>f  → format

-- ── Diagnostics ──────────────────────────────────────────────
keymap.set("n", "<C-j>", function() vim.diagnostic.goto_next() end, opts)
keymap.set("n", "<C-k>", function() vim.diagnostic.goto_prev() end, opts)  -- ← NEW: go back
keymap.set("n", "<Leader>d", function() vim.diagnostic.open_float() end, opts) -- ← NEW: show diagnostic in float

-- ── Formatting ───────────────────────────────────────────────
keymap.set("n", "<Leader>fj", function()
  require("conform").format({ async = true })
end, { desc = "Format file (Conform)" })

-- ── Better editing ───────────────────────────────────────────
-- Move lines up/down in visual mode
keymap.set("v", "J", ":m '>+1<CR>gv=gv", opts)  -- ← NEW: move selection down
keymap.set("v", "K", ":m '<-2<CR>gv=gv", opts)  -- ← NEW: move selection up

-- Keep cursor centered when jumping
keymap.set("n", "<C-d>", "<C-d>zz")             -- ← NEW: half-page down + re-center
keymap.set("n", "<C-u>", "<C-u>zz")             -- ← NEW: half-page up + re-center
keymap.set("n", "n", "nzzzv")                   -- ← NEW: next search result centered
keymap.set("n", "N", "Nzzzv")                   -- ← NEW: prev search result centered

-- Paste without losing register
keymap.set("x", "<Leader>p", '"_dP', opts)       -- ← NEW: paste over selection, keep clipboard

-- ── Telescope (file jumping, searching) ──────────────────────
-- See editor.lua — these are defined inline with the plugin

-- ── TypeScript / React helpers ───────────────────────────────
-- Jump to related test file (e.g. Button.tsx → Button.test.tsx)
keymap.set("n", "<Leader>tt", function()
  local file = vim.fn.expand("%:p")
  local test_file = file:gsub("%.tsx?$", ".test%0")
  if vim.fn.filereadable(test_file) == 1 then
    vim.cmd("edit " .. test_file)
  else
    vim.notify("Test file not found: " .. test_file, vim.log.levels.WARN)
  end
end, { desc = "Jump to test file" })

-- ── Git ───────────────────────────────────────────────────────
-- ;c → LazyGit (defined in ui.lua)
