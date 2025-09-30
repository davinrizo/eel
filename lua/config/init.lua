-- lua/config/init.lua - Configuration Module Loader
-- Story 1.1: Initialize Repository and Configuration Structure
-- Story 1.2: Integrate lazy.nvim Plugin Manager
-- Story 1.4: Configure Core Editor Options and Keymaps

-- Load core configuration modules
require("config.options") -- Editor options
require("config.keymaps") -- Keybindings

-- Load lazy.nvim and plugins
require("config.lazy").setup()

-- Minimal status line (will be replaced with lualine in Story 2.5)
vim.opt.statusline = "%f %m %= %l:%c %p%%"

local M = {}

return M