-- =========================
-- Keymap Setup
-- =========================

local keymap = vim.keymap.set
local opts = { silent = true } -- don't show command-line output when a keymap runs

-- Small helper around vim.keymap.set
-- Starts with default opts and adds extra options like desc when needed
local function map(mode, lhs, rhs, extra)
  local options = opts
  if extra then
    options = vim.tbl_extend("force", opts, extra) -- merge defaults with extra
  end
  keymap(mode, lhs, rhs, options)
end

-- =========================
-- Insert Mode
-- =========================

map("i", "jj", "<Esc>", { desc = "Exit insert mode" })

-- =========================
-- Window Navigation
-- =========================

-- Faster split navigation than the default <C-w> hjkl
map("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

-- =========================
-- Buffer Navigation
-- =========================

-- Switch between open buffers
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next buffer" })
map("n", "<S-h>", "<cmd>bprev<cr>", { desc = "Previous buffer" })

-- =========================
-- Search
-- =========================

-- Clear search highlight after using /
map("n", "<leader>h", "<cmd>noh<cr>", { desc = "Clear search highlights" })

-- Keep search results centered on screen
map("n", "n", "nzzzv", { desc = "Next search result and center" })
map("n", "N", "Nzzzv", { desc = "Previous search result and center" })

-- Start a file-wide substitute for the word under the cursor
map("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], {
  desc = "Substitute word under cursor",
})

-- =========================
-- Editing
-- =========================

-- Join lines without losing your place
map("n", "J", "mzJ`z", { desc = "Join lines and keep cursor position" })

-- Keep the cursor line centered when moving half a page
map("n", "<C-d>", "<C-d>zz", { desc = "Half-page down and center" })
map("n", "<C-u>", "<C-u>zz", { desc = "Half-page up and center" })

-- =========================
-- Visual Mode
-- =========================

-- Paste over a selection without overwriting the current register
map("x", "<leader>p", "_dP", { desc = "Paste without overwriting register" })
-- map("x", "p", "_dP", { desc = "Paste without overwriting register" })

-- Move selected lines up and down
map("x", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("x", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Keep the selection active after indenting
map("x", "<", "<gv", { desc = "Indent left (keep selection)" })
map("x", ">", ">gv", { desc = "Indent right (keep selection)" })
