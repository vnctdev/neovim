-- =========================
-- UI / Interface
-- =========================

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true

vim.opt.signcolumn = "yes"        -- always reserve space for signs (LSP/git)
vim.opt.numberwidth = 4           -- fixed width for line numbers (prevents shifting)

-- Custom gutter: sign column + absolute (cursor) + relative (others)
vim.opt.statuscolumn = " %s%=%{printf('%2d', v:lnum)} %{v:relnum == 0 ? '' : printf('%2d', v:relnum)} "

vim.opt.cmdheight = 1             -- height of command line (0 = auto-hide)#todo
vim.opt.showmode = false          -- hide "-- INSERT --" (statusline handles this)#todo

vim.opt.splitbelow = true         -- horizontal splits open below
vim.opt.splitright = true         -- vertical splits open right

vim.opt.showtabline = 1           -- show tabline only when multiple tabs exist
vim.opt.laststatus = 3            -- single global statusline (modern default)

vim.opt.termguicolors = true      -- enable full RGB colors (required for themes)

vim.opt.showcmd = true            -- show partial commands (e.g. when typing d2w)
vim.opt.ruler = false             -- hide cursor xy position (statusline handles this)

vim.opt.pumheight = 10            -- max height of completion menu

-- =========================
-- System / Behavior
-- =========================

vim.opt.clipboard = "unnamedplus" -- use system clipboard (copy/paste outside nvim)

vim.opt.mouse = "a"               -- allow mouse 

vim.opt.swapfile = false          -- no .swp files (less clutter, but no crash recovery)
vim.opt.backup = false            -- no backup files (~)
vim.opt.writebackup = false       -- no temp backup when writing

vim.opt.undofile = true           -- persistent undo between sessions

vim.opt.timeout = true            -- needed for keymap sequences (like <leader>)
vim.opt.timeoutlen = 500          -- delay for mapped sequences (lower = faster feel)

vim.opt.updatetime = 300          -- affects CursorHold + LSP responsiveness

-- =========================
-- Text / Editing
-- =========================

vim.opt.shiftwidth = 2            -- indent size (>> << autoindent)
vim.opt.tabstop = 2               -- visual width of a tab
vim.opt.expandtab = true          -- convert tabs to spaces

vim.opt.smartindent = true        -- basic auto-indent (disable later if LSP handles it)#todo

vim.opt.hlsearch = true           -- highlight search results
vim.opt.ignorecase = true         -- case-insensitive search by default
vim.opt.smartcase = true          -- but case-sensitive if uppercase used

vim.opt.completeopt = { "menuone", "noselect" } -- better completion behavior (for cmp later)#todo

vim.opt.scrolloff = 8             -- keep 8 lines visible above/below cursor
vim.opt.sidescrolloff = 8         -- same for horizontal movement

vim.opt.wrap = false              -- no line wrapping (better for code)
vim.opt.linebreak = true          -- wrap at words (only relevant if wrap = true)
                                   
vim.opt.iskeyword:append({"-", "_"})     -- treat words-with-dashes as one word

-- =========================
-- Misc
-- =========================

vim.opt.conceallevel = 0          -- don't hide text (important for Markdown readability)#todo

vim.opt.fillchars:append({ eob = " " }) -- remove ~ from empty lines (clean look)

