-- lua/plugins/which-key.lua - Keybinding Discovery
-- Story 2.6: Add Which-Key for Keybinding Discovery

return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  config = function()
    local wk = require("which-key")

    wk.setup({
      plugins = {
        marks = true, -- shows a list of your marks on ' and `
        registers = true, -- shows your registers on " in NORMAL or <C-r> in INSERT mode
        spelling = {
          enabled = true, -- z= to select spelling suggestions
          suggestions = 20,
        },
        presets = {
          operators = true, -- adds help for operators like d, y, c
          motions = true, -- adds help for motions
          text_objects = true, -- adds help for text objects triggered after entering an operator
          windows = true, -- default bindings on <c-w>
          nav = true, -- misc bindings to work with windows
          z = true, -- bindings for folds, spelling and others prefixed with z
          g = true, -- bindings for prefixed with g
        },
      },
      icons = {
        breadcrumb = "»", -- symbol used in the command line area that shows your active key combo
        separator = "➜", -- symbol used between a key and it's label
        group = "+", -- symbol prepended to a group
      },
      window = {
        border = "rounded", -- none, single, double, shadow, rounded
        position = "bottom", -- bottom, top
        margin = { 1, 0, 1, 0 }, -- extra window margin [top, right, bottom, left]
        padding = { 2, 2, 2, 2 }, -- extra window padding [top, right, bottom, left]
      },
      layout = {
        height = { min = 4, max = 25 }, -- min and max height of the columns
        width = { min = 20, max = 50 }, -- min and max width of the columns
        spacing = 3, -- spacing between columns
        align = "left", -- align columns left, center or right
      },
      show_help = true, -- show help message on the command line when the popup is visible
      triggers = "auto", -- automatically setup triggers
      triggers_blacklist = {
        i = { "j", "k" }, -- don't trigger on j/k in insert mode
        v = { "j", "k" }, -- don't trigger on j/k in visual mode
      },
    })

    -- Register leader key groups
    wk.register({
      ["<leader>b"] = { name = "+buffer" },
      ["<leader>c"] = { name = "+code" },
      ["<leader>d"] = { name = "+debug/diagnostic" },
      ["<leader>f"] = { name = "+find" },
      ["<leader>g"] = { name = "+git" },
      ["<leader>l"] = { name = "lazy" },
      ["<leader>p"] = { name = "+performance" },
      ["<leader>q"] = { name = "quit" },
      ["<leader>t"] = { name = "+terminal" },
      ["<leader>w"] = { name = "+window" },
      ["<leader>r"] = { name = "+rename" },
    })

    -- Register specific keybindings (these were set in keymaps.lua, this adds descriptions)
    wk.register({
      -- Buffer management
      ["<leader>bd"] = { "Delete buffer" },
      ["<leader>bn"] = { "Next buffer" },
      ["<leader>bp"] = { "Previous buffer" },

      -- Window management
      ["<leader>wv"] = { "Split vertically" },
      ["<leader>ws"] = { "Split horizontally" },
      ["<leader>wc"] = { "Close window" },
      ["<leader>wo"] = { "Close other windows" },

      -- Find (Telescope) - already registered via telescope.lua keys
      ["<leader>ff"] = { "Find files" },
      ["<leader>fg"] = { "Live grep" },
      ["<leader>fb"] = { "Find buffers" },
      ["<leader>fh"] = { "Help tags" },
      ["<leader>fr"] = { "Recent files" },
      ["<leader>fc"] = { "Commands" },
      ["<leader>fk"] = { "Keymaps" },
      ["<leader>fs"] = { "Document symbols" },
      ["<leader>fw"] = { "Workspace symbols" },

      -- LSP (registered in lspconfig.lua but shown here for reference)
      ["<leader>ca"] = { "Code action" },
      ["<leader>rn"] = { "Rename symbol" },
      ["<leader>f"] = { "Format buffer" },
      ["<leader>d"] = { "Show diagnostic" },
      ["<leader>dl"] = { "Diagnostic list" },

      -- Git (registered in gitsigns.lua)
      ["<leader>gs"] = { "Stage hunk" },
      ["<leader>gr"] = { "Reset hunk" },
      ["<leader>gS"] = { "Stage buffer" },
      ["<leader>gu"] = { "Undo stage hunk" },
      ["<leader>gR"] = { "Reset buffer" },
      ["<leader>gp"] = { "Preview hunk" },
      ["<leader>gb"] = { "Blame line" },
      ["<leader>gtb"] = { "Toggle line blame" },
      ["<leader>gd"] = { "Diff this" },
      ["<leader>gD"] = { "Diff this ~" },
      ["<leader>gtd"] = { "Toggle deleted" },
      ["]c"] = { "Next git hunk" },
      ["[c"] = { "Previous git hunk" },

      -- Quit
      ["<leader>q"] = { "Quit" },
      ["<leader>Q"] = { "Quit all without saving" },

      -- Plugin manager
      ["<leader>l"] = { "Open Lazy" },

      -- Navigation
      ["gd"] = { "Go to definition" },
      ["gD"] = { "Go to declaration" },
      ["gr"] = { "Go to references" },
      ["gi"] = { "Go to implementation" },
      ["gt"] = { "Go to type definition" },
      ["K"] = { "Hover documentation" },
      ["[d"] = { "Previous diagnostic" },
      ["]d"] = { "Next diagnostic" },

      -- Window navigation
      ["<C-h>"] = { "Move to left window" },
      ["<C-j>"] = { "Move to bottom window" },
      ["<C-k>"] = { "Move to top window" },
      ["<C-l>"] = { "Move to right window" },
    })
  end,
}