-- lua/plugins/colorscheme.lua - Tokyonight Color Scheme
-- Story 1.2: Integrate lazy.nvim Plugin Manager

return {
  "folke/tokyonight.nvim",

  -- Load immediately (colorscheme needed at startup)
  lazy = false,

  -- Load with highest priority (before other plugins)
  priority = 1000,

  -- Configuration
  config = function()
    -- Configure tokyonight
    require("tokyonight").setup({
      style = "night", -- night, storm, day, or moon
      transparent = false,
      terminal_colors = true,
      styles = {
        comments = { italic = true },
        keywords = { italic = true },
        functions = {},
        variables = {},
      },
    })

    -- Apply the colorscheme
    vim.cmd.colorscheme("tokyonight")
  end,
}