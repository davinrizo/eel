-- init.lua - Fishy Neovim Configuration Entry Point
-- Story 1.1: Initialize Repository and Configuration Structure
-- Story 1.3: Implement Startup Time Profiling Display

-- Start performance timer
local perf = require("utils.performance")
perf.start_timer("startup")

-- Load core configuration
require("config")

-- Display startup time after Neovim fully loads
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    perf.display_startup_time()
  end,
})