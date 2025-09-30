-- lua/config/lazy.lua - lazy.nvim Bootstrap and Setup
-- Story 1.2: Integrate lazy.nvim Plugin Manager

local M = {}

function M.setup()
  -- Bootstrap lazy.nvim
  local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

  if not vim.loop.fs_stat(lazypath) then
    -- Auto-install lazy.nvim if not present
    vim.fn.system({
      "git",
      "clone",
      "--filter=blob:none",
      "https://github.com/folke/lazy.nvim.git",
      "--branch=stable",
      lazypath,
    })
  end

  -- Add lazy.nvim to runtime path
  vim.opt.rtp:prepend(lazypath)

  -- Load plugin specifications from lua/plugins/
  require("lazy").setup("plugins", {
    -- Performance optimizations
    defaults = {
      lazy = true, -- Lazy-load by default
    },

    -- UI configuration
    ui = {
      border = "rounded",
    },

    -- Performance settings
    performance = {
      rtp = {
        disabled_plugins = {
          "gzip",
          "tarPlugin",
          "tohtml",
          "tutor",
          "zipPlugin",
        },
      },
    },

    -- Automatically check for plugin updates (but don't install)
    checker = {
      enabled = false, -- Disable for performance
    },

    -- Change log
    change_detection = {
      enabled = false, -- Disable for performance
    },
  })
end

return M