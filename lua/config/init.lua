-- lua/config/init.lua - Configuration Module Loader
-- Story 1.1: Initialize Repository and Configuration Structure
-- Story 1.2: Integrate lazy.nvim Plugin Manager

-- Load lazy.nvim and plugins
require("config.lazy").setup()

-- Additional config modules will be loaded in subsequent stories:
-- - options.lua (Story 1.4)
-- - keymaps.lua (Story 1.4)

local M = {}

return M