-- lua/config/options.lua - Core Neovim Options
-- Story 1.4: Configure Core Editor Options and Keymaps

local opt = vim.opt

-- Line Numbers
opt.number = true -- Show line numbers
opt.relativenumber = true -- Show relative line numbers
opt.numberwidth = 4 -- Width of number column

-- Mouse
opt.mouse = "a" -- Enable mouse in all modes

-- Clipboard
opt.clipboard = "unnamedplus" -- Use system clipboard

-- Indentation
opt.tabstop = 2 -- Number of spaces tabs count for
opt.shiftwidth = 2 -- Size of an indent
opt.expandtab = true -- Use spaces instead of tabs
opt.smartindent = true -- Insert indents automatically

-- Search
opt.ignorecase = true -- Ignore case in search
opt.smartcase = true -- Don't ignore case with capitals
opt.hlsearch = true -- Highlight search results
opt.incsearch = true -- Show search results as you type

-- UI
opt.termguicolors = true -- True color support
opt.signcolumn = "yes" -- Always show sign column (prevents text shift)
opt.cursorline = true -- Highlight current line
opt.scrolloff = 8 -- Lines of context when scrolling
opt.sidescrolloff = 8 -- Columns of context when scrolling
opt.wrap = false -- Don't wrap lines
opt.showmode = false -- Don't show mode (shown in status line)

-- Splits
opt.splitright = true -- Put new vertical splits to right
opt.splitbelow = true -- Put new horizontal splits below

-- Files
opt.swapfile = false -- Don't create swap files
opt.backup = false -- Don't create backup files
opt.undofile = true -- Enable persistent undo
opt.undodir = vim.fn.stdpath("data") .. "/undo" -- Undo directory

-- Performance
opt.updatetime = 250 -- Faster completion (default 4000ms)
opt.timeoutlen = 300 -- Time to wait for mapped sequence

-- Miscellaneous
opt.completeopt = "menu,menuone,noselect" -- Completion options
opt.pumheight = 10 -- Maximum number of items in popup menu