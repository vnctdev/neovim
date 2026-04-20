-- =========================
-- UI / Interface
-- =========================

-- Disable custom gutter(numbers) in netrw
vim.api.nvim_create_autocmd("FileType", {
  pattern = "netrw",
  callback = function()
    vim.opt_local.statuscolumn = ""
    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
  end,
})

-- =========================
-- Text / Editing
-- =========================

-- Enable wrap only for 'markdown' and 'txt' files
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "markdown", "text" },
  callback = function()
    vim.opt_local.wrap = true
  end,
})

-- =========================
-- Misc
-- =========================

-- Prevent auto-comment on new line (e.g. pressing Enter after --)
vim.api.nvim_create_autocmd("FileType", {
  pattern = "*",
  callback = function()
    vim.opt_local.formatoptions:remove({ "c", "r", "o" })
  end,
})
